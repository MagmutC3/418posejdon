import 'dart:math' as math;

import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../stocking/domain/stocking_engine.dart';
import '../../video_monitoring/domain/disease_catalog.dart';
import '../../water_parameters/domain/threshold_calculator.dart';

/// Everything the advisor can correlate for one aquarium.
class AdvisorInput {
  const AdvisorInput({
    required this.aquarium,
    required this.stock,
    required this.inhabitants,
    required this.latest,
    required this.thresholds,
    required this.behavior,
    required this.recentEvents,
    required this.recentContext,
    required this.sensors,
    required this.now,
  });

  final Aquarium aquarium;
  final List<StockEntry> stock;
  final List<TankInhabitant> inhabitants;
  final WaterReading? latest;
  final ThresholdSet thresholds;
  final BehaviorSnapshot? behavior;
  final List<VideoEventLog> recentEvents;
  final List<UserContextLog> recentContext;
  final List<SensorDevice> sensors;
  final DateTime now;
}

/// Follow-up question bank ("Pomóż AI doprecyzować diagnozę").
class AdvisorQuestions {
  static const yes = 'Tak';
  static const no = 'Nie';

  static const newFish = ContextQuestion(
    id: 'q_new_fish',
    questionPl: 'Czy w ostatnich 7 dniach dodawałeś nowe ryby lub rośliny?',
    options: [yes, no],
  );
  static const filterRinse = ContextQuestion(
    id: 'q_filter_rinse',
    questionPl: 'Czy płukałeś wkłady filtra w wodzie kranowej?',
    options: [yes, no],
  );
  static const feeding = ContextQuestion(
    id: 'q_feeding',
    questionPl: 'Czy ryby pobierają pokarm normalnie?',
    options: [yes, 'Słabiej', 'Wcale'],
  );
  static const quarantine = ContextQuestion(
    id: 'q_quarantine',
    questionPl: 'Czy nowe ryby przeszły kwarantannę przed wpuszczeniem?',
    options: [yes, no, 'Nie dodawałem ryb'],
  );
  static const power = ContextQuestion(
    id: 'q_power',
    questionPl: 'Czy była przerwa w zasilaniu lub wyłączenie filtra/napowietrzania?',
    options: [yes, no],
  );
  static const feedingAmount = ContextQuestion(
    id: 'q_feeding_amount',
    questionPl: 'Ile razy dziennie karmisz ryby?',
    options: ['1 raz', '2 razy', '3 razy lub więcej'],
  );
}

/// Rule-based multi-signal correlation engine. Produces recommendation drafts
/// (empty `id`, status `open`) keyed by a stable `ruleKey`.
class AdvisorEngine {
  const AdvisorEngine._();

  static double waterChangeLiters(double volumeLiters, double pct) =>
      (volumeLiters * pct / 100 * 2).roundToDouble() / 2; // nearest 0.5 l

  static List<AdvisorRecommendation> evaluate(AdvisorInput input) {
    final answers = _answers(input.recentContext);
    final out = <AdvisorRecommendation>[
      ?_miniCycle(input, answers),
      ..._diseases(input, answers),
      ?_flashingEarlyWarning(input, answers),
      ?_highNitrate(input, answers),
      ?_hypoxia(input, answers),
      ?_temperature(input),
      ?_sensorOffline(input),
    ];
    out.sort((a, b) => b.severity.index.compareTo(a.severity.index));
    return out;
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  static Map<String, String> _answers(List<UserContextLog> logs) {
    final map = <String, String>{};
    // logs are newest-first; keep the newest answer per question.
    for (final l in logs.where((l) => l.category == ContextCategory.aiFollowupAnswer)) {
      final q = l.metadata['questionId'] as String?;
      final a = l.metadata['answer'] as String?;
      if (q != null && a != null) map.putIfAbsent(q, () => a);
    }
    return map;
  }

  static List<ContextQuestion> _withAnswers(List<ContextQuestion> qs, Map<String, String> answers) =>
      [for (final q in qs) q.withAnswer(answers[q.id])];

  static String _fmt(double v, [int d = 1]) => v.toStringAsFixed(d);
  static String _liters(double l) => l == l.roundToDouble() ? l.toStringAsFixed(0) : l.toStringAsFixed(1);

  static String _ago(DateTime t, DateTime now) {
    final d = now.difference(t);
    if (d.inDays >= 1) return d.inDays == 1 ? '1 dzień temu' : '${d.inDays} dni temu';
    if (d.inHours >= 1) return '${d.inHours} godz. temu';
    return '${math.max(1, d.inMinutes)} min temu';
  }

  static List<FishSpecies> _invertebrates(AdvisorInput i) =>
      i.stock.where((e) => e.species.isInvertebrate).map((e) => e.species).toList();

  static List<FishSpecies> _sensitiveFish(AdvisorInput i) =>
      i.stock.where((e) => e.species.medicationSensitive).map((e) => e.species).toList();

  static bool _isGasping(AdvisorInput i) => (i.behavior?.surfaceTimePct ?? 0) >= 15;

  static ActionStep _step(String ruleKey, int n, String text) => ActionStep(id: '$ruleKey-$n', instructionPl: text);

  static List<ActionStep> _steps(String ruleKey, List<String> texts) =>
      [for (var n = 0; n < texts.length; n++) _step(ruleKey, n, texts[n])];

  static AdvisorRecommendation _rec({
    required AdvisorInput input,
    required String ruleKey,
    required String title,
    required Severity severity,
    required List<String> triggers,
    required String rootCause,
    required List<String> steps,
    List<String> safety = const [],
    double? pct,
    List<ContextQuestion> questions = const [],
    Map<String, String> answers = const {},
  }) {
    return AdvisorRecommendation(
      id: '',
      aquariumId: input.aquarium.id,
      createdAt: input.now,
      ruleKey: ruleKey,
      titlePl: title,
      severity: severity,
      correlatedTriggers: triggers,
      rootCauseExplanationPl: rootCause,
      steps: _steps(ruleKey, steps),
      safetyWarningsPl: safety,
      suggestedWaterChangePct: pct,
      suggestedWaterChangeLiters: pct == null ? null : waterChangeLiters(input.aquarium.volumeLiters, pct),
      followUpQuestions: _withAnswers(questions, answers),
      status: RecommendationStatus.open,
    );
  }

  static String _shrimpWaterChangeWarning(AdvisorInput i) {
    final inv = _invertebrates(i).map((s) => s.polishName).join(', ');
    return 'Masz bezkręgowce ($inv) – nową wodę dolewaj powoli i dopasuj GH/TDS. Gwałtowna zmiana parametrów może wywołać nieudaną wylinkę.';
  }

  // ---------------------------------------------------------------------------
  // Rule 1 – Nitrogen cycle overload (mini-cycle) / ammonia spike
  // ---------------------------------------------------------------------------

  static AdvisorRecommendation? _miniCycle(AdvisorInput i, Map<String, String> answers) {
    final r = i.latest;
    if (r == null) return null;
    final nh3 = r.nh3MgL ?? 0;
    final no2 = r.no2MgL ?? 0;
    if (!(nh3 > 0.05 || no2 > 0.2)) return null;

    const key = 'nitrogen_cycle';
    final now = i.now;
    final weekAgo = now.subtract(const Duration(days: 7));
    final gasping = _isGasping(i);

    final newFishLog = i.recentContext
        .where((l) => l.category == ContextCategory.newInhabitant && l.timestamp.isAfter(weekAgo))
        .firstOrNull;
    final newInhabitant = i.inhabitants.where((x) => x.addedAt.isAfter(weekAgo)).firstOrNull;
    final newFish = newFishLog != null || newInhabitant != null || answers['q_new_fish'] == AdvisorQuestions.yes;
    final filterRinse = answers['q_filter_rinse'] == AdvisorQuestions.yes;
    final notEating = answers['q_feeding'] == 'Wcale';

    final triggers = <String>[
      if (nh3 > 0.05) 'Amoniak NH₃ = ${_fmt(nh3, 2)} mg/l (norma < ${_fmt(i.thresholds[WaterParam.nh3].max, 2)})',
      if (no2 > 0.2) 'Azotyny NO₂⁻ = ${_fmt(no2, 2)} mg/l (norma < ${_fmt(i.thresholds[WaterParam.no2].max, 2)})',
      if (gasping) 'Zachowanie: pływanie przy tafli ${i.behavior!.surfaceTimePct.round()}% czasu (przyducha)',
      if (newFishLog != null) 'Kontekst: „${newFishLog.titlePl}” (${_ago(newFishLog.timestamp, now)})',
      if (newFishLog == null && newInhabitant != null) 'Obsada: nowi mieszkańcy dodani ${_ago(newInhabitant.addedAt, now)}',
      if (filterRinse) 'Twoja odpowiedź: wkłady filtra płukane w kranówce',
      if (i.aquarium.cyclingStatus == CyclingStatus.cycling) 'Profil: zbiornik w trakcie dojrzewania',
      if (notEating) 'Twoja odpowiedź: ryby nie pobierają pokarmu',
    ];

    var severity = (nh3 >= 0.25 || no2 >= 0.5 || (gasping && no2 > 0.2)) ? Severity.critical : Severity.warning;
    if (notEating) severity = Severity.critical;

    double pct;
    if (nh3 >= 1.0 || no2 >= 1.0) {
      pct = 50;
    } else {
      pct = 30;
      if (gasping || nh3 >= 0.25 || no2 >= 0.5) pct += 10;
    }
    final liters = waterChangeLiters(i.aquarium.volumeLiters, pct);

    final String title;
    final String cause;
    if (filterRinse) {
      title = 'Zaburzenie cyklu azotowego po czyszczeniu filtra';
      cause = 'Płukanie wkładów filtra w wodzie kranowej (chlor) zniszczyło część kolonii bakterii nitryfikacyjnych. '
          'Filtr nie nadąża z przetwarzaniem amoniaku i azotynów.';
    } else if (newFish) {
      title = 'Przeciążenie cyklu azotowego (Mini-cykl)';
      cause = 'Nagły wzrost obciążenia biologicznego po dodaniu nowych mieszkańców przekroczył wydajność bakterii '
          'nitryfikacyjnych. Amoniak/azotyny kumulują się szybciej, niż filtr je przetwarza'
          '${gasping ? ' – przyducha wskazuje na uszkodzenie skrzeli i niedotlenienie' : ''}.';
    } else if (i.aquarium.cyclingStatus == CyclingStatus.cycling) {
      title = 'Szczyt amoniaku/azotynów w dojrzewającym akwarium';
      cause = 'Zbiornik jest w trakcie cyklu azotowego – kolonie bakterii jeszcze się nie ustabilizowały.';
    } else {
      title = nh3 >= 0.25 ? 'Niebezpieczny skok amoniaku' : 'Podwyższony amoniak / azotyny';
      cause = 'Wzrost związków azotu najczęściej wynika z przekarmienia, padłej ryby/ślimaka, przeciążenia lub '
          'zaburzenia pracy filtra. Odpowiedz na pytania poniżej, aby AI zawęziło przyczynę.';
    }

    final steps = <String>[
      'Wykonaj natychmiast podmianę ${pct.round()}% wody (ok. ${_liters(liters)} l) wodą uzdatnioną o tej samej temperaturze (±1°C).',
      'Dodaj uzdatniacz wiążący amoniak i azotyny – dawkę licz na pełną objętość ${i.aquarium.volumeLiters.round()} l.',
      'Wstrzymaj karmienie na 48 godzin, a potem karm oszczędnie co drugi dzień.',
      'Zwiększ napowietrzanie i ruch tafli wody.',
      if (i.aquarium.co2Enabled) 'Wyłącz dozowanie CO₂ do czasu ustabilizowania parametrów.',
      'Dodaj kultury bakterii nitryfikacyjnych bezpośrednio do filtra.',
      'Nie czyść filtra i nie wymieniaj wkładów przez min. 2 tygodnie.',
      if (filterRinse) 'Wkłady filtra płucz wyłącznie w wodzie z akwarium – chlor z kranówki zabija bakterie.',
      if (newFish) 'Wstrzymaj dodawanie nowych ryb na min. 3–4 tygodnie.',
      if (notEating) 'Ryby nie jedzą – obserwuj objawy zatrucia (czerwone skrzela, apatia); w razie braku poprawy wykonaj drugą podmianę 25% za 12 h.',
      'Powtórz test NH₃ i NO₂⁻ za 24 godziny i zapisz wynik w aplikacji.',
    ];

    return _rec(
      input: i,
      ruleKey: key,
      title: title,
      severity: severity,
      triggers: triggers,
      rootCause: cause,
      steps: steps,
      safety: [
        if (_invertebrates(i).isNotEmpty) _shrimpWaterChangeWarning(i),
        'Nie wymieniaj jednocześnie wkładów filtra i dużej ilości wody – możesz pogłębić zaburzenie cyklu.',
      ],
      pct: pct,
      questions: const [AdvisorQuestions.newFish, AdvisorQuestions.filterRinse, AdvisorQuestions.feeding],
      answers: answers,
    );
  }

  // ---------------------------------------------------------------------------
  // Rule 2 – Diseases detected on video (Ich has special correlation logic)
  // ---------------------------------------------------------------------------

  static List<AdvisorRecommendation> _diseases(AdvisorInput i, Map<String, String> answers) {
    final weekAgo = i.now.subtract(const Duration(days: 7));
    final byFlag = <DiseaseFlag, VideoEventLog>{};
    for (final e in i.recentEvents) {
      if (e.eventType != VideoEventType.diseaseSuspected) continue;
      if (e.timestamp.isBefore(weekAgo)) continue;
      final f = e.diseaseFlag;
      if (f == null || f == DiseaseFlag.none) continue;
      if (e.diseaseStatus == DiseaseStatus.cured) continue;
      final prev = byFlag[f];
      if (prev == null || e.confidence > prev.confidence) byFlag[f] = e;
    }
    return [for (final entry in byFlag.entries) _disease(i, entry.key, entry.value, answers)];
  }

  static AdvisorRecommendation _disease(AdvisorInput i, DiseaseFlag flag, VideoEventLog event, Map<String, String> answers) {
    final profile = kDiseaseCatalog[flag]!;
    final key = 'disease_${flag.name}';
    final inv = _invertebrates(i);
    final sensitive = _sensitiveFish(i);
    final temp = i.latest?.tempC;
    final flashing = i.behavior?.flashingEventsCount ?? 0;
    final affected = event.speciesId == null ? null : i.stock.where((e) => e.species.id == event.speciesId).firstOrNull?.species;

    final triggers = <String>[
      'Wideo: ${profile.namePl} • ${(event.confidence * 100).round()}%${affected != null ? ' (${affected.polishName})' : ''}',
      if (flashing >= 3) 'Zachowanie: ocieranie się o podłoże – $flashing zdarzeń/h',
      if (temp != null) 'Temperatura wody: ${_fmt(temp)}°C',
      if (inv.isNotEmpty) 'Obsada: bezkręgowce w zbiorniku (${inv.map((s) => s.polishName).join(', ')})',
      if (sensitive.isNotEmpty) 'Obsada: gatunki wrażliwe na leki (${sensitive.map((s) => s.polishName).join(', ')})',
      if (event.diseaseStatus == DiseaseStatus.treating) 'Status: w trakcie leczenia',
      if (answers['q_quarantine'] == AdvisorQuestions.no) 'Twoja odpowiedź: nowe ryby bez kwarantanny',
    ];

    final safety = <String>[
      if (inv.isNotEmpty && profile.usesCopperOrMalachite)
        'UWAGA: Masz ${inv.any((s) => s.category == SpeciesCategory.shrimp) ? 'krewetki' : 'ślimaki'} '
            '(${inv.map((s) => s.polishName).join(', ')}) — nie stosuj preparatów z miedzią (Cu) ani zieleni malachitowej w pełnej dawce!',
      if (sensitive.isNotEmpty)
        '${sensitive.map((s) => s.polishName).join(', ')} – ryby wrażliwe na leki i sól: stosuj maksymalnie połowę dawki.',
      'Na czas leczenia usuń z filtra węgiel aktywny – pochłania lek.',
    ];

    final steps = <String>[];
    String? tempNote;
    if (flag == DiseaseFlag.ich) {
      // Temperature raise respecting the most sensitive inhabitant.
      FishSpecies? limiting;
      var cap = 30.0;
      for (final e in i.stock) {
        if (e.species.tempMaxC < cap) {
          cap = e.species.tempMaxC;
          limiting = e.species;
        }
      }
      final target = math.min(30.0, cap);
      if (temp != null && target - temp >= 1) {
        steps.add('Podnoś temperaturę stopniowo o 1°C na dobę do ${_fmt(target)}°C'
            '${limiting != null ? ' (limit tolerancji obsady: ${limiting.polishName} – max ${_fmt(cap)}°C)' : ''}.');
        tempNote = 'Podniesienie temperatury do ${_fmt(target)}°C przyspieszy cykl życiowy pasożyta.';
      } else {
        steps.add('Nie podnoś temperatury powyżej ${_fmt(cap)}°C – ${limiting?.polishName ?? 'obsada'} nie toleruje wyższej.');
        tempNote = 'Temperatura jest już przy górnej granicy tolerancji obsady.';
      }
      steps.add('Zwiększ napowietrzanie – w cieplejszej wodzie jest mniej tlenu.');
    }

    if (i.aquarium.tankType != TankType.quarantine) {
      steps.add('Przygotuj zbiornik kwarantannowy / szpitalny dla najbardziej osłabionych ryb. ${profile.quarantinePl}');
    }

    if (profile.usesCopperOrMalachite && inv.isNotEmpty) {
      steps.add('Przenieś bezkręgowce do osobnego zbiornika LUB zastosuj lek bez miedzi w połowie dawki.');
    } else if (flag == DiseaseFlag.ich) {
      steps.add('Zastosuj preparat przeciw ospie rybiej (np. zieleń malachitowa + formalina) zgodnie z ulotką przez 7–10 dni.');
    }
    if (flag == DiseaseFlag.ich && inv.isEmpty && sensitive.isEmpty && i.aquarium.plantDensity == PlantDensity.none) {
      steps.add('Wspomagająco: sól niejodowana 1 g/l (rozpuszczona przed dodaniem).');
    }
    steps.addAll(profile.treatmentStepsPl);
    steps.add('Codziennie obserwuj ryby na wideo i oznacz postęp leczenia w osi czasu zdarzeń.');

    final severity = (event.confidence >= 0.8 && event.diseaseStatus != DiseaseStatus.treating) || profile.contagiousnessLevel == 3
        ? Severity.critical
        : Severity.warning;

    final quarantineNo = answers['q_quarantine'] == AdvisorQuestions.no;
    final cause = [
      '${profile.namePl}: ${profile.contagiousnessPl}.',
      if (flashing >= 3 && flag == DiseaseFlag.ich) 'Ocieranie się o podłoże potwierdza podrażnienie skóry przez pasożyta.',
      if (quarantineNo) 'Najbardziej prawdopodobne źródło: nowe ryby wpuszczone bez kwarantanny.' else 'Typowe przyczyny: ${profile.likelyCausesPl}',
      ?tempNote,
    ].join(' ');

    return _rec(
      input: i,
      ruleKey: key,
      title: flag == DiseaseFlag.ich ? 'Leczenie: Ospa rybia (Ich)' : 'Leczenie: ${profile.namePl}',
      severity: severity,
      triggers: triggers,
      rootCause: cause,
      steps: steps,
      safety: safety,
      pct: 25,
      questions: const [AdvisorQuestions.quarantine, AdvisorQuestions.feeding],
      answers: answers,
    );
  }

  static AdvisorRecommendation? _flashingEarlyWarning(AdvisorInput i, Map<String, String> answers) {
    final b = i.behavior;
    if (b == null || b.flashingEventsCount < 3) return null;
    final hasIch = i.recentEvents.any((e) =>
        e.eventType == VideoEventType.diseaseSuspected &&
        e.diseaseStatus != DiseaseStatus.cured &&
        (e.diseaseFlag == DiseaseFlag.ich || e.diseaseFlag == DiseaseFlag.velvet));
    if (hasIch) return null;
    const key = 'flashing_early';
    return _rec(
      input: i,
      ruleKey: key,
      title: 'Wczesne ostrzeżenie: możliwe pasożyty skórne',
      severity: Severity.warning,
      triggers: [
        'Zachowanie: ocieranie się o podłoże i dekoracje – ${b.flashingEventsCount} zdarzeń/h',
        if (i.latest?.tempC != null) 'Temperatura wody: ${_fmt(i.latest!.tempC!)}°C',
        if (i.latest?.no3MgL != null && i.latest!.no3MgL! > i.thresholds[WaterParam.no3].max)
          'Podwyższone azotany: ${_fmt(i.latest!.no3MgL!, 0)} mg/l (stres osłabia odporność)',
      ],
      rootCause: 'Częste ocieranie się ryb to jeden z najwcześniejszych objawów pasożytów skórnych (np. ospy rybiej) '
          'lub podrażnienia skrzeli złą jakością wody. Objawy widoczne na wideo mogą pojawić się 1–3 dni później.',
      steps: [
        'Obejrzyj ryby z bliska (najlepiej z latarką) – szukaj białych kropek lub złotawego nalotu.',
        'Wykonaj test NH₃, NO₂⁻ i NO₃⁻ i zapisz wyniki.',
        'Podmień 20–25% wody i odmul dno.',
        'Utrzymuj stabilną temperaturę – unikaj nagłych spadków nocą.',
        'Włącz w aplikacji monitoring 24/7 z warstwą „Choroby”, aby wychwycić pierwsze objawy.',
      ],
      pct: 25,
      questions: const [AdvisorQuestions.newFish, AdvisorQuestions.feeding],
      answers: answers,
    );
  }

  // ---------------------------------------------------------------------------
  // Rule 3 – High nitrate
  // ---------------------------------------------------------------------------

  static AdvisorRecommendation? _highNitrate(AdvisorInput i, Map<String, String> answers) {
    final no3 = i.latest?.no3MgL;
    if (no3 == null) return null;
    final limit = i.thresholds[WaterParam.no3].max;
    final feed = i.aquarium.feedingSchedule.toLowerCase();
    final feedingLog = i.recentContext
        .where((l) => l.category == ContextCategory.feedingChange && l.timestamp.isAfter(i.now.subtract(const Duration(days: 14))))
        .firstOrNull;
    final heavyFeeding = feedingLog != null ||
        answers['q_feeding_amount'] == '3 razy lub więcej' ||
        feed.contains('obfi') ||
        feed.contains('3x') ||
        feed.contains('3 razy');
    if (!(no3 > 40 || (no3 > limit && heavyFeeding))) return null;

    const key = 'high_nitrate';
    const target = 25.0;
    final rawPct = (1 - target / no3) * 100;
    final pct = ((rawPct / 5).round() * 5).clamp(20, 50).toDouble();
    final liters = waterChangeLiters(i.aquarium.volumeLiters, pct);
    final bioload = StockingEngine.analyze(i.aquarium, i.stock).bioloadPct;

    return _rec(
      input: i,
      ruleKey: key,
      title: 'Wysokie azotany (NO₃⁻) – kumulacja odpadów',
      severity: no3 >= 80 ? Severity.critical : Severity.warning,
      triggers: [
        'Azotany NO₃⁻ = ${_fmt(no3, 0)} mg/l (norma ≤ ${_fmt(limit, 0)} mg/l)',
        if (feedingLog != null) 'Kontekst: „${feedingLog.titlePl}” (${_ago(feedingLog.timestamp, i.now)})',
        if (feedingLog == null && heavyFeeding) 'Profil karmienia: „${i.aquarium.feedingSchedule}”',
        'Obciążenie biologiczne: ${bioload.round()}%',
        if (i.aquarium.plantDensity == PlantDensity.none || i.aquarium.plantDensity == PlantDensity.low)
          'Mało roślin – słabe naturalne pochłanianie azotanów',
      ],
      rootCause: 'Azotany są końcowym produktem cyklu azotowego i kumulują się przy zbyt rzadkich podmianach'
          '${heavyFeeding ? ', a obfite karmienie znacząco zwiększa ich produkcję' : ''}. '
          'Długotrwale wysokie NO₃⁻ osłabia odporność ryb i sprzyja glonom.',
      steps: [
        'Wykonaj podmianę ${pct.round()}% wody (ok. ${_liters(liters)} l), aby obniżyć NO₃⁻ do ok. ${target.round()} mg/l.',
        if (pct >= 40) 'Jeśli ryby są wrażliwe, podziel to na 2 podmiany po ${(pct / 2).round()}% w odstępie 2 dni.',
        'Ogranicz karmienie do 1 razy dziennie – porcja zjadana w ciągu 2 minut, 1 dzień postu w tygodniu.',
        'Dodaj szybko rosnące rośliny (np. Limnobium, Hygrophila polysperma, rogatek sztywny) – naturalnie pochłaniają azotany.',
        'Odmul dno i wyczyść wstępną gąbkę filtra (w wodzie z akwarium).',
        'Ustal stały harmonogram: cotygodniowa podmiana 25–30% wody.',
        'Powtórz test NO₃⁻ za 3 dni.',
      ],
      safety: [
        if (_invertebrates(i).isNotEmpty) _shrimpWaterChangeWarning(i),
        if (i.aquarium.waterSource == WaterSource.tap)
          'Sprawdź poziom azotanów w kranówce – jeśli przekracza 20 mg/l, rozważ wodę RO.',
      ],
      pct: pct,
      questions: const [AdvisorQuestions.feedingAmount],
      answers: answers,
    );
  }

  // ---------------------------------------------------------------------------
  // Rule 4 – Hypoxia / surface gasping
  // ---------------------------------------------------------------------------

  static AdvisorRecommendation? _hypoxia(AdvisorInput i, Map<String, String> answers) {
    final surface = i.behavior?.surfaceTimePct ?? 0;
    final o2 = i.latest?.dissolvedO2MgL;
    final gasping = surface >= 20;
    final lowO2 = o2 != null && o2 < 5;
    if (!gasping && !lowO2) return null;

    const key = 'hypoxia';
    final temp = i.latest?.tempC;
    final co2 = i.latest?.co2Ppm;
    final nh3 = i.latest?.nh3MgL ?? 0;
    final no2 = i.latest?.no2MgL ?? 0;
    final tempHigh = temp != null && temp > i.thresholds[WaterParam.temp].max;
    final co2High = co2 != null && co2 > 30;
    final nitrogen = nh3 > 0.05 || no2 > 0.2;
    final powerLog = i.recentContext
        .where((l) => l.category == ContextCategory.powerOutage && l.timestamp.isAfter(i.now.subtract(const Duration(days: 2))))
        .firstOrNull;
    final powerAnswer = answers['q_power'] == AdvisorQuestions.yes;

    final String cause;
    if (nitrogen) {
      cause = 'Przyducha wtórna do zatrucia związkami azotu – amoniak i azotyny uszkadzają skrzela i blokują transport tlenu we krwi.';
    } else if (co2High) {
      cause = 'Przedawkowanie CO₂ – nadmiar dwutlenku węgla utrudnia rybom oddychanie.';
    } else if (powerLog != null || powerAnswer) {
      cause = 'Przerwa w zasilaniu – filtr i napowietrzanie nie pracowały, tlen został zużyty.';
    } else if (tempHigh) {
      cause = 'Wysoka temperatura obniża rozpuszczalność tlenu w wodzie, a jednocześnie zwiększa zapotrzebowanie ryb na tlen.';
    } else {
      cause = 'Niedobór tlenu rozpuszczonego – najczęściej słaby ruch tafli, zapchany filtr lub nocne zużycie tlenu przez rośliny.';
    }

    return _rec(
      input: i,
      ruleKey: key,
      title: 'Przyducha – ryby pływają przy tafli',
      severity: (surface >= 35 || (o2 != null && o2 < 4)) ? Severity.critical : Severity.warning,
      triggers: [
        if (gasping) 'Wideo/zachowanie: pływanie przy tafli ${surface.round()}% czasu',
        if (o2 != null) 'Tlen rozpuszczony: ${_fmt(o2)} mg/l${lowO2 ? ' (za mało)' : ''}',
        if (tempHigh) 'Temperatura: ${_fmt(temp)}°C (powyżej zakresu obsady)',
        if (co2High) 'CO₂: ${_fmt(co2, 0)} ppm',
        if (nitrogen) 'Podwyższone NH₃/NO₂⁻ – możliwe uszkodzenie skrzeli',
        if (powerLog != null) 'Kontekst: „${powerLog.titlePl}” (${_ago(powerLog.timestamp, i.now)})',
      ],
      rootCause: cause,
      steps: [
        'NATYCHMIAST zwiększ napowietrzanie – włącz brzęczyk/kamień napowietrzający lub skieruj wylot filtra na taflę.',
        if (i.aquarium.co2Enabled) 'Wyłącz dozowanie CO₂ do odwołania.',
        if (tempHigh) 'Obniż temperaturę o 1–2°C (wentylator nad taflą, wyłącz grzałkę).',
        'Podmień 25–30% wody na wodę chłodniejszą o ok. 1°C.',
        'Sprawdź, czy filtr pracuje z pełnym przepływem (zapchany wkład, zagięty wąż).',
        'Wykonaj test NH₃ i NO₂⁻ – przyducha często towarzyszy zatruciu.',
        'Wstrzymaj karmienie na 24 godziny.',
      ],
      safety: [
        'Nie dodawaj leków ani nawozów do czasu ustąpienia przyduchy – mogą dodatkowo obniżyć poziom tlenu.',
      ],
      pct: 25,
      questions: const [AdvisorQuestions.power, AdvisorQuestions.feeding],
      answers: answers,
    );
  }

  // ---------------------------------------------------------------------------
  // Rule 5 – Dangerous temperature
  // ---------------------------------------------------------------------------

  static AdvisorRecommendation? _temperature(AdvisorInput i) {
    final t = i.latest?.tempC;
    if (t == null) return null;
    final r = i.thresholds[WaterParam.temp];
    final low = t < r.min - 2;
    final high = t > r.max + 2;
    if (!low && !high) return null;
    return _rec(
      input: i,
      ruleKey: 'temperature',
      title: low ? 'Niebezpiecznie niska temperatura' : 'Przegrzanie wody',
      severity: Severity.critical,
      triggers: [
        'Temperatura: ${_fmt(t)}°C (bezpieczny zakres obsady: ${_fmt(r.min)}–${_fmt(r.max)}°C)',
        if (i.aquarium.heaterWattage > 0) 'Grzałka: ${i.aquarium.heaterWattage} W',
      ],
      rootCause: low
          ? 'Prawdopodobna awaria grzałki, przerwa w zasilaniu lub zbyt słaba grzałka do objętości zbiornika.'
          : 'Prawdopodobnie zawieszony termostat grzałki, upał w pomieszczeniu lub zbyt długie oświetlenie.',
      steps: low
          ? [
              'Sprawdź, czy grzałka jest włączona i świeci kontrolka.',
              'Podnoś temperaturę powoli – maksymalnie 1°C na godzinę.',
              'Przykryj zbiornik pokrywą, aby ograniczyć utratę ciepła.',
              'Rozważ zapasową grzałkę (ok. 1 W na litr).',
            ]
          : [
              'Odłącz grzałkę i sprawdź termostat.',
              'Włącz wentylator nad taflą wody i zdejmij pokrywę.',
              'Zwiększ napowietrzanie.',
              'Skróć fotoperiod oświetlenia do czasu ochłodzenia wody.',
            ],
      pct: null,
    );
  }

  // ---------------------------------------------------------------------------
  // Rule 6 – Sensor offline
  // ---------------------------------------------------------------------------

  static AdvisorRecommendation? _sensorOffline(AdvisorInput i) {
    final offline = i.sensors.where((s) => s.status == SensorStatus.offline).toList();
    if (offline.isEmpty) return null;
    final names = offline.map((s) => s.namePl).join(', ');
    final hasTemp = offline.any((s) => s.sensorType == SensorType.temperature);
    return _rec(
      input: i,
      ruleKey: 'sensor_offline',
      title: 'Brak danych z sensora: $names',
      severity: Severity.warning,
      triggers: [
        for (final s in offline) '${s.sensorType.pl}: offline od ${_ago(s.lastUpdatedAt, i.now)} (${s.connectionMode.pl})',
      ],
      rootCause: 'Sensor nie przesyła danych. Najczęstsze przyczyny: rozładowana bateria, utrata Wi-Fi/BLE, '
          'odłączony przewód lub zawieszony moduł ESP32.',
      steps: [
        'Sprawdź zasilanie i przewód sensora.',
        'Zrestartuj moduł (odłącz zasilanie na 10 s).',
        'Sprawdź połączenie Wi-Fi / MQTT w ustawieniach sensora.',
        if (hasTemp) 'Do czasu naprawy kontroluj temperaturę ręcznym termometrem 2× dziennie.',
        'Po przywróceniu połączenia sprawdź, czy wymagana jest ponowna kalibracja.',
      ],
    );
  }

  /// Merges a freshly evaluated draft into an existing plan, keeping the user's
  /// progress on steps that still apply.
  static AdvisorRecommendation mergeInto(AdvisorRecommendation existing, AdvisorRecommendation draft) {
    final done = {for (final s in existing.steps) s.instructionPl: s.isDone};
    final doneById = {for (final s in existing.steps) s.id: s.isDone};
    final steps = [
      for (final s in draft.steps) s.copyWith(isDone: done[s.instructionPl] ?? doneById[s.id] ?? false),
    ];
    return existing.copyWith(
      titlePl: draft.titlePl,
      severity: draft.severity,
      correlatedTriggers: draft.correlatedTriggers,
      rootCauseExplanationPl: draft.rootCauseExplanationPl,
      steps: steps,
      safetyWarningsPl: draft.safetyWarningsPl,
      suggestedWaterChangePct: draft.suggestedWaterChangePct,
      suggestedWaterChangeLiters: draft.suggestedWaterChangeLiters,
      followUpQuestions: draft.followUpQuestions,
    );
  }
}

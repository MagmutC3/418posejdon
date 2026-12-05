import 'models.dart';

/// Multi-signal AI Advisor engine correlating water parameters, video disease detections,
/// fish behavioral anomalies, tank inhabitants (invertebrate/scaleless medication safety),
/// and user context logs.
abstract final class CorrelatedAdvisorEngine {
  static double calculateWaterChangeLiters(double volumeLiters, double pct) {
    return double.parse((volumeLiters * (pct / 100.0)).toStringAsFixed(1));
  }

  static bool hasSensitiveInvertebrates(
    List<TankInhabitant> inhabitants,
    Map<String, FishSpecies> speciesById,
  ) {
    return inhabitants.any((i) {
      if (i.quantity <= 0) return false;
      final sp = speciesById[i.speciesId];
      return sp != null && sp.isInvertebrate;
    });
  }

  static bool hasScalelessFish(
    List<TankInhabitant> inhabitants,
    Map<String, FishSpecies> speciesById,
  ) {
    return inhabitants.any((i) {
      if (i.quantity <= 0) return false;
      return i.speciesId == 'bocja_wspaniala' ||
          i.speciesId == 'kirysek_panda' ||
          i.speciesId == 'kirysek_spizowy' ||
          i.speciesId == 'otosek_przyujsciowy';
    });
  }

  /// Generates a correlated recommendation for an ammonia / nitrite spike (Nitrogen cycle overload).
  static AdvisorRecommendation buildNitrogenEmergencyPlan({
    required String id,
    required Aquarium aquarium,
    required WaterReading reading,
    BehaviorSnapshot? behavior,
    List<UserContextLog> recentContext = const [],
    DateTime? createdAt,
  }) {
    final now = createdAt ?? DateTime.now();
    final isNh3 = reading.nh3MgL >= 0.25;
    final changePct = (reading.nh3MgL >= 0.8 || reading.no2MgL >= 0.5) ? 50.0 : 40.0;
    final liters = calculateWaterChangeLiters(aquarium.volumeLiters, changePct);

    final triggers = <String>[
      if (reading.nh3MgL > 0.02)
        'Amoniak NH₃/NH₄⁺ = ${reading.nh3MgL.toStringAsFixed(2)} mg/L (krytycznie powyżej 0)',
      if (reading.no2MgL > 0.05)
        'Azotyny NO₂⁻ = ${reading.no2MgL.toStringAsFixed(2)} mg/L (toksyczne dla skrzeli)',
      if (behavior != null && behavior.surfaceTimePct > 25)
        'Zachowanie: Przyducha (pływanie przy tafli ${behavior.surfaceTimePct.toStringAsFixed(0)}%)',
    ];

    final recentAddition = recentContext.where(
      (c) =>
          c.category == ContextCategory.newInhabitant ||
          c.category == ContextCategory.equipmentChange,
    );
    for (final ctx in recentAddition.take(1)) {
      triggers.add('Kontekst użytkownika: ${ctx.titlePl}');
    }

    return AdvisorRecommendation(
      id: id,
      aquariumId: aquarium.id,
      createdAt: now,
      titlePl: isNh3
          ? 'Alarm: Skok amoniaku (NH₃: ${reading.nh3MgL.toStringAsFixed(2)} mg/L) — przeciążenie cyklu azotowego'
          : 'Alarm: Toksyczne azotyny (NO₂⁻: ${reading.no2MgL.toStringAsFixed(2)} mg/L) — mini-cykl',
      severity: AlertSeverity.critical,
      correlatedTriggers: triggers,
      rootCauseExplanationPl:
          'Wykryto gwałtowny wzrost toksycznych związków azotu w akwarium ${aquarium.volumeLiters.toStringAsFixed(0)} L. '
          'Przyczyną jest najczęściej zachwianie równowagi biologicznej (dojrzewanie, płukanie filtra w kranówce, '
          'przekarmienie lub nagłe zwiększenie obsady). Natychmiastowa podmiana wody ratuje ryby przed zatruciem.',
      suggestedWaterChangePct: changePct,
      suggestedWaterChangeLiters: liters,
      steps: [
        ActionStep(
          id: '${id}_s1',
          instructionPl:
              'Natychmiast podmień ${changePct.toStringAsFixed(0)}% wody (${liters.toStringAsFixed(0)} L) na odstaną/uzdatnioną wodę o temperaturze ${reading.tempC.toStringAsFixed(1)}°C.',
        ),
        ActionStep(
          id: '${id}_s2',
          instructionPl:
              'Podaj uzdatniacz wiążący amoniak/azotyny (np. Seachem Prime) oraz dawkę żywych bakterii nitryfikacyjnych.',
        ),
        ActionStep(
          id: '${id}_s3',
          instructionPl:
              'Wstrzymaj karmienie na 48 godzin i maksymalnie zwiększ napowietrzanie (ruch tafli wody).',
        ),
        ActionStep(
          id: '${id}_s4',
          instructionPl:
              'Powtórz test kropelkowy NH₃/NH₄⁺ i NO₂⁻ po 12 godzinach; jeśli poziom > 0.1 mg/L, wykonaj kolejną podmianę 30%.',
        ),
      ],
      safetyWarningsPl: const [
        'Nie czyść wkładów biologicznych filtra — to właśnie tam mieszkają bakterie usuwające amoniak.',
        'Wyłącz ewentualne nawożenie azotem do czasu pełnej stabilizacji cyklu azotowego.',
      ],
      followUpQuestions: const [
        ContextQuestion(
          id: 'q_n_1',
          questionPl: 'Czy w ostatnich 7 dniach płukałeś wkłady filtra w wodzie kranowej?',
          optionsPl: ['Tak', 'Nie'],
        ),
        ContextQuestion(
          id: 'q_n_2',
          questionPl: 'Czy w ostatnich 7 dniach dodawałeś nowe ryby lub rośliny?',
          optionsPl: ['Tak', 'Nie'],
        ),
        ContextQuestion(
          id: 'q_n_3',
          questionPl: 'Czy ryby pobierają pokarm normalnie?',
          optionsPl: ['Tak', 'Słabiej', 'Wcale'],
        ),
      ],
      status: RecommendationStatus.open,
    );
  }

  /// Generates a correlated treatment plan for a video-detected disease,
  /// automatically checking for shrimp/snails and scaleless fish to add critical safety warnings!
  static AdvisorRecommendation buildDiseaseTreatmentPlan({
    required String id,
    required Aquarium aquarium,
    required DiseaseFlag disease,
    required double confidence,
    required List<TankInhabitant> inhabitants,
    required Map<String, FishSpecies> speciesById,
    WaterReading? latestWater,
    BehaviorSnapshot? latestBehavior,
    DateTime? createdAt,
  }) {
    final now = createdAt ?? DateTime.now();
    final hasInverts = hasSensitiveInvertebrates(inhabitants, speciesById);
    final hasScaleless = hasScalelessFish(inhabitants, speciesById);
    final liters30 = calculateWaterChangeLiters(aquarium.volumeLiters, 30);

    final safetyWarnings = <String>[
      if (hasInverts)
        'UWAGA BEZKRĘGOWCE: W zbiorniku żyją krewetki lub ślimaki — NIE stosuj preparatów z miedzią (Cu) ani zieleni malachitowej w pełnej dawce! Rozważ leczenie chorych ryb w zbiorniku szpitalnym.',
      if (hasScaleless)
        'UWAGA RYBY DENNE / BEZŁUSKIE (kiryski, bocje, otoski): stosuj połowę dawki leków lub preparaty łagodne i unikaj soli kuchennej w zbiorniku głównym.',
      'Przed podaniem leku wyjmij z filtra węgiel aktywny, Purigen i wyłącz lampę UV.',
    ];

    final triggers = <String>[
      'Wideo AI: wykryto ${_diseaseTitle(disease)} (${(confidence * 100).round()}%)',
      if (latestBehavior != null && latestBehavior.flashingEventsCount > 0)
        'Zachowanie: ocieranie się o podłoże i dekoracje (${latestBehavior.flashingEventsCount}×)',
      if (latestWater != null)
        'Temperatura wody: ${latestWater.tempC.toStringAsFixed(1)}°C, NO₃⁻: ${latestWater.no3MgL.toStringAsFixed(0)} mg/L',
    ];

    final maxSafeTemp = _maxSafeTemperature(inhabitants, speciesById);
    final targetIchTemp = maxSafeTemp >= 28 ? 28.0 : maxSafeTemp;

    final steps = disease == DiseaseFlag.ich
        ? [
            ActionStep(
              id: '${id}_s1',
              instructionPl:
                  'Wykonaj podmianę 30% wody (${liters30.toStringAsFixed(0)} L) z dokładnym odmuleniem dna, aby usunąć cysty pasożyta.',
            ),
            ActionStep(
              id: '${id}_s2',
              instructionPl:
                  'Stopniowo podnoś temperaturę o max. 1°C/dobę do ${targetIchTemp.toStringAsFixed(1)}°C (bezpieczny limit Twojej obsady) i uruchom silne napowietrzanie.',
            ),
            ActionStep(
              id: '${id}_s3',
              instructionPl: hasInverts
                  ? 'Przenieś chore ryby do zbiornika kwarantannowego / szpitalnego LUB zastosuj preparat bezpieczny dla krewetek i ślimaków (bez miedzi).'
                  : 'Zastosuj dedykowany preparat przeciwko ospie rybiej (Ich) zgodnie z dawkowaniem producenta.',
            ),
            ActionStep(
              id: '${id}_s4',
              instructionPl:
                  'Kontynuuj kurację przez 3 dni po całkowitym zniknięciu białych punktów na podglądzie Wideo 24/7.',
            ),
          ]
        : [
            ActionStep(
              id: '${id}_s1',
              instructionPl:
                  'Wykonaj podmianę 30% wody (${liters30.toStringAsFixed(0)} L) i sprawdź NH₃/NO₂⁻/NO₃⁻.',
            ),
            ActionStep(
              id: '${id}_s2',
              instructionPl:
                  'Rozważ izolację chorej ryby w zbiorniku szpitalnym z mocnym napowietrzaniem.',
            ),
            ActionStep(
              id: '${id}_s3',
              instructionPl: hasInverts
                  ? 'Zastosuj preparat naturalny (liście ketapangu, garbniki) lub kurację w zbiorniku szpitalnym bez krewetek.'
                  : 'Wdróż ukierunkowany preparat na ${_diseaseTitle(disease).toLowerCase()} po wyjęciu węgla z filtra.',
            ),
          ];

    return AdvisorRecommendation(
      id: id,
      aquariumId: aquarium.id,
      createdAt: now,
      titlePl: 'Plan leczenia AI: ${_diseaseTitle(disease)}',
      severity: AlertSeverity.critical,
      correlatedTriggers: triggers,
      rootCauseExplanationPl:
          'System Wideo AI wykrył wizualne objawy choroby ${_diseaseTitle(disease)} z pewnością ${(confidence * 100).round()}%. '
          'Plan uwzględnia litraż zbiornika (${aquarium.volumeLiters.toStringAsFixed(0)} L) oraz wrażliwość obecnej obsady.',
      suggestedWaterChangePct: 30,
      suggestedWaterChangeLiters: liters30,
      steps: steps,
      safetyWarningsPl: safetyWarnings,
      followUpQuestions: const [
        ContextQuestion(
          id: 'q_dis_1',
          questionPl: 'Czy objawy widać na jednej rybie, czy na kilku osobnikach?',
          optionsPl: ['Jedna ryba', 'Kilka ryb'],
        ),
        ContextQuestion(
          id: 'q_dis_2',
          questionPl: 'Czy w ostatnich 14 dniach wpuszczałeś nowe ryby bez kwarantanny?',
          optionsPl: ['Tak', 'Nie'],
        ),
      ],
      status: RecommendationStatus.open,
    );
  }

  /// Generates a correlated plan for hypoxia / surface gasping behavioral anomaly.
  static AdvisorRecommendation buildHypoxiaPlan({
    required String id,
    required Aquarium aquarium,
    required BehaviorSnapshot behavior,
    WaterReading? latestWater,
    DateTime? createdAt,
  }) {
    final now = createdAt ?? DateTime.now();
    final liters = calculateWaterChangeLiters(aquarium.volumeLiters, 25);

    return AdvisorRecommendation(
      id: id,
      aquariumId: aquarium.id,
      createdAt: now,
      titlePl: 'Pilne: Przyducha — ryby pływają przy tafli wody',
      severity: AlertSeverity.critical,
      correlatedTriggers: [
        'Analiza behawioralna: czas przy tafli ${behavior.surfaceTimePct.toStringAsFixed(0)}% (norma < 15%)',
        if (latestWater != null)
          'Tlen O₂: ${latestWater.dissolvedO2MgL.toStringAsFixed(1)} mg/L, Temp: ${latestWater.tempC.toStringAsFixed(1)}°C',
        if (aquarium.co2Enabled) 'W zbiorniku aktywne jest dozowanie CO₂',
      ],
      rootCauseExplanationPl:
          'Ryby łapiące powietrze przy powierzchni świadczą o niedoborze tlenu, przedawkowaniu CO₂, '
          'zbyt wysokiej temperaturze lub podrażnieniu skrzeli przez amoniak/azotyny.',
      suggestedWaterChangePct: 25,
      suggestedWaterChangeLiters: liters,
      steps: [
        if (aquarium.co2Enabled)
          ActionStep(
            id: '${id}_co2',
            instructionPl: 'NATYCHMIAST zakręć/wyłącz dozowanie CO₂!',
          ),
        ActionStep(
          id: '${id}_s1',
          instructionPl:
              'Skieruj wylot filtra w górę, aby mocno wzburzyć taflę wody, i włącz dodatkowy napowietrzacz.',
        ),
        ActionStep(
          id: '${id}_s2',
          instructionPl:
              'Sprawdź temperaturę wody oraz zmierz testem NH₃/NH₄⁺ i NO₂⁻.',
        ),
        ActionStep(
          id: '${id}_s3',
          instructionPl:
              'Wykonaj chłodzącą/odświeżającą podmianę 25% wody (${liters.toStringAsFixed(0)} L) z uzdatniaczem.',
        ),
      ],
      safetyWarningsPl: const [
        'Przy wyższej temperaturze woda rozpuszcza mniej tlenu — sprawdź, czy grzałka się nie zacięła.',
      ],
      followUpQuestions: const [
        ContextQuestion(
          id: 'q_hyp_1',
          questionPl: 'Czy w ciągu ostatnich 24h wystąpiła przerwa w dostawie prądu lub spadek pracy filtra?',
          optionsPl: ['Tak', 'Nie'],
        ),
      ],
      status: RecommendationStatus.open,
    );
  }

  /// Refines an open recommendation dynamically when the user answers a contextual follow-up question.
  static AdvisorRecommendation applyContextAnswer({
    required AdvisorRecommendation recommendation,
    required String questionId,
    required String selectedOptionPl,
  }) {
    final updatedQuestions = recommendation.followUpQuestions
        .map(
          (q) => q.id == questionId
              ? q.copyWith(selectedOptionPl: selectedOptionPl)
              : q,
        )
        .toList();

    var extraNote = '';
    final extraSteps = List<ActionStep>.from(recommendation.steps);

    if (questionId == 'q_n_1' && selectedOptionPl == 'Tak') {
      extraNote =
          ' [Doprecyzowano z kontekstu: płukanie filtra w chlorowanej kranówce zniszczyło florę nitryfikacyjną — konieczne codzienne dawkowanie bakterii przez 7 dni.]';
      if (!extraSteps.any((s) => s.id == '${recommendation.id}_ctx_bact')) {
        extraSteps.insert(
          1,
          ActionStep(
            id: '${recommendation.id}_ctx_bact',
            instructionPl:
                'Dodatkowy krok (z kontekstu): podawaj bakterie nitryfikacyjne codziennie przez 7 dni po płukaniu filtra w kranówce.',
          ),
        );
      }
    } else if (questionId == 'q_dis_1' && selectedOptionPl == 'Jedna ryba') {
      extraNote =
          ' [Doprecyzowano: przy pojedynczym chorym osobniku przenieś go natychmiast do zbiornika szpitalnego, aby ochronić resztę obsady.]';
    } else if (questionId == 'q_t2_1' && selectedOptionPl == 'Tak') {
      extraNote =
          ' [Doprecyzowano: niedawne dodanie nowych ryb zwiększa ryzyko zawleczenia pasożytów — bacznie obserwuj skórę i płetwy na Wideo 24/7 przez 14 dni.]';
    } else if (selectedOptionPl == 'Wcale') {
      extraNote =
          ' [Doprecyzowano: brak apetytu świadczy o silnym stresie — sprawdź natychmiast NO₂⁻ i temperaturę.]';
    }

    return recommendation.copyWith(
      followUpQuestions: updatedQuestions,
      steps: extraSteps,
      rootCauseExplanationPl: extraNote.isEmpty
          ? recommendation.rootCauseExplanationPl
          : '${recommendation.rootCauseExplanationPl}$extraNote',
    );
  }

  static double _maxSafeTemperature(
    List<TankInhabitant> inhabitants,
    Map<String, FishSpecies> speciesById,
  ) {
    final maxTemps = inhabitants
        .where((i) => i.quantity > 0)
        .map((i) => speciesById[i.speciesId]?.tempMaxC)
        .whereType<double>()
        .toList();
    if (maxTemps.isEmpty) return 28.0;
    maxTemps.sort();
    // Allow slight short-term therapeutic margin (+1°C) up to 28°C unless coldwater species present
    return (maxTemps.first + 1.0).clamp(24.0, 28.0);
  }

  static String _diseaseTitle(DiseaseFlag flag) => switch (flag) {
        DiseaseFlag.ich => 'Ospa rybia (Ich)',
        DiseaseFlag.finRot => 'Martwica płetw',
        DiseaseFlag.fungus => 'Pleśniawka',
        DiseaseFlag.dropsy => 'Puchlina wodna',
        DiseaseFlag.velvet => 'Choroba aksamitna (Oodinoza)',
        DiseaseFlag.cloudyEye => 'Zmętnienie oczu',
        DiseaseFlag.clampedFins => 'Sklejone płetwy',
        DiseaseFlag.none => 'Brak',
      };
}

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
          ? 'Niepokojący odczyt NH₃ (${reading.nh3MgL.toStringAsFixed(2)} mg/L) — wymaga pilnej weryfikacji'
          : 'Niepokojący odczyt NO₂⁻ (${reading.no2MgL.toStringAsFixed(2)} mg/L) — wymaga pilnej weryfikacji',
      severity: AlertSeverity.critical,
      correlatedTriggers: triggers,
      rootCauseExplanationPl:
          'Zarejestrowano wysoki wynik związków azotu dla zbiornika ${aquarium.volumeLiters.toStringAsFixed(0)} L. '
          'Pojedynczy pomiar nie przesądza jeszcze o przyczynie (może to być błąd testu lub wczesne przeciążenie cyklu azotowego). '
          'Najpierw zweryfikuj wynik, a w razie potwierdzenia rozważ bezpieczną podmianę wody.',
      suggestedWaterChangePct: changePct,
      suggestedWaterChangeLiters: liters,
      steps: [
        ActionStep(
          id: '${id}_s0',
          instructionPl:
              'Najpierw powtórz test (sprawdź jednostki mg/L, datę ważności odczynnika) i porównaj wynik z zachowaniem ryb.',
        ),
        ActionStep(
          id: '${id}_s1',
          instructionPl:
              'Jeśli wynik się potwierdzi: podmień ${changePct.toStringAsFixed(0)}% wody (${liters.toStringAsFixed(0)} L) na uzdatnioną wodę o zbliżonej temperaturze (${reading.tempC.toStringAsFixed(1)}°C).',
        ),
        ActionStep(
          id: '${id}_s2',
          instructionPl:
              'Zwiększ napowietrzanie (ruch tafli wody) i wstrzymaj karmienie na 24–48 godzin do czasu ustabilizowania wyników.',
        ),
        ActionStep(
          id: '${id}_s3',
          instructionPl:
              'Sprawdź pracę filtra (nie płucz wkładów biologicznych w kranówce) i powtórz pomiar po 12 godzinach.',
        ),
      ],
      safetyWarningsPl: const [
        'Nie wyciągaj ostatecznej diagnozy z jednego pomiaru — zawsze potwierdź niepokojący wynik drugim testem.',
        'Nie czyść wkładów biologicznych filtra w chlorowanej wodzie kranowej.',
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

  /// Story 1 (Ernest): Generates a cautious, evidence-first investigation guide for a possible
  /// visual health concern — distinguishes possibility from diagnosis, communicates uncertainty,
  /// and NEVER prescribes medication or dosing based only on camera analysis.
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
      'Posejdon nie stawia diagnozy weterynaryjnej ani nie przepisuje leków czy dawek na podstawie samej analizy obrazu z kamery.',
      if (hasInverts)
        'UWAGA BEZKRĘGOWCE: W zbiorniku żyją krewetki lub ślimaki — jeśli lekarz weterynarii zaleci terapię, pamiętaj o wysokiej wrażliwości bezkręgowców na miedź (Cu) i niektóre preparaty!',
      if (hasScaleless)
        'UWAGA RYBY DENNE / BEZŁUSKIE (kiryski, bocje, otoski): poinformuj specjalistę o ich obecności przed ewentualnym stosowaniem jakichkolwiek preparatów.',
    ];

    final triggers = <String>[
      'Możliwa obserwacja wizualna (nie diagnoza): ${_diseaseTitle(disease)} — pewność kamery ${(confidence * 100).round()}%',
      if (latestBehavior != null && latestBehavior.flashingEventsCount > 0)
        'Zaobserwowane zachowanie: ocieranie się o podłoże/dekoracje (${latestBehavior.flashingEventsCount}×)',
      if (latestWater != null)
        'Ostatnie parametry wody: Temp ${latestWater.tempC.toStringAsFixed(1)}°C, NO₃⁻ ${latestWater.no3MgL.toStringAsFixed(0)} mg/L',
    ];

    final steps = [
      ActionStep(
        id: '${id}_s1',
        instructionPl:
            'Obejrzyj rybę bezpośrednio z bliska w dobrym świetle (bez odbić szyby), aby zweryfikować, czy obserwacja z kamery (${(confidence * 100).round()}%) nie jest fałszywym alarmem.',
      ),
      ActionStep(
        id: '${id}_s2',
        instructionPl:
            'Zmierz kluczowe parametry wody (temperatura, pH, NH₃/NH₄⁺, NO₂⁻, NO₃⁻) — stres wodny często imituje lub wywołuje zmiany skórne.',
      ),
      ActionStep(
        id: '${id}_s3',
        instructionPl:
            'Jeśli woda wymaga odświeżenia, rozważ ostrożną podmianę do 30% (${liters30.toStringAsFixed(0)} L) o identycznej temperaturze oraz zapewnij dobre napowietrzanie.',
      ),
      ActionStep(
        id: '${id}_s4',
        instructionPl:
            'Jeśli potwierdzisz niepokojące objawy na żywo, skonsultuj się z wykwalifikowanym lekarzem weterynarii specjalizującym się w rybach (ichtiopatologiem) przed podaniem jakichkolwiek leków.',
      ),
    ];

    return AdvisorRecommendation(
      id: id,
      aquariumId: aquarium.id,
      createdAt: now,
      titlePl: 'Możliwy problem zdrowotny (${(confidence * 100).round()}%): ${_diseaseTitle(disease)} — do weryfikacji',
      severity: AlertSeverity.critical,
      correlatedTriggers: triggers,
      rootCauseExplanationPl:
          'Kamera wychwyciła wzorzec wizualny mogący odpowiadać: ${_diseaseTitle(disease)} '
          '(pewność ${(confidence * 100).round()}% — obraz z kamery bywa niejednoznaczny i nie zastępuje diagnozy). '
          'Sprawdź rybę osobiście, zweryfikuj parametry wody (${aquarium.volumeLiters.toStringAsFixed(0)} L) '
          'i w razie potwierdzenia skonsultuj postępowanie ze specjalistą.',
      suggestedWaterChangePct: 30,
      suggestedWaterChangeLiters: liters30,
      steps: steps,
      safetyWarningsPl: safetyWarnings,
      followUpQuestions: const [
        ContextQuestion(
          id: 'q_dis_1',
          questionPl: 'Czy potwierdzasz te objawy gołym okiem na jednej rybie, czy na kilku?',
          optionsPl: ['Jedna ryba', 'Kilka ryb', 'Fałszywy alarm'],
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
    } else if (questionId == 'q_dis_1' && selectedOptionPl == 'Fałszywy alarm') {
      return recommendation.copyWith(
        followUpQuestions: updatedQuestions,
        status: RecommendationStatus.resolved,
        rootCauseExplanationPl:
            '${recommendation.rootCauseExplanationPl} [Oznaczono przez właściciela jako fałszywy alarm po obejrzeniu ryby na żywo.]',
      );
    } else if (questionId == 'q_dis_1' && selectedOptionPl == 'Jedna ryba') {
      extraNote =
          ' [Doprecyzowano: przy pojedynczym osobniku z objawami obserwuj go uważnie i skonsultuj z weterynarzem zasadność izolacji w zbiorniku kwarantannowym.]';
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

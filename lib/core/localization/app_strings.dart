import '../domain/models.dart';

/// Centralized 100% Polish user-facing strings and aquarist glossary.
/// Structured so adding English (en) or ARB localization later is trivial.
abstract final class AppStrings {
  static const String appName = 'AquaSense AI';
  static const String appSubtitle = 'Inteligentne akwarium i monitoring AI 24/7';

  // Navigation tabs (5 bottom tabs)
  static const String tabDashboard = 'Pulpit';
  // Single words: five tabs leave ~75 pt each, longer labels wrap.
  static const String tabVideo = 'Wideo';
  static const String tabWaterSensors = 'Woda';
  static const String tabStockingAdvisor = 'Obsada';
  static const String tabAquariums = 'Akwaria';

  // Sub-tabs
  static const String segWaterParams = 'Parametry wody';
  static const String segSensors = 'Sensory';
  static const String segSensorTodo = 'To-Do sensorów';
  static const String segAdvisor = 'Doradca AI';
  static const String segStocking = 'Obsada';
  static const String segContextJournal = 'Dziennik';

  // Status labels
  static const String statusHealthy = 'W normie';
  static const String statusWarning = 'Wymaga uwagi';
  static const String statusCritical = 'Alarm krytyczny';
  static const String statusAiActive = 'Monitoring AI 24/7';

  // Common actions
  static const String add = 'Dodaj';
  static const String save = 'Zapisz';
  static const String cancel = 'Anuluj';
  static const String delete = 'Usuń';
  static const String edit = 'Edytuj';
  static const String close = 'Zamknij';
  static const String ignore = 'Ignoruj';
  static const String confirm = 'Potwierdź';
  static const String reset = 'Resetuj';

  // Dashboard
  static const String tankHealthScore = 'Indeks zdrowia zbiornika';
  static const String scoreWater = 'Woda';
  static const String scoreBehavior = 'Zachowanie';
  static const String scoreVideo = 'Zdrowie wideo';
  static const String scoreSensors = 'Sensory';
  static const String livePreviewTitle = 'Podgląd wideo 24/7';
  static const String expandVideo = 'Pełny ekran AI';
  static const String activeAlerts = 'Aktywne alerty i priorytet';
  static const String seeActionPlan = 'Zobacz plan działania';
  static const String keyWaterParams = 'Kluczowe parametry wody';
  static const String quickActions = 'Szybkie akcje';
  static const String qaAddReading = 'Dodaj pomiar';
  static const String qaLogWaterChange = 'Podmiana wody';
  static const String qaScanFish = 'Skanuj rybę';
  static const String qaSensorTodo = 'To-Do sensorów';

  // Video 24/7
  static const String videoSourceSim = 'Symulacja AI (Demo)';
  static const String videoSourcePhone = 'Kamera telefonu (Na żywo)';
  static const String videoSourceFile = 'Własny plik wideo';
  static const String videoSourceRtsp = 'Kamera IP / RTSP (Etap 2)';
  static const String hudSpecies = 'Gatunki';
  static const String hudDiseases = 'Choroby';
  static const String hudBehavior = 'Zachowanie';
  static const String monitoringPrototypeNote =
      'Tryb lokalny (Prototyp): ciągła analiza z kamery telefonu działa przy aktywnej aplikacji. '
      'Pełna analiza w tle 24/7 ze strumienia RTSP działa przez Worker 24/7 (Backend Etap 2).';
  static const String monitoringBackendNote =
      'Worker 24/7 (Backend): podłączony do strumienia WebSocket i serwera analizy RTSP.';

  // Demo Simulator
  static const String demoTitle = 'Tryb Demo i Symulacja';
  static const String demoSubtitle =
      'Wywołaj realistyczne scenariusze awaryjne, aby przetestować cały obieg: '
      'detekcja → powiadomienie push → korelacja AI → plan działania.';

  static String tankTypeLabel(TankType type) => switch (type) {
        TankType.freshwater => 'Słodkowodne towarzyskie',
        TankType.planted => 'Roślinne',
        TankType.biotope => 'Biotopowe',
        TankType.marine => 'Morskie (Rafowe)',
        TankType.shrimp => 'Krewetkarium',
        TankType.quarantine => 'Kwarantannowe / Szpitalne',
      };

  static String cyclingStatusLabel(CyclingStatus status) => switch (status) {
        CyclingStatus.cycling => 'W trakcie dojrzewania',
        CyclingStatus.mature => 'Dojrzałe (stabilny cykl azotowy)',
        CyclingStatus.unstable => 'Niestabilny cykl azotowy',
      };

  static String plantDensityLabel(PlantDensity density) => switch (density) {
        PlantDensity.none => 'Brak roślin',
        PlantDensity.low => 'Niska gęstość',
        PlantDensity.medium => 'Średnia gęstość',
        PlantDensity.heavy => 'Gęsto zarośnięte',
      };

  static String waterSourceLabel(WaterSource source) => switch (source) {
        WaterSource.tap => 'Woda kranowa (kranówka)',
        WaterSource.roRemineralized => 'Woda RO (remineralizowana)',
        WaterSource.mixed => 'Mieszana (RO + kranówka)',
      };

  static String cameraSourceLabel(CameraSourceMode mode) => switch (mode) {
        CameraSourceMode.simulated => videoSourceSim,
        CameraSourceMode.phoneCamera => videoSourcePhone,
        CameraSourceMode.localVideo => videoSourceFile,
        CameraSourceMode.rtsp => videoSourceRtsp,
      };

  static String speciesCategoryLabel(SpeciesCategory category) =>
      switch (category) {
        SpeciesCategory.fish => 'Ryba',
        SpeciesCategory.shrimp => 'Krewetka',
        SpeciesCategory.snail => 'Ślimak',
        SpeciesCategory.coral => 'Koralowiec',
      };

  static String temperamentLabel(Temperament temperament) =>
      switch (temperament) {
        Temperament.peaceful => 'Łagodny',
        Temperament.semiAggressive => 'Półagresywny',
        Temperament.aggressive => 'Agresywny',
        Temperament.territorial => 'Terytorialny',
      };

  static String swimmingZoneLabel(SwimmingZone zone) => switch (zone) {
        SwimmingZone.top => 'Góra (tafla)',
        SwimmingZone.middle => 'Środek (toń)',
        SwimmingZone.bottom => 'Dół (strefa denna)',
        SwimmingZone.all => 'Wszystkie strefy',
      };

  static String careDifficultyLabel(CareDifficulty diff) => switch (diff) {
        CareDifficulty.easy => 'Łatwy',
        CareDifficulty.medium => 'Średni',
        CareDifficulty.hard => 'Wymagający',
      };

  static String behaviorTagLabel(BehaviorTag tag) => switch (tag) {
        BehaviorTag.normalSwimming => 'Spokojne pływanie',
        BehaviorTag.surfaceGasping => 'Przyducha (pływanie przy tafli)',
        BehaviorTag.flashing => 'Ocieranie się o podłoże i dekoracje',
        BehaviorTag.lethargy => 'Apatia / ospałość',
        BehaviorTag.hiding => 'Ukrywanie się',
        BehaviorTag.chasingAggression => 'Agresja / gonienie',
        BehaviorTag.schooling => 'Zwarta ławica',
        BehaviorTag.feeding => 'Żerowanie',
      };

  static String diseaseFlagLabel(DiseaseFlag flag) => switch (flag) {
        DiseaseFlag.none => 'Brak objawów',
        DiseaseFlag.ich => 'Ospa rybia (Ich)',
        DiseaseFlag.finRot => 'Martwica płetw',
        DiseaseFlag.fungus => 'Pleśniawka',
        DiseaseFlag.dropsy => 'Puchlina wodna',
        DiseaseFlag.velvet => 'Choroba aksamitna (Oodinoza)',
        DiseaseFlag.cloudyEye => 'Zmętnienie oczu',
        DiseaseFlag.clampedFins => 'Sklejone płetwy',
      };

  static String sensorTypeLabel(SensorType type) => switch (type) {
        SensorType.temperature => 'Sonda temperatury',
        SensorType.phProbe => 'Sonda pH',
        SensorType.tdsEc => 'Czujnik TDS / przewodności',
        SensorType.waterLevel => 'Czujnik poziomu wody (ATO)',
        SensorType.leakDetector => 'Czujnik wycieku wody',
        SensorType.ipCamera => 'Kamera IP 24/7',
        SensorType.smartFeeder => 'Karmnik automatyczny',
        SensorType.heaterController => 'Termostat grzałki',
        SensorType.filterFlow => 'Czujnik przepływu filtra',
      };

  static String sensorStatusLabel(SensorStatus status) => switch (status) {
        SensorStatus.online => 'Online',
        SensorStatus.offline => 'Offline',
        SensorStatus.needsCalibration => 'Wymaga kalibracji',
        SensorStatus.lowBattery => 'Słaba bateria',
      };

  static String sensorConnectionLabel(SensorConnectionMode mode) =>
      switch (mode) {
        SensorConnectionMode.simulated => 'Symulowany',
        SensorConnectionMode.mqtt => 'MQTT (ESP32)',
        SensorConnectionMode.ble => 'Bluetooth BLE',
        SensorConnectionMode.wifiHttp => 'Wi-Fi HTTP',
        SensorConnectionMode.rtsp => 'RTSP',
      };

  static String sensorTodoCategoryLabel(SensorTodoCategory category) =>
      switch (category) {
        SensorTodoCategory.recommendedHardware =>
          'Rekomendowane czujniki do dokupienia',
        SensorTodoCategory.installation => 'Montaż i instalacja',
        SensorTodoCategory.pairing => 'Konfiguracja i parowanie',
        SensorTodoCategory.calibration => 'Kalibracja sond',
        SensorTodoCategory.maintenance => 'Konserwacja czujników',
      };

  static String priorityLabel(TodoPriority priority) => switch (priority) {
        TodoPriority.high => 'Wysoki',
        TodoPriority.medium => 'Średni',
        TodoPriority.low => 'Niski',
      };

  static String contextCategoryLabel(ContextCategory category) =>
      switch (category) {
        ContextCategory.waterChange => 'Podmiana wody',
        ContextCategory.newInhabitant => 'Nowa obsada / rośliny',
        ContextCategory.feedingChange => 'Zmiana karmienia',
        ContextCategory.medication => 'Podanie leku / preparatu',
        ContextCategory.fertilization => 'Nawożenie roślin',
        ContextCategory.equipmentChange => 'Serwis filtra / sprzętu',
        ContextCategory.powerOutage => 'Przerwa w dostawie prądu',
        ContextCategory.manualObservation => 'Obserwacja własna',
        ContextCategory.aiFollowupAnswer => 'Odpowiedź dla Doradcy AI',
      };

  static String alertTierLabel(AlertTier tier) => switch (tier) {
        AlertTier.critical => 'Krytyczny',
        AlertTier.warning => 'Ostrzeżenie',
        AlertTier.info => 'Informacja',
      };

  static String severityLabel(AlertSeverity severity) => switch (severity) {
        AlertSeverity.critical => 'Krytyczny',
        AlertSeverity.warning => 'Ostrzeżenie',
        AlertSeverity.info => 'Informacja',
      };

  static String healthStateLabel(InhabitantHealthState state) =>
      switch (state) {
        InhabitantHealthState.healthy => 'Zdrowa',
        InhabitantHealthState.watch => 'Obserwacja',
        InhabitantHealthState.sick => 'Chora',
        InhabitantHealthState.quarantined => 'Kwarantanna',
      };

  static String recommendationStatusLabel(RecommendationStatus status) =>
      switch (status) {
        RecommendationStatus.open => 'Otwarty',
        RecommendationStatus.inProgress => 'W trakcie realizacji',
        RecommendationStatus.resolved => 'Rozwiązany',
      };

  static String videoEventTypeLabel(VideoEventType type) => switch (type) {
        VideoEventType.speciesDiscovered => 'Rozpoznano nowy gatunek',
        VideoEventType.diseaseSuspected => 'Podejrzenie choroby',
        VideoEventType.behaviorAnomaly => 'Anomalia behawioralna',
        VideoEventType.motionSpike => 'Wzmożony ruch',
        VideoEventType.monitoringHeartbeat => 'Raport 24/7',
      };

  static String careReminderCategoryLabel(CareReminderCategory category) =>
      switch (category) {
        CareReminderCategory.waterChange => 'Podmiana wody',
        CareReminderCategory.waterTesting => 'Pomiar parametrów wody',
        CareReminderCategory.filterMaintenance => 'Serwis filtra',
        CareReminderCategory.fertilization => 'Nawożenie / suplementacja',
        CareReminderCategory.feedingCheck => 'Kontrola karmienia',
        CareReminderCategory.custom => 'Własne zadanie',
      };

  static const Map<DiseaseFlag, DiseaseProfile> diseaseProfiles = {
    DiseaseFlag.ich: DiseaseProfile(
      flag: DiseaseFlag.ich,
      namePl: 'Możliwe objawy: Ospa rybia (Ich)',
      symptomsPl: [
        'Drobne, białe punkciki przypominające kaszę mannę na płetwach lub ciele (mogą być też artefaktem światła lub drobinek w wodzie)',
        'Możliwe ocieranie się ryb o podłoże, korzenie lub dekoracje',
        'Przyspieszony oddech lub sklejone płetwy',
      ],
      contagiousnessPl:
          'Uwaga (niepewność wizualna): Kamera nie stawia diagnozy — jeśli białe punkciki potwierdzisz gołym okiem, pasożyt może szybko rozprzestrzeniać się w zbiorniku.',
      quarantineAdvicePl:
          'Najpierw obejrzyj rybę z bliska w dobrym świetle i zweryfikuj temperaturę oraz NH₃/NO₂⁻. Rozważ konsultację z weterynarzem ichtiopatologiem przed przeniesieniem do zbiornika kwarantannowego.',
      treatmentOverviewPl:
          'Posejdon nie przepisuje leków ani dawek na podstawie samej kamery. Bezpieczne kolejne kroki: powtórzenie testów wody, obserwacja z bliska oraz konsultacja z wykwalifikowanym lekarzem weterynarii zajmującym się rybami.',
    ),
    DiseaseFlag.finRot: DiseaseProfile(
      flag: DiseaseFlag.finRot,
      namePl: 'Możliwe objawy: Martwica płetw',
      symptomsPl: [
        'Postrzępione, mlecznobiałe lub zaczerwienione krawędzie płetw (do odróżnienia od mechanicznych podgryzień przez inne ryby)',
        'Stopniowy ubytek tkanki płetwowej',
        'Możliwe osłabienie aktywności lub chowanie się',
      ],
      contagiousnessPl:
          'Niepewność obserwacji: Uszkodzenia płetw często wynikają ze stresu, jakości wody lub agresji współmieszkańców — kamera nie przesądza przyczyny.',
      quarantineAdvicePl:
          'Sprawdź z bliska, czy inne ryby nie podgryzają płetw oraz zmierz NH₃/NH₄⁺, NO₂⁻ i NO₃⁻.',
      treatmentOverviewPl:
          'Posejdon nie przepisuje preparatów leczniczych z analizy wideo. Zweryfikuj jakość wody i skonsultuj dalsze kroki z weterynarzem ichtiopatologiem.',
    ),
    DiseaseFlag.fungus: DiseaseProfile(
      flag: DiseaseFlag.fungus,
      namePl: 'Możliwe objawy: Pleśniawka',
      symptomsPl: [
        'Białawy lub szarawy nalot przypominający kępki waty na skórze lub płetwach',
        'Często pojawia się w miejscu drobnych otarć',
        'Możliwa ospałość i spadek apetytu',
      ],
      contagiousnessPl:
          'Niepewność obserwacji: Obraz może przypominać infekcję bakteryjną lub uszkodzenie śluzu — wymaga obejrzenia ryby z bliska.',
      quarantineAdvicePl:
          'Sprawdź stan fizyczny ryby i parametry wody. Przy postępujących zmianach skontaktuj się z weterynarzem zajmującym się rybami.',
      treatmentOverviewPl:
          'Nie stosuj leków wyłącznie na podstawie alertu kamery — najpierw zweryfikuj obserwację osobiście i sprawdź parametry wody.',
    ),
    DiseaseFlag.dropsy: DiseaseProfile(
      flag: DiseaseFlag.dropsy,
      namePl: 'Możliwe objawy: Puchlina wodna',
      symptomsPl: [
        'Wyraźnie powiększony brzuch lub odstające łuski (do odróżnienia od przejedzenia lub ciąży/ikry)',
        'Możliwy wytrzeszcz oczu lub cięższy oddech',
      ],
      contagiousnessPl:
          'Niepewność obserwacji: Kamera może pomylić zaokrąglony brzuch po karmieniu z obrzękiem — konieczna weryfikacja z góry i z boku.',
      quarantineAdvicePl:
          'Obejrzyj rybę z góry (czy łuski odstają), zmierz NH₃/NO₂⁻ i skonsultuj się pilnie z weterynarzem ichtiopatologiem.',
      treatmentOverviewPl:
          'Posejdon nie zaleca dawkowania leków z samego wideo. Najpierw zweryfikuj stan ryby na żywo oraz parametry wody.',
    ),
    DiseaseFlag.velvet: DiseaseProfile(
      flag: DiseaseFlag.velvet,
      namePl: 'Możliwe objawy: Choroba aksamitna (Oodinoza)',
      symptomsPl: [
        'Złotawy lub pylisty nalot widoczny pod światło (często trudny do odróżnienia od odbić światła w kamerze)',
        'Możliwe częste ocieranie się i sklejone płetwy',
      ],
      contagiousnessPl:
          'Wysoka niepewność na samej kamerze — zweryfikuj rybę latarką pod kątem w zaciemnionym pokoju.',
      quarantineAdvicePl:
          'Sprawdź parametry wody, zachowanie wszystkich ryb i skonsultuj objawy z lekarzem weterynarii.',
      treatmentOverviewPl:
          'Nie wdrażaj chemii na podstawie samego obrazu z kamery — najpierw potwierdź objawy osobiście.',
    ),
    DiseaseFlag.cloudyEye: DiseaseProfile(
      flag: DiseaseFlag.cloudyEye,
      namePl: 'Możliwe objawy: Zmętnienie oczu',
      symptomsPl: [
        'Mleczna mgiełka na rogówce oka (może być odbiciem lampy na szybie)',
        'Ostrożniejsze pływanie',
      ],
      contagiousnessPl:
          'Niepewność obserwacji: Często wynika z urazu mechanicznego lub pogorszenia jakości wody (wysokie NO₃⁻).',
      quarantineAdvicePl:
          'Sprawdź rybę z bliska bez odblasków i zmierz azotany (NO₃⁻), pH oraz amoniak.',
      treatmentOverviewPl:
          'Zweryfikuj parametry wody i obserwuj, czy objaw się cofa; w razie pogorszenia skonsultuj się ze specjalistą.',
    ),
    DiseaseFlag.clampedFins: DiseaseProfile(
      flag: DiseaseFlag.clampedFins,
      namePl: 'Możliwe objawy: Sklejone płetwy (stres)',
      symptomsPl: [
        'Płetwy ściśle przylegające do ciała zamiast naturalnie rozłożonych',
        'Chowanie się lub kołyszące pływanie',
      ],
      contagiousnessPl:
          'Niespecyficzny sygnał stresu — nie oznacza automatycznie konkretnej choroby.',
      quarantineAdvicePl:
          'Najpierw zmierz temperaturę, pH, NH₃/NH₄⁺ i NO₂⁻ oraz sprawdź pracę grzałki i filtra.',
      treatmentOverviewPl:
          'Poszukaj przyczyny stresu (parametry wody, chłód, agresja) i obserwuj rybę po wyeliminowaniu czynników środowiskowych.',
    ),
  };
}

import '../domain/models.dart';

/// Centralized 100% Polish user-facing strings and aquarist glossary.
/// Structured so adding English (en) or ARB localization later is trivial.
abstract final class AppStrings {
  static const String appName = 'AquaSense AI';
  static const String appSubtitle = 'Inteligentne akwarium i monitoring AI 24/7';

  // Navigation tabs (5 bottom tabs)
  static const String tabDashboard = 'Pulpit';
  static const String tabVideo = 'Wideo 24/7';
  static const String tabWaterSensors = 'Woda i Sensory';
  static const String tabStockingAdvisor = 'Obsada i Doradca';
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

  static const Map<DiseaseFlag, DiseaseProfile> diseaseProfiles = {
    DiseaseFlag.ich: DiseaseProfile(
      flag: DiseaseFlag.ich,
      namePl: 'Ospa rybia (Ich)',
      symptomsPl: [
        'Drobne, białe punkciki przypominające kaszę mannę na płetwach i ciele',
        'Ocieranie się ryb o podłoże, korzenie i kamienie',
        'Przyspieszony oddech i sklejone płetwy',
      ],
      contagiousnessPl: 'Bardzo wysoka — pasożyt szybko rozprzestrzenia się w całym zbiorniku',
      quarantineAdvicePl:
          'W przypadku pojedynczych ryb rozważ zbiornik kwarantannowy / szpitalny; przy wielu rybach lecz cały zbiornik główny po wyjęciu węgla aktywnego.',
      treatmentOverviewPl:
          'Stopniowe podniesienie temperatury (o ile obsada to toleruje), silne napowietrzanie, dokładne odmulenie dna oraz kuracja bezpieczna dla obecnych bezkręgowców.',
    ),
    DiseaseFlag.finRot: DiseaseProfile(
      flag: DiseaseFlag.finRot,
      namePl: 'Martwica płetw',
      symptomsPl: [
        'Postrzępione, mlecznobiałe lub zaczerwienione krawędzie płetw',
        'Stopniowy ubytek tkanki płetwowej',
        'Osłabienie apetytu i chowanie się w roślinach',
      ],
      contagiousnessPl: 'Umiarkowana — zwykle wywołana stresem i pogorszeniem jakości wody',
      quarantineAdvicePl:
          'Izoluj silnie osłabione osobniki w zbiorniku szpitalnym z bardzo czystą, dobrze natlenioną wodą.',
      treatmentOverviewPl:
          'Natychmiastowa poprawa parametrów wody (podmiana 30–40%), dodatek liści ketapangu / garbników, a w zaawansowanym stadium preparat antybakteryjny.',
    ),
    DiseaseFlag.fungus: DiseaseProfile(
      flag: DiseaseFlag.fungus,
      namePl: 'Pleśniawka',
      symptomsPl: [
        'Białawy lub szarawy nalot przypominający kępki waty na skórze lub płetwach',
        'Często pojawia się w miejscu urazów mechanicznych',
        'Ospałość i brak apetytu',
      ],
      contagiousnessPl: 'Umiarkowana — atakuje głównie ryby z uszkodzonym śluzem',
      quarantineAdvicePl:
          'Zalecana kwarantanna chorej ryby w zbiorniku szpitalnym, aby uniknąć stresu ze strony współmieszkańców.',
      treatmentOverviewPl:
          'Podmiana wody, preparat przeciwgrzybiczy (uwaga na bezkręgowce!), utrzymanie czystego podłoża i stabilnej temperatury.',
    ),
    DiseaseFlag.dropsy: DiseaseProfile(
      flag: DiseaseFlag.dropsy,
      namePl: 'Puchlina wodna',
      symptomsPl: [
        'Silnie rozdęty brzuch i odstające łuski („efekt szyszki”)',
        'Wytrzeszcz oczu i blade skrzela',
        'Ciężki oddech i apatia przy dnie',
      ],
      contagiousnessPl: 'Niska do umiarkowanej — objaw niewydolności narządów / infekcji bakteryjnej',
      quarantineAdvicePl:
          'Natychmiast odizoluj rybę w zbiorniku szpitalnym z mocnym napowietrzaniem.',
      treatmentOverviewPl:
          'Kąpiel w soli Epsom w zbiorniku szpitalnym, ścisła kontrola azotynów i amoniaku w akwarium głównym, konsultacja leczenia antybakteryjnego.',
    ),
    DiseaseFlag.velvet: DiseaseProfile(
      flag: DiseaseFlag.velvet,
      namePl: 'Choroba aksamitna (Oodinoza)',
      symptomsPl: [
        'Złotawy, rdzawy lub pylisty nalot na ciele widoczny pod światło',
        'Częste ocieranie się o dekoracje i sklejone płetwy',
        'Pływanie przy tafli (przyducha)',
      ],
      contagiousnessPl: 'Bardzo wysoka — wymaga szybkiej reakcji',
      quarantineAdvicePl:
          'Zaciemnij zbiornik (pasożyt wykorzystuje światło do fotosyntezy) i zastosuj pełny cykl leczenia.',
      treatmentOverviewPl:
          'Wyłączenie oświetlenia na czas kuracji, mocne napowietrzanie, preparat na oodinozę (w zbiorniku bez krewetek i ślimaków).',
    ),
    DiseaseFlag.cloudyEye: DiseaseProfile(
      flag: DiseaseFlag.cloudyEye,
      namePl: 'Zmętnienie oczu',
      symptomsPl: [
        'Mleczna, mętna mgiełka na rogówce jednego lub obu oczu',
        'Ostrożniejsze pływanie i trudności z chwytaniem pokarmu',
      ],
      contagiousnessPl: 'Niska — często skutek urazu lub wysokich azotanów (NO₃⁻)',
      quarantineAdvicePl:
          'Obserwuj w zbiorniku głównym, o ile ryba nie jest nękana przez inne gatunki.',
      treatmentOverviewPl:
          'Seria podmian wody obniżających NO₃⁻, sprawdzenie amoniaku i pH, dieta bogata w witaminy.',
    ),
    DiseaseFlag.clampedFins: DiseaseProfile(
      flag: DiseaseFlag.clampedFins,
      namePl: 'Sklejone płetwy',
      symptomsPl: [
        'Płetwy ściśle przylegające do ciała zamiast naturalnie rozłożonych',
        'Kołyszący chód i chowanie się w kącie zbiornika',
      ],
      contagiousnessPl: 'Wskaźnik silnego stresu — często wczesny objaw choroby lub skoku toksyn',
      quarantineAdvicePl:
          'Najpierw natychmiast zmierz NH₃/NH₄⁺, NO₂⁻, pH i temperaturę przed przenoszeniem ryby.',
      treatmentOverviewPl:
          'Wyeliminuj źródło stresu (skok parametrów, chłód, agresja), wykonaj podmianę 25–30% wody o identycznej temperaturze.',
    ),
  };
}

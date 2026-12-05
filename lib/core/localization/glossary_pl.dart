/// Polish labels for domain enums, using correct aquarist terminology.
library;

import '../domain/enums.dart';

extension TankTypePl on TankType {
  String get pl => switch (this) {
        TankType.freshwater => 'Towarzyskie (słodkowodne)',
        TankType.planted => 'Roślinne',
        TankType.biotope => 'Biotopowe',
        TankType.marine => 'Morskie',
        TankType.shrimp => 'Krewetkarium',
        TankType.quarantine => 'Kwarantanna / szpitalny',
      };
}

extension CyclingStatusPl on CyclingStatus {
  String get pl => switch (this) {
        CyclingStatus.cycling => 'Dojrzewanie akwarium (cykl azotowy w toku)',
        CyclingStatus.mature => 'Dojrzałe',
        CyclingStatus.unstable => 'Niestabilne',
      };

  String get short => switch (this) {
        CyclingStatus.cycling => 'Dojrzewa',
        CyclingStatus.mature => 'Dojrzałe',
        CyclingStatus.unstable => 'Niestabilne',
      };
}

extension PlantDensityPl on PlantDensity {
  String get pl => switch (this) {
        PlantDensity.none => 'Brak roślin',
        PlantDensity.low => 'Niewiele',
        PlantDensity.medium => 'Średnio',
        PlantDensity.heavy => 'Gęsto zarośnięte',
      };
}

extension WaterSourcePl on WaterSource {
  String get pl => switch (this) {
        WaterSource.tap => 'Woda kranowa (kranówka)',
        WaterSource.roRemineralized => 'Woda RO (osmotyczna), remineralizowana',
        WaterSource.mixed => 'Mieszana (kranówka + RO)',
      };
}

extension CameraSourceModePl on CameraSourceMode {
  String get pl => switch (this) {
        CameraSourceMode.simulated => 'Symulacja AI (Demo)',
        CameraSourceMode.phoneCamera => 'Kamera telefonu (Na żywo)',
        CameraSourceMode.localVideo => 'Własny plik wideo',
        CameraSourceMode.rtsp => 'Kamera IP / RTSP (Etap 2)',
      };
}

extension SpeciesCategoryPl on SpeciesCategory {
  String get pl => switch (this) {
        SpeciesCategory.fish => 'Ryba',
        SpeciesCategory.shrimp => 'Krewetka',
        SpeciesCategory.snail => 'Ślimak',
        SpeciesCategory.coral => 'Koralowiec',
      };
}

extension WaterTypePl on WaterType {
  String get pl => switch (this) {
        WaterType.freshwater => 'Słodkowodny',
        WaterType.marine => 'Morski',
        WaterType.brackish => 'Słonawowodny',
      };
}

extension TemperamentPl on Temperament {
  String get pl => switch (this) {
        Temperament.peaceful => 'Spokojny',
        Temperament.semiAggressive => 'Półagresywny',
        Temperament.aggressive => 'Agresywny',
        Temperament.territorial => 'Terytorialny',
      };
}

extension SwimmingZonePl on SwimmingZone {
  String get pl => switch (this) {
        SwimmingZone.top => 'Góra',
        SwimmingZone.middle => 'Środek',
        SwimmingZone.bottom => 'Dół',
        SwimmingZone.all => 'Cały zbiornik',
      };
}

extension CareDifficultyPl on CareDifficulty {
  String get pl => switch (this) {
        CareDifficulty.easy => 'Łatwy',
        CareDifficulty.medium => 'Średni',
        CareDifficulty.hard => 'Trudny',
      };
}

extension HealthStatePl on HealthState {
  String get pl => switch (this) {
        HealthState.healthy => 'Zdrowe',
        HealthState.watch => 'Do obserwacji',
        HealthState.sick => 'Chore',
        HealthState.quarantined => 'W kwarantannie',
      };
}

extension DiscoverySourcePl on DiscoverySource {
  String get pl => switch (this) {
        DiscoverySource.manual => 'Dodane ręcznie',
        DiscoverySource.videoAutoDetected => 'Wykryte na wideo',
      };
}

extension ReadingSourcePl on ReadingSource {
  String get pl => switch (this) {
        ReadingSource.sensor => 'Sensor',
        ReadingSource.manual => 'Pomiar ręczny',
        ReadingSource.testStrip => 'Pasek testowy',
      };
}

extension BehaviorTagPl on BehaviorTag {
  String get pl => switch (this) {
        BehaviorTag.normalSwimming => 'Normalne pływanie',
        BehaviorTag.surfaceGasping => 'Przyducha (pływanie przy tafli)',
        BehaviorTag.flashing => 'Ocieranie się o podłoże i dekoracje',
        BehaviorTag.lethargy => 'Apatia',
        BehaviorTag.hiding => 'Ukrywanie się',
        BehaviorTag.chasingAggression => 'Agresja / gonienie',
        BehaviorTag.schooling => 'Pływanie w ławicy',
        BehaviorTag.feeding => 'Żerowanie',
      };

  String get short => switch (this) {
        BehaviorTag.normalSwimming => 'Pływa',
        BehaviorTag.surfaceGasping => 'Przyducha',
        BehaviorTag.flashing => 'Ocieranie',
        BehaviorTag.lethargy => 'Apatia',
        BehaviorTag.hiding => 'Ukrywa się',
        BehaviorTag.chasingAggression => 'Agresja',
        BehaviorTag.schooling => 'Ławica',
        BehaviorTag.feeding => 'Żeruje',
      };

  bool get isAnomaly =>
      this == BehaviorTag.surfaceGasping ||
      this == BehaviorTag.flashing ||
      this == BehaviorTag.lethargy ||
      this == BehaviorTag.chasingAggression;
}

extension DiseaseFlagPl on DiseaseFlag {
  String get pl => switch (this) {
        DiseaseFlag.none => 'Brak objawów',
        DiseaseFlag.ich => 'Ospa rybia (Ich)',
        DiseaseFlag.finRot => 'Martwica płetw',
        DiseaseFlag.fungus => 'Pleśniawka',
        DiseaseFlag.dropsy => 'Puchlina wodna',
        DiseaseFlag.velvet => 'Choroba aksamitna (Oodinoza)',
        DiseaseFlag.cloudyEye => 'Zmętnienie oczu',
        DiseaseFlag.clampedFins => 'Sklejone płetwy',
      };
}

extension VideoEventTypePl on VideoEventType {
  String get pl => switch (this) {
        VideoEventType.speciesDiscovered => 'Nowy gatunek',
        VideoEventType.diseaseSuspected => 'Podejrzenie choroby',
        VideoEventType.behaviorAnomaly => 'Anomalia zachowania',
        VideoEventType.motionSpike => 'Skok ruchu',
        VideoEventType.monitoringHeartbeat => 'Raport monitoringu',
      };
}

extension SeverityPl on Severity {
  String get pl => switch (this) {
        Severity.info => 'Informacja',
        Severity.warning => 'Ostrzeżenie',
        Severity.critical => 'Krytyczny',
      };

  String get statusPl => switch (this) {
        Severity.info => 'W normie',
        Severity.warning => 'Wymaga uwagi',
        Severity.critical => 'Alarm krytyczny',
      };
}

extension DiseaseStatusPl on DiseaseStatus {
  String get pl => switch (this) {
        DiseaseStatus.active => 'Aktywna',
        DiseaseStatus.treating => 'W trakcie leczenia',
        DiseaseStatus.cured => 'Wyleczona',
      };
}

extension RecommendationStatusPl on RecommendationStatus {
  String get pl => switch (this) {
        RecommendationStatus.open => 'Otwarte',
        RecommendationStatus.inProgress => 'W realizacji',
        RecommendationStatus.resolved => 'Rozwiązane',
      };
}

extension SensorTypePl on SensorType {
  String get pl => switch (this) {
        SensorType.temperature => 'Sonda temperatury',
        SensorType.phProbe => 'Sonda pH',
        SensorType.tdsEc => 'Miernik TDS / EC',
        SensorType.waterLevel => 'Czujnik poziomu wody (ATO)',
        SensorType.leakDetector => 'Czujnik zalania',
        SensorType.ipCamera => 'Kamera IP',
        SensorType.smartFeeder => 'Karmnik automatyczny',
        SensorType.heaterController => 'Sterownik grzałki',
        SensorType.filterFlow => 'Czujnik przepływu filtra',
      };
}

extension ConnectionModePl on ConnectionMode {
  String get pl => switch (this) {
        ConnectionMode.simulated => 'Symulowany',
        ConnectionMode.mqtt => 'MQTT',
        ConnectionMode.ble => 'BLE',
        ConnectionMode.wifiHttp => 'Wi-Fi / HTTP',
        ConnectionMode.rtsp => 'RTSP',
      };
}

extension SensorStatusPl on SensorStatus {
  String get pl => switch (this) {
        SensorStatus.online => 'Online',
        SensorStatus.offline => 'Offline',
        SensorStatus.needsCalibration => 'Wymaga kalibracji',
        SensorStatus.lowBattery => 'Słaba bateria',
      };
}

extension TodoCategoryPl on TodoCategory {
  String get pl => switch (this) {
        TodoCategory.recommendedHardware => 'Rekomendowane czujniki do dokupienia / montażu',
        TodoCategory.installation => 'Montaż i instalacja',
        TodoCategory.pairing => 'Konfiguracja i parowanie',
        TodoCategory.calibration => 'Kalibracja',
        TodoCategory.maintenance => 'Konserwacja',
      };
}

extension TodoPriorityPl on TodoPriority {
  String get pl => switch (this) {
        TodoPriority.high => 'Wysoki',
        TodoPriority.medium => 'Średni',
        TodoPriority.low => 'Niski',
      };
}

extension ContextCategoryPl on ContextCategory {
  String get pl => switch (this) {
        ContextCategory.waterChange => 'Podmiana wody',
        ContextCategory.newInhabitant => 'Dodano nowe ryby / rośliny',
        ContextCategory.feedingChange => 'Zmiana karmienia',
        ContextCategory.medication => 'Podano lek / nawóz / uzdatniacz',
        ContextCategory.fertilization => 'Nawożenie',
        ContextCategory.equipmentChange => 'Czyszczenie filtra / sprzęt',
        ContextCategory.powerOutage => 'Przerwa w dostawie prądu',
        ContextCategory.manualObservation => 'Własna obserwacja',
        ContextCategory.aiFollowupAnswer => 'Odpowiedź dla AI',
      };
}

extension AlertSourcePl on AlertSource {
  String get pl => switch (this) {
        AlertSource.videoDisease => 'Choroby (wideo)',
        AlertSource.videoSpecies => 'Gatunki (wideo)',
        AlertSource.behavior => 'Zachowanie',
        AlertSource.water => 'Parametry wody',
        AlertSource.sensor => 'Sensory',
        AlertSource.video247 => 'Monitoring 24/7',
        AlertSource.maintenance => 'Konserwacja i przypomnienia',
      };
}

extension WaterParamPl on WaterParam {
  String get pl => switch (this) {
        WaterParam.temp => 'Temperatura',
        WaterParam.ph => 'pH',
        WaterParam.nh3 => 'Amoniak (NH₃/NH₄⁺)',
        WaterParam.no2 => 'Azotyny (NO₂⁻)',
        WaterParam.no3 => 'Azotany (NO₃⁻)',
        WaterParam.gh => 'Twardość ogólna (GH)',
        WaterParam.kh => 'Twardość węglanowa (KH)',
        WaterParam.tds => 'TDS',
        WaterParam.salinity => 'Zasolenie',
        WaterParam.o2 => 'Tlen rozpuszczony (O₂)',
        WaterParam.co2 => 'CO₂',
      };

  String get short => switch (this) {
        WaterParam.temp => 'Temp.',
        WaterParam.ph => 'pH',
        WaterParam.nh3 => 'NH₃',
        WaterParam.no2 => 'NO₂⁻',
        WaterParam.no3 => 'NO₃⁻',
        WaterParam.gh => 'GH',
        WaterParam.kh => 'KH',
        WaterParam.tds => 'TDS',
        WaterParam.salinity => 'Zasolenie',
        WaterParam.o2 => 'O₂',
        WaterParam.co2 => 'CO₂',
      };

  String get unit => switch (this) {
        WaterParam.temp => '°C',
        WaterParam.ph => '',
        WaterParam.nh3 || WaterParam.no2 || WaterParam.no3 || WaterParam.o2 => 'mg/l',
        WaterParam.gh => '°dGH',
        WaterParam.kh => '°dKH',
        WaterParam.tds || WaterParam.co2 => 'ppm',
        WaterParam.salinity => 'ppt',
      };

  int get decimals => switch (this) {
        WaterParam.nh3 || WaterParam.no2 => 2,
        WaterParam.tds || WaterParam.co2 || WaterParam.no3 => 0,
        _ => 1,
      };

  String format(double? v) => v == null ? '—' : v.toStringAsFixed(decimals);
  String formatWithUnit(double? v) => v == null ? '—' : '${format(v)}${unit.isEmpty ? '' : ' $unit'}';
}

extension ParamStatusPl on ParamStatus {
  String get pl => switch (this) {
        ParamStatus.ok => 'W normie',
        ParamStatus.warning => 'Wymaga uwagi',
        ParamStatus.critical => 'Alarm krytyczny',
        ParamStatus.unknown => 'Brak danych',
      };
}

extension TrendSymbol on Trend {
  String get symbol => switch (this) {
        Trend.up => '↑',
        Trend.down => '↓',
        Trend.flat => '→',
      };
}

import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/glossary_pl.dart';

/// Generates tank-type-aware sensor to-do lists and default sensor sets.
class SensorTemplates {
  const SensorTemplates._();

  static String unitFor(SensorType t) => switch (t) {
        SensorType.temperature => '°C',
        SensorType.phProbe => 'pH',
        SensorType.tdsEc => 'ppm',
        SensorType.waterLevel => '%',
        SensorType.leakDetector => '',
        SensorType.ipCamera => 'kl./s',
        SensorType.smartFeeder => 'porcje',
        SensorType.heaterController => 'W',
        SensorType.filterFlow => 'l/h',
      };

  static Duration? calibrationInterval(SensorType t) => switch (t) {
        SensorType.phProbe => const Duration(days: 60),
        SensorType.tdsEc => const Duration(days: 90),
        SensorType.temperature => const Duration(days: 180),
        _ => null,
      };

  static SensorDevice newSensor({
    required String id,
    required String aquariumId,
    required SensorType type,
    required DateTime now,
    String? name,
    double? value,
    ConnectionMode mode = ConnectionMode.simulated,
    SensorStatus status = SensorStatus.online,
    int? battery,
    DateTime? lastCalibratedAt,
  }) {
    final interval = calibrationInterval(type);
    final calibrated = lastCalibratedAt ?? (interval == null ? null : now);
    return SensorDevice(
      id: id,
      aquariumId: aquariumId,
      namePl: name ?? type.pl,
      sensorType: type,
      connectionMode: mode,
      status: status,
      currentValue: value,
      unit: unitFor(type),
      batteryPct: battery,
      lastUpdatedAt: now,
      lastCalibratedAt: calibrated,
      nextCalibrationDue: interval == null || calibrated == null ? null : calibrated.add(interval),
      mqttTopicPlaceholder: 'aquasense/$aquariumId/sensors/${type.name}',
    );
  }

  /// Default (simulated) sensors created by the tank wizard.
  static List<SensorType> defaultSensorTypes(TankType type) => [
        SensorType.temperature,
        if (type != TankType.quarantine) SensorType.phProbe,
        if (type != TankType.quarantine) SensorType.tdsEc,
        SensorType.heaterController,
        if (type == TankType.marine) SensorType.waterLevel,
        SensorType.ipCamera,
      ];

  static double? defaultValue(SensorType t, TankType tank) => switch (t) {
        SensorType.temperature => tank == TankType.marine ? 25.5 : 24.5,
        SensorType.phProbe => tank == TankType.marine ? 8.2 : 7.0,
        SensorType.tdsEc => tank == TankType.marine ? null : 220,
        SensorType.waterLevel => 100,
        SensorType.ipCamera => 15,
        SensorType.heaterController => 0,
        SensorType.filterFlow => 650,
        _ => null,
      };

  /// Tailored sensor to-do list for a new aquarium.
  static List<SensorTodoItem> todosFor({
    required String aquariumId,
    required TankType type,
    required bool co2Enabled,
    required DateTime now,
    required String Function() newId,
  }) {
    SensorTodoItem item(
      String title,
      String desc,
      TodoCategory cat,
      TodoPriority prio, {
      String? cost,
      String? tip,
      int? dueInDays,
    }) =>
        SensorTodoItem(
          id: newId(),
          aquariumId: aquariumId,
          titlePl: title,
          descriptionPl: desc,
          category: cat,
          priority: prio,
          isCompleted: false,
          dueDate: dueInDays == null ? null : now.add(Duration(days: dueInDays)),
          estimatedCostPln: cost,
          diyEsp32TipPl: tip,
        );

    return [
      // Recommended hardware.
      item(
        'Kamera Wi-Fi z RTSP do analizy 24/7',
        'Kamera IP ze strumieniem RTSP (min. 1080p, bez agresywnej kompresji) – źródło obrazu dla analizy AI 24/7.',
        TodoCategory.recommendedHardware,
        TodoPriority.high,
        cost: '150–350 zł',
        tip: 'Większość tanich kamer (np. z firmware obsługującym RTSP/ONVIF) działa z Home Assistant i workerem Etapu 2.',
      ),
      item(
        'Czujnik zalania pod szafką',
        'Czujnik wycieku wody pod zbiornikiem i filtrem kubełkowym – natychmiastowy alarm krytyczny.',
        TodoCategory.recommendedHardware,
        TodoPriority.high,
        cost: '40–90 zł',
        tip: 'DIY: ESP32 + sonda z dwoma elektrodami na pinie dotykowym, publikacja na temat MQTT …/sensors/leakDetector.',
      ),
      item(
        'Sterownik grzałki z czujnikiem temperatury',
        'Zewnętrzny termostat odcinający grzałkę przy przegrzaniu – zabezpieczenie przed zawieszeniem termostatu.',
        TodoCategory.recommendedHardware,
        TodoPriority.medium,
        cost: '60–150 zł',
        tip: 'DIY: ESP32 + DS18B20 (wodoodporny) + przekaźnik SSR. Gotowa integracja z ESPHome.',
      ),
      if (type == TankType.planted || co2Enabled)
        item(
          'Sonda pH i kontroler CO₂',
          'Ciągły pomiar pH pozwala bezpiecznie dozować CO₂ i wykryć jego przedawkowanie (przyducha).',
          TodoCategory.recommendedHardware,
          TodoPriority.high,
          cost: '180–400 zł',
          tip: 'DIY: moduł pH-4502C + ESP32 (ADC), elektrozawór CO₂ sterowany przekaźnikiem.',
        ),
      if (type == TankType.marine) ...[
        item(
          'Refraktometr / sonda zasolenia',
          'Kontrola zasolenia (33–35 ppt) po dolewkach i podmianach.',
          TodoCategory.recommendedHardware,
          TodoPriority.high,
          cost: '80–600 zł',
          tip: 'Sonda przewodności (EC) K=10 + ESP32 – przelicz EC na ppt w ESPHome.',
        ),
        item(
          'Automatyczna dolewka (ATO) z czujnikiem poziomu',
          'Utrzymuje stałe zasolenie, uzupełniając odparowaną wodę RO.',
          TodoCategory.recommendedHardware,
          TodoPriority.high,
          cost: '150–450 zł',
          tip: 'Optyczny czujnik poziomu + pompka 12 V sterowana przez ESP32.',
        ),
      ],
      if (type == TankType.shrimp)
        item(
          'Miernik TDS do kontroli remineralizacji',
          'Krewetki są wrażliwe na wahania TDS/GH – mierz każdą porcję wody RO po remineralizacji.',
          TodoCategory.recommendedHardware,
          TodoPriority.high,
          cost: '30–200 zł',
          tip: 'Moduł TDS (Gravity) + ESP32, kompensacja temperaturowa z DS18B20.',
        ),
      // Installation & pairing.
      item(
        'Zamontuj kamerę naprzeciw przedniej szyby',
        'Statyw lub uchwyt ok. 30–50 cm od szyby, prostopadle – bez odbić światła z lampy i okna.',
        TodoCategory.installation,
        TodoPriority.medium,
        dueInDays: 7,
      ),
      item(
        'Ustaw stały adres IP i strumień RTSP',
        'Zarezerwuj IP kamery w routerze (DHCP) i wpisz adres rtsp:// w Ustawieniach → Połączenie z backendem.',
        TodoCategory.pairing,
        TodoPriority.medium,
        dueInDays: 7,
      ),
      item(
        'Sparuj sensory z brokerem MQTT',
        'Skonfiguruj ESP32/Home Assistant tak, by publikowały na tematy aquasense/$aquariumId/sensors/{typ}.',
        TodoCategory.pairing,
        TodoPriority.low,
      ),
      // Calibration & maintenance.
      if (type != TankType.quarantine)
        item(
          'Skalibruj sondę pH w buforach 4.0 i 7.0',
          'Kalibracja dwupunktowa co 4–8 tygodni. Przepłucz sondę wodą destylowaną między buforami.',
          TodoCategory.calibration,
          TodoPriority.high,
          dueInDays: 3,
        ),
      item(
        'Przetrzyj obiektyw kamery i szybę od wewnątrz',
        'Osad i glony na szybie obniżają skuteczność rozpoznawania gatunków i chorób.',
        TodoCategory.maintenance,
        TodoPriority.low,
        dueInDays: 14,
      ),
      if (type == TankType.marine)
        item(
          'Wyczyść optyczny czujnik poziomu wody z glonów',
          'Zarośnięty czujnik może zablokować dolewkę lub ją przelać.',
          TodoCategory.maintenance,
          TodoPriority.medium,
          dueInDays: 14,
        ),
    ];
  }
}

import 'dart:convert';
import 'dart:math' as math;

import '../../../features/sensors/domain/sensor_templates.dart';
import '../../adapters/prototype/simulated_scene.dart';
import '../../domain/entities.dart';
import '../../domain/enums.dart';
import '../app_database.dart';
import 'species_catalog.dart';

/// Seed ids of the three demo aquariums.
class DemoIds {
  static const planted = 'aq_planted_120';
  static const amazon = 'aq_amazon_240';
  static const hospital = 'aq_hospital_30';
}

/// Seeds a realistic demo world: 3 aquariums, 30-species catalog, 7 days of
/// hourly water & behavior history, sensors, to-dos, context logs, video
/// events, alerts and advisor plans.
class DemoSeeder {
  DemoSeeder(this.db, {required this.clock, required this.refreshAdvisor});

  final AppDatabase db;
  final DateTime Function() clock;

  /// Reference time of the current seeding run.
  late DateTime now;

  /// Runs the analysis pipeline (advisor + alerts, without push) for a tank
  /// after its data is in place. Returns the open advisor plans.
  final Future<List<AdvisorRecommendation>> Function(String aquariumId) refreshAdvisor;

  int _seq = 0;
  String _id(String prefix) => '${prefix}_seed_${_seq++}';

  static Future<bool> isEmpty(AppDatabase db) async => (await db.aquariumDao.getAll()).isEmpty;

  Future<void> seedIfEmpty() async {
    if (await isEmpty(db)) await seed();
  }

  Future<void> reset() async {
    await db.wipeAll();
    await seed();
  }

  Future<void> seed() async {
    now = clock();
    _seq = 0;
    await db.speciesDao.upsertAll(kSpeciesCatalog);
    await _planted();
    await _amazon();
    await _hospital();
  }

  DateTime _ago({int days = 0, int hours = 0, int minutes = 0}) =>
      now.subtract(Duration(days: days, hours: hours, minutes: minutes));

  // ---------------------------------------------------------------------------
  // Shared generators
  // ---------------------------------------------------------------------------

  Future<void> _history({
    required String aq,
    required int seed,
    required WaterReading Function(DateTime t, double dayPhase, math.Random r, double progress) reading,
    required BehaviorSnapshot Function(DateTime t, double dayPhase, math.Random r, double baseline, bool isLast) behavior,
  }) async {
    final rnd = math.Random(seed);
    final readings = <WaterReading>[];
    final snapshots = <BehaviorSnapshot>[];
    const hours = 7 * 24;
    for (var h = hours; h >= 0; h--) {
      final t = now.subtract(Duration(hours: h, minutes: h == 0 ? 3 : 0));
      final dayPhase = (t.hour + t.minute / 60) / 24.0;
      final progress = 1 - h / hours;
      readings.add(reading(t, dayPhase, rnd, progress));
      final baseline = 45 + 25 * math.sin((dayPhase - 0.3) * 2 * math.pi).clamp(-1.0, 1.0);
      snapshots.add(behavior(t, dayPhase, rnd, baseline, h == 0));
    }
    await db.waterDao.insertAll(readings);
    await db.behaviorDao.insertAll(snapshots);
  }

  double _jitter(math.Random r, double amp) => (r.nextDouble() * 2 - 1) * amp;
  bool _lightsOn(double dayPhase) => dayPhase >= 10 / 24 && dayPhase < 20 / 24;

  BehaviorSnapshot _snap(
    String aq,
    DateTime t,
    double baseline, {
    required double activity,
    required double surface,
    required double hiding,
    required int aggression,
    required int flashing,
    required double cohesion,
    required double anomaly,
  }) =>
      BehaviorSnapshot(
        id: _id('bh'),
        aquariumId: aq,
        timestamp: t,
        activityIndex: activity.clamp(0, 100),
        baselineActivityIndex: baseline.clamp(0, 100),
        surfaceTimePct: surface,
        hidingTimePct: hiding,
        aggressionEventsCount: aggression,
        flashingEventsCount: flashing,
        schoolingCohesion: cohesion,
        anomalyScore: anomaly,
      );

  Future<void> _sensorsAndTodos(
    Aquarium a, {
    required Map<SensorType, ({SensorStatus status, double? value, int? battery, int? calibratedDaysAgo})> sensors,
    Set<String> completedTodoPrefixes = const {},
  }) async {
    for (final e in sensors.entries) {
      final cal = e.value.calibratedDaysAgo == null ? null : _ago(days: e.value.calibratedDaysAgo!);
      var s = SensorTemplates.newSensor(
        id: _id('sn'),
        aquariumId: a.id,
        type: e.key,
        now: now,
        value: e.value.value,
        status: e.value.status,
        battery: e.value.battery,
        lastCalibratedAt: cal,
        mode: e.key == SensorType.ipCamera ? ConnectionMode.rtsp : ConnectionMode.simulated,
      );
      if (e.key == SensorType.ipCamera) {
        s = s.copyWith(endpointUrl: 'rtsp://192.168.1.${40 + _seq % 50}:554/stream1');
      }
      await db.sensorDao.upsert(s);
    }
    final todos = SensorTemplates.todosFor(
      aquariumId: a.id,
      type: a.tankType,
      co2Enabled: a.co2Enabled,
      now: now,
      newId: () => _id('td'),
    );
    await db.sensorTodoDao.insertAll([
      for (final t in todos)
        completedTodoPrefixes.any((p) => t.titlePl.startsWith(p)) ? t.copyWith(isCompleted: true) : t,
    ]);
  }

  Future<void> _inhabitants(String aq, List<(String, int, HealthState)> list, {int addedDaysAgo = 200}) async {
    for (final (sp, qty, health) in list) {
      await db.inhabitantDao.upsert(TankInhabitant(
        id: _id('inh'),
        aquariumId: aq,
        speciesId: sp,
        quantity: qty,
        addedAt: _ago(days: addedDaysAgo),
        discoverySource: DiscoverySource.manual,
        healthState: health,
      ));
    }
  }

  Future<void> _context(String aq, ContextCategory c, String title, String details, DateTime t, [Map<String, dynamic>? meta]) =>
      db.contextDao.insert(UserContextLog(
        id: _id('ctx'),
        aquariumId: aq,
        timestamp: t,
        category: c,
        titlePl: title,
        detailsPl: details,
        metadataJson: meta == null ? null : jsonEncode(meta),
      ));

  Future<void> _alert(String aq, Severity tier, AlertSource src, String title, String msg, DateTime t,
          {String? route, bool read = false, String? key}) =>
      db.alertDao.upsert(AlertNotification(
        id: _id('al'),
        aquariumId: aq,
        createdAt: t,
        tier: tier,
        sourceModule: src,
        titlePl: title,
        messagePl: msg,
        deepLinkRoute: route,
        isRead: read,
        isAcknowledged: false,
        dedupKey: key,
      ));

  Future<VideoEventLog> _event(
    String aq,
    VideoEventType type,
    Severity sev,
    String title,
    String summary,
    DateTime t, {
    double confidence = 0.9,
    bool reviewed = false,
    DiseaseFlag? disease,
    DiseaseStatus? status,
    String? speciesId,
    List<VideoFrameDetection> detections = const [],
  }) async {
    final e = VideoEventLog(
      id: _id('ev'),
      aquariumId: aq,
      timestamp: t,
      eventType: type,
      severity: sev,
      titlePl: title,
      summaryPl: summary,
      confidence: confidence,
      snapshotRef: 'sim://${aq}_${t.millisecondsSinceEpoch}',
      detectionsJson: detections.isEmpty ? null : VideoFrameDetection.encodeList(detections),
      isReviewed: reviewed,
      diseaseFlag: disease,
      diseaseStatus: status,
      speciesId: speciesId,
    );
    await db.videoEventDao.upsert(e);
    return e;
  }

  List<VideoFrameDetection> _sceneDetections(String aq, List<SceneStock> stock, {ScenarioFlags flags = ScenarioFlags.none}) {
    final scene = SimulatedScene.build(aquariumId: aq, stock: stock, flags: flags);
    return [for (final p in scene.posesAt(37)) p.toDetection()];
  }

  // ---------------------------------------------------------------------------
  // 1. Akwarium Roślinne 120L — healthy (~92–94)
  // ---------------------------------------------------------------------------

  Future<void> _planted() async {
    const aq = DemoIds.planted;
    final a = Aquarium(
      id: aq,
      name: 'Akwarium Roślinne 120L',
      tankType: TankType.planted,
      volumeLiters: 120,
      lengthCm: 80,
      widthCm: 35,
      heightCm: 45,
      setupDate: _ago(days: 420),
      cyclingStatus: CyclingStatus.mature,
      filterDescription: 'Filtr kubełkowy 800 l/h (gąbka, ceramika, bio-kule)',
      heaterWattage: 100,
      co2Enabled: true,
      lightingHoursPerDay: 8,
      substrateType: 'Podłoże aktywne + żwirek kwarcowy',
      plantDensity: PlantDensity.heavy,
      waterSource: WaterSource.mixed,
      feedingSchedule: '1 raz dziennie + 1 dzień postu w tygodniu',
      cameraSourceMode: CameraSourceMode.simulated,
      is24x7MonitoringEnabled: true,
      createdAt: _ago(days: 760),
    );
    await db.aquariumDao.upsert(a);
    await _inhabitants(aq, [
      ('sp_neon', 12, HealthState.healthy),
      ('sp_panda_cory', 6, HealthState.healthy),
      ('sp_betta', 1, HealthState.healthy),
      ('sp_red_cherry', 15, HealthState.healthy),
      ('sp_helmet_snail', 3, HealthState.healthy),
    ]);

    await _history(
      aq: aq,
      seed: 120,
      reading: (t, d, r, p) {
        final lights = _lightsOn(d);
        // NO3 climbs between weekly water changes (last one 3 days ago).
        final daysSinceChange = (now.difference(t).inHours / 24.0);
        final no3 = daysSinceChange > 3 ? 9 + (7 - daysSinceChange) * 0.9 : 8 + (3 - daysSinceChange) * 1.3;
        return WaterReading(
          id: _id('wr'),
          aquariumId: aq,
          recordedAt: t,
          source: ReadingSource.sensor,
          tempC: 24.2 + 0.25 * math.sin(d * 2 * math.pi - 1.5) + _jitter(r, 0.08),
          ph: (lights ? 6.82 : 7.08) + _jitter(r, 0.03),
          nh3MgL: (0.004 + r.nextDouble() * 0.006),
          no2MgL: 0.01 + r.nextDouble() * 0.01,
          no3MgL: no3 + _jitter(r, 0.4),
          ghDgh: 8 + _jitter(r, 0.2),
          khDkh: 4 + _jitter(r, 0.15),
          tdsPpm: 212 + _jitter(r, 5),
          dissolvedO2MgL: (lights ? 8.4 : 7.1) + _jitter(r, 0.2),
          co2Ppm: (lights ? 23 : 11) + _jitter(r, 1.5),
        );
      },
      behavior: (t, d, r, base, last) => _snap(
        aq,
        t,
        base,
        activity: base + _jitter(r, 5),
        surface: 2 + r.nextDouble() * 2,
        hiding: 10 + r.nextDouble() * 4,
        aggression: r.nextInt(2),
        flashing: 0,
        cohesion: 80 + r.nextDouble() * 8,
        anomaly: last ? 15 : 8 + r.nextDouble() * 8,
      ),
    );

    await _sensorsAndTodos(
      a,
      sensors: {
        SensorType.temperature: (status: SensorStatus.online, value: 24.2, battery: null, calibratedDaysAgo: 40),
        SensorType.phProbe: (status: SensorStatus.needsCalibration, value: 6.9, battery: null, calibratedDaysAgo: 75),
        SensorType.tdsEc: (status: SensorStatus.lowBattery, value: 212, battery: 12, calibratedDaysAgo: 30),
        SensorType.heaterController: (status: SensorStatus.online, value: 35, battery: null, calibratedDaysAgo: null),
        SensorType.filterFlow: (status: SensorStatus.online, value: 640, battery: null, calibratedDaysAgo: null),
        SensorType.ipCamera: (status: SensorStatus.online, value: 15, battery: null, calibratedDaysAgo: null),
      },
      completedTodoPrefixes: {
        'Kamera Wi-Fi',
        'Zamontuj kamerę',
        'Ustaw stały adres',
        'Sterownik grzałki',
        'Sonda pH i kontroler',
        'Przetrzyj obiektyw',
      },
    );
    await db.sensorTodoDao.upsert(SensorTodoItem(
      id: _id('td'),
      aquariumId: aq,
      titlePl: 'Wymień baterię w mierniku TDS',
      descriptionPl: 'Bateria 12% – wymień na CR2032, aby nie stracić ciągłości pomiarów.',
      category: TodoCategory.maintenance,
      priority: TodoPriority.medium,
      isCompleted: false,
      dueDate: now.add(const Duration(days: 2)),
    ));

    await _context(aq, ContextCategory.waterChange, 'Podmiana wody 25% (30 l)', 'Woda RO + kranówka 1:1, uzdatniacz.', _ago(days: 3),
        {'pct': 25, 'liters': 30});
    await _context(aq, ContextCategory.fertilization, 'Nawożenie NPK + mikro', 'Dawka tygodniowa wg zaleceń.', _ago(days: 1, hours: 4));
    await _context(aq, ContextCategory.manualObservation, 'Krewetki z jajami', 'Dwie samice Red Cherry noszą jaja.', _ago(days: 2, hours: 6));

    final stock = [
      SceneStock(kSpeciesById['sp_neon']!, 12),
      SceneStock(kSpeciesById['sp_panda_cory']!, 6),
      SceneStock(kSpeciesById['sp_betta']!, 1),
      SceneStock(kSpeciesById['sp_red_cherry']!, 15),
    ];
    await _event(aq, VideoEventType.monitoringHeartbeat, Severity.info, 'Raport dobowy 24/7',
        'Przeanalizowano 43 200 klatek. Obsada spokojna, aktywność w normie (−3% względem średniej). Nie wykryto chorób.',
        _ago(hours: 9), reviewed: true, confidence: 0.97);
    await _event(aq, VideoEventType.motionSpike, Severity.info, 'Skok aktywności – karmienie',
        'Wzrost aktywności o 45% przez 4 min (pora karmienia). Zachowanie typowe.', _ago(hours: 5), reviewed: true,
        detections: _sceneDetections(aq, stock));
    await _event(aq, VideoEventType.speciesDiscovered, Severity.info, 'Potwierdzono obsadę na wideo',
        'Rozpoznano 4 gatunki zgodne z obsadą: Neon Innesa (12), Kirysek Panda (6), Bojownik Wspaniały (1), Krewetka Red Cherry.',
        _ago(days: 1, hours: 2), reviewed: true, confidence: 0.94, detections: _sceneDetections(aq, stock));

    await _alert(aq, Severity.info, AlertSource.video247, 'Raport dobowy 24/7 gotowy',
        'Obsada spokojna, brak anomalii. Zobacz oś czasu zdarzeń.', _ago(hours: 9), route: '/wideo', read: true);

    await refreshAdvisor(aq);
  }

  // ---------------------------------------------------------------------------
  // 2. Biotop Amazonka 240L — warning (~71)
  // ---------------------------------------------------------------------------

  Future<void> _amazon() async {
    const aq = DemoIds.amazon;
    final a = Aquarium(
      id: aq,
      name: 'Biotop Amazonka 240L',
      tankType: TankType.biotope,
      volumeLiters: 240,
      lengthCm: 120,
      widthCm: 40,
      heightCm: 50,
      setupDate: _ago(days: 700),
      cyclingStatus: CyclingStatus.mature,
      filterDescription: 'Filtr kubełkowy 1200 l/h + gąbka wstępna',
      heaterWattage: 200,
      co2Enabled: false,
      lightingHoursPerDay: 10,
      substrateType: 'Piasek rzeczny + liście ketapangu',
      plantDensity: PlantDensity.medium,
      waterSource: WaterSource.tap,
      feedingSchedule: '2–3 razy dziennie, obficie',
      cameraSourceMode: CameraSourceMode.simulated,
      is24x7MonitoringEnabled: true,
      createdAt: _ago(days: 700, hours: -1),
    );
    await db.aquariumDao.upsert(a);
    await _inhabitants(aq, [
      ('sp_angelfish', 4, HealthState.watch),
      ('sp_glowlight', 10, HealthState.healthy),
      ('sp_bristlenose', 2, HealthState.healthy),
    ], addedDaysAgo: 400);

    await _history(
      aq: aq,
      seed: 240,
      reading: (t, d, r, p) => WaterReading(
        id: _id('wr'),
        aquariumId: aq,
        recordedAt: t,
        source: ReadingSource.sensor,
        tempC: 26.0 + 0.2 * math.sin(d * 2 * math.pi) + _jitter(r, 0.08),
        ph: 6.8 + _jitter(r, 0.04),
        nh3MgL: 0.008 + r.nextDouble() * 0.008,
        no2MgL: 0.03 + r.nextDouble() * 0.02,
        no3MgL: 30 + 12 * p + _jitter(r, 0.5),
        ghDgh: 6 + _jitter(r, 0.2),
        khDkh: 3 + _jitter(r, 0.15),
        tdsPpm: 172 + 8 * p + _jitter(r, 3),
        dissolvedO2MgL: 7.0 + _jitter(r, 0.2),
        co2Ppm: 8 + _jitter(r, 1),
      ),
      behavior: (t, d, r, base, last) {
        final recent = now.difference(t).inHours < 30;
        return _snap(
          aq,
          t,
          base,
          activity: base * (recent ? 0.92 : 1) + _jitter(r, 4),
          surface: 3 + r.nextDouble() * 2,
          hiding: 14 + r.nextDouble() * 5,
          aggression: 1 + r.nextInt(2),
          flashing: last ? 5 : (recent ? 3 + r.nextInt(3) : r.nextInt(2)),
          cohesion: 70 + r.nextDouble() * 8,
          anomaly: last ? 55 : (recent ? 35 + r.nextDouble() * 10 : 10 + r.nextDouble() * 8),
        );
      },
    );

    await _sensorsAndTodos(
      a,
      sensors: {
        SensorType.temperature: (status: SensorStatus.online, value: 26.0, battery: null, calibratedDaysAgo: 30),
        SensorType.phProbe: (status: SensorStatus.needsCalibration, value: 6.8, battery: null, calibratedDaysAgo: 68),
        SensorType.tdsEc: (status: SensorStatus.online, value: 180, battery: 76, calibratedDaysAgo: 20),
        SensorType.waterLevel: (status: SensorStatus.online, value: 98, battery: null, calibratedDaysAgo: null),
        SensorType.smartFeeder: (status: SensorStatus.online, value: 3, battery: 64, calibratedDaysAgo: null),
        SensorType.ipCamera: (status: SensorStatus.online, value: 15, battery: null, calibratedDaysAgo: null),
      },
      completedTodoPrefixes: {'Kamera Wi-Fi', 'Zamontuj kamerę', 'Ustaw stały adres'},
    );

    await _context(aq, ContextCategory.feedingChange, 'Zwiększono karmienie do 3× dziennie',
        'Opiekun na czas urlopu karmi obficie granulatem i mrożonką.', _ago(days: 5));
    await _context(aq, ContextCategory.waterChange, 'Podmiana wody 20% (48 l)', 'Kranówka odstana, uzdatniacz.', _ago(days: 12),
        {'pct': 20, 'liters': 48});
    await _context(aq, ContextCategory.manualObservation, 'Skalar ociera się o korzeń',
        'Jeden ze skalarów kilka razy otarł się o korzeń i liście.', _ago(hours: 20));

    final stock = [
      SceneStock(kSpeciesById['sp_angelfish']!, 4),
      SceneStock(kSpeciesById['sp_glowlight']!, 10),
      SceneStock(kSpeciesById['sp_bristlenose']!, 2),
    ];
    final det = _sceneDetections(aq, stock)
        .map((d) => d.speciesId == 'sp_angelfish' && d.trackId == 1
            ? VideoFrameDetection(
                trackId: d.trackId,
                normalizedRect: d.normalizedRect,
                speciesId: d.speciesId,
                speciesNamePl: d.speciesNamePl,
                speciesConfidence: d.speciesConfidence,
                behaviorTag: BehaviorTag.flashing,
                behaviorConfidence: 0.81,
              )
            : d)
        .toList();
    await _event(aq, VideoEventType.behaviorAnomaly, Severity.warning, 'Ocieranie się o dekoracje – Skalar',
        'Wykryto 5 epizodów ocierania się o korzeń w ciągu godziny (norma: 0–1). Możliwe wczesne stadium pasożytów skórnych lub podrażnienie przez wysokie azotany.',
        _ago(hours: 3), confidence: 0.81, speciesId: 'sp_angelfish', detections: det);
    await _event(aq, VideoEventType.monitoringHeartbeat, Severity.info, 'Raport dobowy 24/7',
        'Przeanalizowano 43 200 klatek. Aktywność −8% względem średniej. Wzrost ocierania się (Skalar).', _ago(hours: 10),
        reviewed: true, confidence: 0.95);

    await _alert(aq, Severity.warning, AlertSource.water, 'Azotany (NO₃⁻): 42 mg/l',
        'Powyżej bezpiecznego zakresu dla obsady (0–25 mg/l). Sprawdź zalecenia doradcy.', _ago(hours: 2),
        route: '/obsada', key: 'water:$aq:no3:warning');
    await _alert(aq, Severity.warning, AlertSource.behavior, 'Ocieranie się o dekoracje (Skalar)',
        '5 epizodów w ciągu godziny. Obserwuj ryby pod kątem białych kropek.', _ago(hours: 3), route: '/wideo');

    await refreshAdvisor(aq);
  }

  // ---------------------------------------------------------------------------
  // 3. Zbiornik Szpitalny 30L — Ich treatment in progress (~60)
  // ---------------------------------------------------------------------------

  Future<void> _hospital() async {
    const aq = DemoIds.hospital;
    final a = Aquarium(
      id: aq,
      name: 'Zbiornik Szpitalny 30L',
      tankType: TankType.quarantine,
      volumeLiters: 30,
      lengthCm: 40,
      widthCm: 25,
      heightCm: 30,
      setupDate: _ago(days: 60),
      cyclingStatus: CyclingStatus.mature,
      filterDescription: 'Filtr gąbkowy z napowietrzaniem (dojrzała gąbka z akwarium głównego)',
      heaterWattage: 50,
      co2Enabled: false,
      lightingHoursPerDay: 6,
      substrateType: 'Brak (gołe dno)',
      plantDensity: PlantDensity.none,
      waterSource: WaterSource.tap,
      feedingSchedule: '1 raz dziennie, małe porcje',
      cameraSourceMode: CameraSourceMode.simulated,
      is24x7MonitoringEnabled: true,
      createdAt: _ago(days: 60, hours: -2),
    );
    await db.aquariumDao.upsert(a);
    await _inhabitants(aq, [('sp_guppy', 2, HealthState.sick)], addedDaysAgo: 4);

    await _history(
      aq: aq,
      seed: 30,
      reading: (t, d, r, p) {
        final hoursAgo = now.difference(t).inHours;
        // Temperature raised by 1°C per day over the last 3 days (Ich protocol).
        final temp = hoursAgo > 72 ? 25.0 : 28.0 - hoursAgo / 24.0;
        return WaterReading(
          id: _id('wr'),
          aquariumId: aq,
          recordedAt: t,
          source: ReadingSource.sensor,
          tempC: temp + _jitter(r, 0.06),
          ph: 7.4 + _jitter(r, 0.03),
          nh3MgL: hoursAgo < 96 ? 0.035 + r.nextDouble() * 0.01 : 0.01,
          no2MgL: hoursAgo < 96 ? 0.13 + r.nextDouble() * 0.03 : 0.04,
          no3MgL: 15 + _jitter(r, 0.6),
          ghDgh: 12 + _jitter(r, 0.2),
          khDkh: 6 + _jitter(r, 0.15),
          tdsPpm: 320 + _jitter(r, 4),
          dissolvedO2MgL: 6.8 + _jitter(r, 0.15),
          co2Ppm: 5 + _jitter(r, 0.8),
        );
      },
      behavior: (t, d, r, base, last) {
        final sick = now.difference(t).inHours < 96;
        return _snap(
          aq,
          t,
          base,
          activity: base * (sick ? 0.6 : 1) + _jitter(r, 3),
          surface: 4 + r.nextDouble() * 2,
          hiding: sick ? 30 + r.nextDouble() * 8 : 10,
          aggression: 0,
          flashing: sick ? 3 + r.nextInt(3) : 0,
          cohesion: 65,
          anomaly: last ? 65 : (sick ? 55 + r.nextDouble() * 10 : 10),
        );
      },
    );

    await _sensorsAndTodos(
      a,
      sensors: {
        SensorType.temperature: (status: SensorStatus.lowBattery, value: 28.0, battery: 18, calibratedDaysAgo: 50),
        SensorType.heaterController: (status: SensorStatus.online, value: 22, battery: null, calibratedDaysAgo: null),
        SensorType.ipCamera: (status: SensorStatus.online, value: 10, battery: null, calibratedDaysAgo: null),
      },
      completedTodoPrefixes: {'Zamontuj kamerę'},
    );

    await _context(aq, ContextCategory.newInhabitant, 'Przeniesiono 2 gupiki z białymi kropkami',
        'Ryby z akwarium towarzyskiego – pierwsze objawy ospy.', _ago(days: 4));
    await _context(aq, ContextCategory.equipmentChange, 'Podniesiono temperaturę grzałki',
        'Stopniowo z 25°C do 28°C (1°C na dobę).', _ago(days: 3));
    await _context(aq, ContextCategory.medication, 'Podano preparat przeciw ospie rybiej',
        'Zieleń malachitowa + formalina, pełna dawka (brak bezkręgowców).', _ago(days: 2, hours: 1));
    await _context(aq, ContextCategory.aiFollowupAnswer, 'Czy nowe ryby przeszły kwarantannę przed wpuszczeniem?', 'Nie',
        _ago(days: 2), {'questionId': 'q_quarantine', 'answer': 'Nie'});

    final stock = [SceneStock(kSpeciesById['sp_guppy']!, 2, healthState: HealthState.sick, disease: DiseaseFlag.ich)];
    await _event(aq, VideoEventType.diseaseSuspected, Severity.critical, 'Ospa rybia (Ich) • 87%',
        'Wykryto białe kropki na płetwach i ciele u 2 gupików. Objawy zgodne z Ichthyophthirius multifiliis.', _ago(days: 2, hours: 2),
        confidence: 0.87, reviewed: true, disease: DiseaseFlag.ich, status: DiseaseStatus.treating, speciesId: 'sp_guppy',
        detections: _sceneDetections(aq, stock));
    await _event(aq, VideoEventType.behaviorAnomaly, Severity.warning, 'Ocieranie się o dno – Gupik',
        '4 epizody ocierania w ciągu godziny i obniżona aktywność (−40%).', _ago(hours: 5),
        confidence: 0.78, speciesId: 'sp_guppy', detections: _sceneDetections(aq, stock));
    await _event(aq, VideoEventType.monitoringHeartbeat, Severity.info, 'Kontrola leczenia – mniej kropek',
        'Liczba widocznych białych kropek spadła o ok. 40% względem pierwszej detekcji.', _ago(hours: 7),
        reviewed: true, confidence: 0.64);

    await _alert(aq, Severity.critical, AlertSource.videoDisease, 'Ospa rybia wykryta na wideo (87%)',
        'Białe kropki u 2 gupików. Wygenerowano plan leczenia.', _ago(days: 2, hours: 2), route: '/obsada', read: true,
        key: 'disease:$aq:ich');
    await _alert(aq, Severity.info, AlertSource.maintenance, 'Przypomnienie: podmiana 25% (7,5 l)',
        'Podczas leczenia ospy codziennie odmulaj dno i podmieniaj 25% wody.', _ago(hours: 1), route: '/obsada');

    // The Ich plan is already in progress: first steps done.
    final recs = await refreshAdvisor(aq);
    final ich = recs.where((r) => r.ruleKey == 'disease_ich').firstOrNull;
    if (ich != null) {
      final steps = [for (var i = 0; i < ich.steps.length; i++) ich.steps[i].copyWith(isDone: i < 3)];
      await db.advisorDao.upsert(ich.copyWith(steps: steps, status: RecommendationStatus.inProgress, createdAt: _ago(days: 2)));
    }
  }
}

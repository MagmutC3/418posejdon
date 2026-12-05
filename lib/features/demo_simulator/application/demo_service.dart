import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/adapters/prototype/simulated_scene.dart';
import '../../../core/database/seed/demo_seed.dart';
import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../sensors/domain/sensor_templates.dart';
import '../../video_monitoring/application/monitoring.dart';

/// Result of a scenario: where to navigate to see the outcome.
class DemoResult {
  const DemoResult(this.route);
  final String route;
}

/// Injects realistic emergencies into the active aquarium and runs the full
/// pipeline (data → alerts → push → advisor plan), exactly like live data.
class DemoSimulatorService {
  DemoSimulatorService(this.ref);
  final Ref ref;

  DateTime get _now => ref.read(clockProvider)();
  String _id() => ref.read(idGeneratorProvider)();

  String _routeToRec(List<AdvisorRecommendation> recs, String ruleKey, String fallback) {
    final r = recs.where((r) => r.ruleKey == ruleKey).firstOrNull;
    return r == null ? fallback : '/obsada/doradca/${r.id}';
  }

  /// 1. NH₃ spike to 1.2 mg/l.
  Future<DemoResult> ammoniaSpike(String aq) async {
    final db = ref.read(databaseProvider);
    final last = await db.waterDao.getLatest(aq);
    final now = _now;
    final r = (last ?? WaterReading(id: '', aquariumId: aq, recordedAt: now, source: ReadingSource.sensor)).withValues(
      id: _id(),
      recordedAt: now,
      source: ReadingSource.sensor,
      values: {WaterParam.nh3: 1.2, WaterParam.no2: 0.35},
    );
    await db.waterDao.insert(r);
    final recs = await ref.read(analysisServiceProvider).evaluate(aq);
    return DemoResult(_routeToRec(recs, 'nitrogen_cycle', '/pulpit'));
  }

  /// 2. Ich detected on video with 89% confidence.
  Future<DemoResult> ichOnVideo(String aq) async {
    final db = ref.read(databaseProvider);
    final scen = ref.read(scenarioProvider.notifier);
    scen.set(aq, scen.of(aq).copyWith(ich: true));
    final scene = ref.read(simulatedSceneProvider(aq));
    final t = ref.read(sceneClockProvider).elapsedMilliseconds / 1000;
    final dets = [for (final p in scene.posesAt(t)) p.toDetection()];
    var target = dets.where((d) => d.diseaseFlag == DiseaseFlag.ich).firstOrNull;
    if (target == null) {
      // Empty tank or no fish: synthesize a detection for the first fish species.
      final stock = ref.read(stockProvider(aq)).where((e) => e.species.category == SpeciesCategory.fish).firstOrNull;
      if (stock == null) return const DemoResult('/wideo');
      target = VideoFrameDetection(
        trackId: 1,
        normalizedRect: const NormalizedRect(0.4, 0.4, 0.12, 0.06),
        speciesId: stock.species.id,
        speciesNamePl: stock.species.polishName,
        speciesConfidence: 0.93,
        behaviorTag: BehaviorTag.flashing,
        behaviorConfidence: 0.8,
        diseaseFlag: DiseaseFlag.ich,
        diseaseConfidence: 0.89,
      );
    }
    // Close any previous Ich case so this one is recorded fresh.
    for (final e in await db.videoEventDao.getSince(aq, _now.subtract(const Duration(days: 7)))) {
      if (e.diseaseFlag == DiseaseFlag.ich && e.diseaseStatus != DiseaseStatus.cured) {
        await db.videoEventDao.upsert(e.copyWith(diseaseStatus: DiseaseStatus.cured));
      }
    }
    await _behavior(aq, flashing: 9, surface: 4, anomaly: 48, activityFactor: 0.85);
    final ev = await ref.read(monitoringProvider.notifier).recordDisease(aq, target, dets, _now);
    final recs = await ref.read(databaseProvider).advisorDao.getFor(aq);
    final plan = recs.where((r) => r.ruleKey == 'disease_ich' && r.status != RecommendationStatus.resolved).firstOrNull;
    return DemoResult(plan == null ? '/wideo/zdarzenie/${ev.id}' : '/obsada/doradca/${plan.id}');
  }

  /// 3. New species (Razbora Klinowa ×6) appears on camera.
  Future<DemoResult> newFishOnCamera(String aq) async {
    final db = ref.read(databaseProvider);
    final species = ref.read(speciesMapProvider)[SimulatedScene.newSpeciesId];
    if (species == null) return const DemoResult('/wideo');
    final scen = ref.read(scenarioProvider.notifier);
    scen.set(aq, scen.of(aq).copyWith(newSpecies: true));
    final discoveries = ref.read(discoveryProvider.notifier);
    discoveries.dismiss(aq, species.id); // reset "ignored" state for the demo
    discoveries.add(aq, SpeciesDiscovery(speciesId: species.id, namePl: species.polishName, count: 6, confidence: 0.93));
    final now = _now;
    await db.videoEventDao.upsert(VideoEventLog(
      id: _id(),
      aquariumId: aq,
      timestamp: now,
      eventType: VideoEventType.speciesDiscovered,
      severity: Severity.info,
      titlePl: 'Wykryto nowy gatunek: ${species.polishName}',
      summaryPl: 'Na wideo widoczna ławica 6 osobników. Gatunku nie ma w obsadzie – możesz go dodać jednym dotknięciem.',
      confidence: 0.93,
      snapshotRef: 'sim://$aq/${now.millisecondsSinceEpoch}',
      isReviewed: false,
      speciesId: species.id,
    ));
    await ref.read(alertServiceProvider).raise(
          aquariumId: aq,
          tier: Severity.info,
          source: AlertSource.videoSpecies,
          titlePl: 'Nowy gatunek na wideo: ${species.polishName}',
          messagePl: 'Rozpoznano ${species.polishName} (6 szt., pewność 93%). Dodać do obsady?',
          route: '/wideo',
          dedupKey: 'species:$aq:${species.id}',
          dedupWindow: const Duration(hours: 24),
        );
    return const DemoResult('/wideo');
  }

  /// 4. Surface gasping (hypoxia).
  Future<DemoResult> surfaceGasping(String aq) async {
    final db = ref.read(databaseProvider);
    final scen = ref.read(scenarioProvider.notifier);
    scen.set(aq, scen.of(aq).copyWith(gasping: true));
    await _behavior(aq, surface: 42, flashing: 0, anomaly: 78, activityFactor: 0.6);
    final now = _now;
    final last = await db.waterDao.getLatest(aq);
    if (last != null) {
      await db.waterDao.insert(last.withValues(
        id: _id(),
        recordedAt: now,
        source: ReadingSource.sensor,
        values: {WaterParam.o2: 3.8},
      ));
    }
    final scene = ref.read(simulatedSceneProvider(aq));
    final dets = [for (final p in scene.posesAt(ref.read(sceneClockProvider).elapsedMilliseconds / 1000)) p.toDetection()];
    final gaspingCount = dets.where((d) => d.behaviorTag == BehaviorTag.surfaceGasping).length;
    final ev = VideoEventLog(
      id: _id(),
      aquariumId: aq,
      timestamp: now,
      eventType: VideoEventType.behaviorAnomaly,
      severity: Severity.critical,
      titlePl: 'Przyducha – ${gaspingCount > 0 ? gaspingCount : 'kilka'} ryb przy tafli',
      summaryPl: 'Ryby spędzają 42% czasu przy powierzchni (norma < 8%). Tlen rozpuszczony 3.8 mg/l.',
      confidence: 0.92,
      detectionsJson: VideoFrameDetection.encodeList(dets),
      isReviewed: false,
    );
    await db.videoEventDao.upsert(ev);
    await ref.read(alertServiceProvider).raise(
          aquariumId: aq,
          tier: Severity.critical,
          source: AlertSource.behavior,
          titlePl: 'Przyducha: ryby przy tafli',
          messagePl: 'Ryby łapią powietrze przy powierzchni. Natychmiast zwiększ napowietrzanie i sprawdź wodę.',
          route: '/wideo/zdarzenie/${ev.id}',
          dedupKey: 'behavior:$aq:gasping:${now.millisecondsSinceEpoch}',
        );
    final recs = await ref.read(analysisServiceProvider).evaluate(aq);
    return DemoResult(_routeToRec(recs, 'hypoxia', '/wideo/zdarzenie/${ev.id}'));
  }

  /// 5. Temperature sensor disconnects.
  Future<DemoResult> temperatureSensorOffline(String aq) async {
    final db = ref.read(databaseProvider);
    final now = _now;
    var sensor = (await db.sensorDao.getFor(aq)).where((s) => s.sensorType == SensorType.temperature).firstOrNull;
    final tank = await db.aquariumDao.getById(aq);
    sensor ??= SensorTemplates.newSensor(
      id: _id(),
      aquariumId: aq,
      type: SensorType.temperature,
      now: now,
      value: SensorTemplates.defaultValue(SensorType.temperature, tank?.tankType ?? TankType.freshwater),
    );
    await db.sensorDao.upsert(sensor.copyWith(
      status: SensorStatus.offline,
      lastUpdatedAt: now.subtract(const Duration(minutes: 20)),
    ));
    for (final a in await db.alertDao.getAll()) {
      if (a.dedupKey == 'sensor_offline:${sensor.id}') {
        // Allow the scenario to be replayed.
        await db.alertDao.upsert(AlertNotification(
          id: a.id,
          aquariumId: a.aquariumId,
          createdAt: a.createdAt,
          tier: a.tier,
          sourceModule: a.sourceModule,
          titlePl: a.titlePl,
          messagePl: a.messagePl,
          deepLinkRoute: a.deepLinkRoute,
          isRead: true,
          isAcknowledged: true,
          dedupKey: '${a.dedupKey}:old:${a.createdAt.millisecondsSinceEpoch}',
        ));
      }
    }
    final recs = await ref.read(analysisServiceProvider).evaluate(aq);
    return DemoResult(_routeToRec(recs, 'sensor_offline', '/woda?seg=1'));
  }

  /// 6. Restore the seeded demo world.
  Future<void> reset() async {
    ref.read(monitoringProvider.notifier).pause();
    ref.read(scenarioProvider.notifier).clearAll();
    ref.read(discoveryProvider.notifier).clearAll();
    await ref.read(demoSeederProvider).reset();
    ref.read(selectedAquariumIdProvider.notifier).select(DemoIds.planted);
  }

  void clearVideoScenarios(String aq) => ref.read(scenarioProvider.notifier).set(aq, ScenarioFlags.none);

  Future<void> _behavior(String aq, {required double surface, required int flashing, required double anomaly, required double activityFactor}) async {
    final db = ref.read(databaseProvider);
    final prev = await db.behaviorDao.getLatest(aq);
    final baseline = prev?.baselineActivityIndex ?? 55;
    await db.behaviorDao.insert(BehaviorSnapshot(
      id: _id(),
      aquariumId: aq,
      timestamp: _now,
      activityIndex: baseline * activityFactor,
      baselineActivityIndex: baseline,
      surfaceTimePct: surface,
      hidingTimePct: prev?.hidingTimePct ?? 12,
      aggressionEventsCount: 0,
      flashingEventsCount: flashing,
      schoolingCohesion: surface > 20 ? 35 : 60,
      anomalyScore: anomaly,
    ));
  }

  /// Human-readable list of active video scenarios for a tank.
  List<String> activeScenarioLabels(String aq) {
    final f = ref.read(scenarioProvider)[aq] ?? ScenarioFlags.none;
    return [
      if (f.ich) DiseaseFlag.ich.pl,
      if (f.newSpecies) 'Nowy gatunek (Auto-ID)',
      if (f.gasping) BehaviorTag.surfaceGasping.pl,
    ];
  }
}

final demoServiceProvider = Provider<DemoSimulatorService>(DemoSimulatorService.new);

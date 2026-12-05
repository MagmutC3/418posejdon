import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../features/dashboard/domain/health_score_engine.dart';
import '../../features/stocking/domain/stocking_engine.dart';
import '../../features/water_parameters/domain/threshold_calculator.dart';
import '../adapters/prototype/local_video_sources.dart';
import '../adapters/prototype/simulated_scene.dart';
import '../adapters/prototype/simulated_sensor_repository.dart';
import '../adapters/prototype/simulated_vision_engine.dart';
import '../adapters/remote_stubs/remote_adapters.dart';
import '../adapters/remote_stubs/remote_contracts.dart';
import '../database/app_database.dart';
import '../database/seed/demo_seed.dart';
import '../domain/entities.dart';
import '../domain/enums.dart';
import '../ports/notification_service.dart';
import '../ports/sensor_telemetry_repository.dart';
import '../ports/vision_inference_engine.dart';
import '../services/alert_service.dart';
import '../services/analysis_services.dart';
import '../services/app_settings.dart';

export '../services/app_settings.dart' show settingsProvider, sharedPrefsProvider, AppSettings;

// ---------------------------------------------------------------------------
// Infrastructure (overridden in main() and tests)
// ---------------------------------------------------------------------------

final databaseProvider = Provider<AppDatabase>((ref) => throw UnimplementedError('Override in main()'));
final notificationServiceProvider = Provider<NotificationService>((ref) => throw UnimplementedError('Override in main()'));
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);
final idGeneratorProvider = Provider<String Function()>((ref) {
  const uuid = Uuid();
  return () => uuid.v4();
});

/// Monotonic clock shared by the simulated canvas and the vision engine.
final sceneClockProvider = Provider<Stopwatch>((ref) => Stopwatch()..start());

final mediaPickerProvider = Provider<MediaPickerService>((ref) => MediaPickerService());

final backendConfigProvider = Provider<BackendConfig>((ref) {
  final s = ref.watch(settingsProvider);
  return BackendConfig(baseUrl: s.backendUrl, apiKey: s.apiKey);
});

final dataModeProvider = Provider<DataMode>((ref) => ref.watch(settingsProvider.select((s) => s.dataMode)));

// ---------------------------------------------------------------------------
// Ports → adapters (Phase 1 prototype vs Phase 2 backend)
// ---------------------------------------------------------------------------

final simulatedVisionEngineProvider = Provider<SimulatedVisionEngine>((ref) => SimulatedVisionEngine());

final visionEngineProvider = Provider<VisionInferenceEngine>((ref) {
  if (ref.watch(dataModeProvider) == DataMode.backend && ref.watch(backendConfigProvider).isConfigured) {
    return RemoteVisionApiEngine(ref.watch(backendConfigProvider));
  }
  return ref.watch(simulatedVisionEngineProvider);
});

final alertServiceProvider = Provider<AlertService>((ref) => AlertService(
      db: ref.watch(databaseProvider),
      notifications: ref.watch(notificationServiceProvider),
      settings: () => ref.read(settingsProvider),
      now: ref.watch(clockProvider),
      newId: ref.watch(idGeneratorProvider),
    ));

final advisorServiceProvider = Provider<AdvisorService>((ref) => AdvisorService(
      db: ref.watch(databaseProvider),
      now: ref.watch(clockProvider),
      newId: ref.watch(idGeneratorProvider),
    ));

final analysisServiceProvider = Provider<AnalysisService>((ref) => AnalysisService(
      db: ref.watch(databaseProvider),
      alerts: ref.watch(alertServiceProvider),
      advisor: ref.watch(advisorServiceProvider),
      now: ref.watch(clockProvider),
    ));

final demoSeederProvider = Provider<DemoSeeder>((ref) => DemoSeeder(
      ref.watch(databaseProvider),
      clock: ref.watch(clockProvider),
      refreshAdvisor: (id) => ref.read(analysisServiceProvider).evaluate(id, push: false),
    ));

final telemetryRepositoryProvider = Provider<SensorTelemetryRepository>((ref) {
  if (ref.watch(dataModeProvider) == DataMode.backend && ref.watch(backendConfigProvider).isConfigured) {
    return MqttSensorRepositoryStub(ref.watch(backendConfigProvider));
  }
  final repo = SimulatedSensorRepository(
    db: ref.watch(databaseProvider),
    now: ref.watch(clockProvider),
    newId: ref.watch(idGeneratorProvider),
    onNewReadings: (ids) async {
      for (final id in ids.toSet()) {
        await ref.read(analysisServiceProvider).evaluate(id);
      }
    },
  );
  ref.onDispose(repo.stop);
  return repo;
});

// ---------------------------------------------------------------------------
// Aquarium selection
// ---------------------------------------------------------------------------

class SelectedAquariumNotifier extends Notifier<String?> {
  @override
  String? build() => ref.read(settingsProvider).lastAquariumId;

  void select(String id) {
    state = id;
    ref.read(settingsProvider.notifier).modify((s) => s.copyWith(lastAquariumId: id));
  }
}

final selectedAquariumIdProvider = NotifierProvider<SelectedAquariumNotifier, String?>(SelectedAquariumNotifier.new);

final aquariumsProvider = StreamProvider<List<Aquarium>>((ref) => ref.watch(databaseProvider).aquariumDao.watchAll());

final selectedAquariumProvider = Provider<Aquarium?>((ref) {
  final list = ref.watch(aquariumsProvider).value ?? const <Aquarium>[];
  if (list.isEmpty) return null;
  final id = ref.watch(selectedAquariumIdProvider);
  return list.where((a) => a.id == id).firstOrNull ?? list.first;
});

final aquariumByIdProvider = Provider.family<Aquarium?, String>((ref, id) {
  final list = ref.watch(aquariumsProvider).value ?? const <Aquarium>[];
  return list.where((a) => a.id == id).firstOrNull;
});

// ---------------------------------------------------------------------------
// Data streams (scoped per aquarium)
// ---------------------------------------------------------------------------

final speciesCatalogProvider = StreamProvider<List<FishSpecies>>((ref) => ref.watch(databaseProvider).speciesDao.watchAll());

final speciesMapProvider = Provider<Map<String, FishSpecies>>((ref) {
  final list = ref.watch(speciesCatalogProvider).value ?? const <FishSpecies>[];
  return {for (final s in list) s.id: s};
});

final inhabitantsProvider = StreamProvider.family<List<TankInhabitant>, String>(
  (ref, id) => ref.watch(databaseProvider).inhabitantDao.watchFor(id),
);

final stockProvider = Provider.family<List<StockEntry>, String>((ref, id) {
  final inh = ref.watch(inhabitantsProvider(id)).value ?? const <TankInhabitant>[];
  final map = ref.watch(speciesMapProvider);
  return [
    for (final i in inh)
      if (map[i.speciesId] != null) StockEntry(map[i.speciesId]!, i.quantity),
  ];
});

/// Readings for `(aquariumId, days)`.
final readingsProvider = StreamProvider.autoDispose.family<List<WaterReading>, (String, int)>((ref, key) {
  final since = ref.read(clockProvider)().subtract(Duration(days: key.$2));
  return ref.watch(databaseProvider).waterDao.watchSince(key.$1, since);
});

final latestReadingProvider = StreamProvider.family<WaterReading?, String>(
  (ref, id) => ref.watch(databaseProvider).waterDao.watchLatest(id),
);

final sensorsProvider = StreamProvider.family<List<SensorDevice>, String>(
  (ref, id) => ref.watch(databaseProvider).sensorDao.watchFor(id),
);

final sensorTodosProvider = StreamProvider.family<List<SensorTodoItem>, String>(
  (ref, id) => ref.watch(databaseProvider).sensorTodoDao.watchFor(id),
);

final videoEventsProvider = StreamProvider.family<List<VideoEventLog>, String>(
  (ref, id) => ref.watch(databaseProvider).videoEventDao.watchFor(id),
);

final videoEventByIdProvider = StreamProvider.autoDispose.family<VideoEventLog?, String>(
  (ref, id) => ref.watch(databaseProvider).videoEventDao.watchById(id),
);

final behaviorHistoryProvider = StreamProvider.family<List<BehaviorSnapshot>, String>((ref, id) {
  final since = ref.read(clockProvider)().subtract(const Duration(days: 7));
  return ref.watch(databaseProvider).behaviorDao.watchSince(id, since);
});

final latestBehaviorProvider = Provider.family<BehaviorSnapshot?, String>((ref, id) {
  final list = ref.watch(behaviorHistoryProvider(id)).value;
  return (list == null || list.isEmpty) ? null : list.last;
});

final recommendationsProvider = StreamProvider.family<List<AdvisorRecommendation>, String>(
  (ref, id) => ref.watch(databaseProvider).advisorDao.watchFor(id),
);

final recommendationByIdProvider = StreamProvider.autoDispose.family<AdvisorRecommendation?, String>(
  (ref, id) => ref.watch(databaseProvider).advisorDao.watchById(id),
);

final contextLogsProvider = StreamProvider.family<List<UserContextLog>, String>(
  (ref, id) => ref.watch(databaseProvider).contextDao.watchFor(id),
);

final alertsProvider = StreamProvider<List<AlertNotification>>((ref) => ref.watch(databaseProvider).alertDao.watchAll());

final unreadAlertsCountProvider = Provider<int>((ref) {
  final now = ref.watch(clockProvider)();
  return (ref.watch(alertsProvider).value ?? const <AlertNotification>[])
      .where((a) => !a.isRead && !a.isSnoozed(now))
      .length;
});

final activeAlertsForTankProvider = Provider.family<List<AlertNotification>, String>((ref, id) {
  final now = ref.watch(clockProvider)();
  return (ref.watch(alertsProvider).value ?? const <AlertNotification>[])
      .where((a) => a.aquariumId == id && a.isActive(now) && a.tier != Severity.info)
      .toList();
});

// ---------------------------------------------------------------------------
// Derived domain state
// ---------------------------------------------------------------------------

final thresholdsProvider = Provider.family<ThresholdSet?, String>((ref, id) {
  final a = ref.watch(aquariumByIdProvider(id));
  if (a == null) return null;
  final stock = ref.watch(stockProvider(id));
  return ThresholdCalculator.compute(
    tankType: a.tankType,
    co2Enabled: a.co2Enabled,
    species: stock.map((e) => e.species).toList(),
  );
});

final stockingReportProvider = Provider.family<StockingReport?, String>((ref, id) {
  final a = ref.watch(aquariumByIdProvider(id));
  if (a == null) return null;
  return StockingEngine.analyze(a, ref.watch(stockProvider(id)));
});

final healthScoreProvider = Provider.family<HealthBreakdown?, String>((ref, id) {
  final a = ref.watch(aquariumByIdProvider(id));
  final thresholds = ref.watch(thresholdsProvider(id));
  final latest = ref.watch(latestReadingProvider(id));
  final events = ref.watch(videoEventsProvider(id));
  final sensors = ref.watch(sensorsProvider(id));
  final inhabitants = ref.watch(inhabitantsProvider(id));
  if (a == null || thresholds == null || !latest.hasValue || !events.hasValue || !sensors.hasValue || !inhabitants.hasValue) {
    return null;
  }
  return HealthScoreEngine.compute(
    aquarium: a,
    latest: latest.value,
    thresholds: thresholds,
    behavior: ref.watch(latestBehaviorProvider(id)),
    recentEvents: events.value!,
    inhabitants: inhabitants.value!,
    sensors: sensors.value!,
    now: ref.watch(clockProvider)(),
  );
});

// ---------------------------------------------------------------------------
// Simulation state
// ---------------------------------------------------------------------------

class ScenarioNotifier extends Notifier<Map<String, ScenarioFlags>> {
  @override
  Map<String, ScenarioFlags> build() => const {};

  ScenarioFlags of(String id) => state[id] ?? ScenarioFlags.none;

  void set(String id, ScenarioFlags flags) => state = {...state, id: flags};
  void clearAll() => state = const {};
}

final scenarioProvider = NotifierProvider<ScenarioNotifier, Map<String, ScenarioFlags>>(ScenarioNotifier.new);

/// Simulated scene for a tank; also registered with the simulated vision engine.
final simulatedSceneProvider = Provider.family<SimulatedScene, String>((ref, id) {
  final stock = ref.watch(stockProvider(id));
  final inhabitants = ref.watch(inhabitantsProvider(id)).value ?? const <TankInhabitant>[];
  final events = ref.watch(videoEventsProvider(id)).value ?? const <VideoEventLog>[];
  final flags = ref.watch(scenarioProvider.select((m) => m[id] ?? ScenarioFlags.none));
  final species = ref.watch(speciesMapProvider);

  // Active (not cured) disease per species, from the event log.
  final activeDisease = <String, DiseaseFlag>{};
  for (final e in events) {
    if (e.eventType == VideoEventType.diseaseSuspected &&
        e.diseaseStatus != DiseaseStatus.cured &&
        e.speciesId != null &&
        e.diseaseFlag != null) {
      activeDisease.putIfAbsent(e.speciesId!, () => e.diseaseFlag!);
    }
  }
  final health = {for (final i in inhabitants) i.speciesId: i.healthState};
  final scene = SimulatedScene.build(
    aquariumId: id,
    stock: [
      for (final e in stock)
        SceneStock(
          e.species,
          e.quantity,
          healthState: health[e.species.id] ?? HealthState.healthy,
          disease: health[e.species.id] == HealthState.sick ? activeDisease[e.species.id] : null,
        ),
    ],
    flags: flags,
    newSpecies: species[SimulatedScene.newSpeciesId],
  );
  ref.read(simulatedVisionEngineProvider).updateScene(scene);
  return scene;
});

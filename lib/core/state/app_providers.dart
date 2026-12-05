import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../adapters/prototype/local_camera_video_adapter.dart';
import '../adapters/prototype/local_monitoring_stream_service.dart';
import '../adapters/prototype/local_notification_service.dart';
import '../adapters/prototype/simulated_sensor_repository.dart';
import '../adapters/prototype/simulated_vision_engine.dart';
import '../adapters/remote_stubs/backend_auth_and_push_client.dart';
import '../adapters/remote_stubs/firebase_push_service.dart';
import '../adapters/remote_stubs/llm_assistant_client.dart';
import '../adapters/remote_stubs/mqtt_sensor_repository_stub.dart';
import '../adapters/remote_stubs/remote_vision_api_engine.dart';
import '../adapters/remote_stubs/websocket_monitoring_service.dart';
import '../database/app_database.dart';
import '../database/seed_data.dart';
import '../domain/advisor_engine.dart';
import '../domain/health_score_engine.dart';
import '../domain/models.dart';
import '../domain/stocking_calculator.dart';
import '../domain/water_analyzer.dart';
import '../ports/monitoring_stream_service.dart';
import '../ports/notification_service.dart';
import '../ports/sensor_telemetry_repository.dart';
import '../ports/video_source_adapter.dart';
import '../ports/vision_inference_engine.dart';

const _uuid = Uuid();

// ---------------------------------------------------------------------------
// Core Infrastructure & Port/Adapter DI Providers
// ---------------------------------------------------------------------------

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) {
  return SharedPreferences.getInstance();
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return LocalNotificationService();
});

final simulatedVisionEngineProvider = Provider<SimulatedVisionEngine>((ref) {
  return SimulatedVisionEngine();
});

final videoSourceAdapterProvider = Provider<LocalCameraAndVideoAdapter>((ref) {
  final adapter = LocalCameraAndVideoAdapter();
  ref.onDispose(() {
    adapter.dispose();
  });
  return adapter;
});

final monitoringStreamServiceProvider =
    Provider<LocalMonitoringStreamService>((ref) {
  final svc = LocalMonitoringStreamService();
  ref.onDispose(() {
    svc.dispose();
  });
  return svc;
});

// ---------------------------------------------------------------------------
// Settings Providers (Theme, Backend Phase 2 Config, Notification Preferences)
// ---------------------------------------------------------------------------

class ThemeModeNotifier extends Notifier<ThemeMode> {
  static const _key = 'aquasense_theme_mode';

  @override
  ThemeMode build() {
    _load();
    return ThemeMode.dark;
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_key);
      if (saved == 'light') {
        state = ThemeMode.light;
      } else if (saved == 'dark') {
        state = ThemeMode.dark;
      }
    } catch (_) {}
  }

  Future<void> toggle() async {
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, state == ThemeMode.light ? 'light' : 'dark');
    } catch (_) {}
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

const String _envBackendUrl = String.fromEnvironment('BACKEND_URL');

String defaultLocalBackendUrl() {
  if (_envBackendUrl.isNotEmpty) return _envBackendUrl;
  if (defaultTargetPlatform == TargetPlatform.android) {
    return 'http://10.0.2.2:8000';
  }
  return 'http://127.0.0.1:8000';
}

class BackendConfigNotifier extends Notifier<AppBackendConfig> {
  @override
  AppBackendConfig build() {
    _load();
    return AppBackendConfig(
      useProductionBackend: true,
      backendBaseUrl: defaultLocalBackendUrl(),
    );
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedUrl = prefs.getString('cfg_base_url');
      final effectiveUrl = (savedUrl == null ||
              savedUrl.isEmpty ||
              savedUrl == 'https://api.aquasense.local')
          ? defaultLocalBackendUrl()
          : savedUrl;
      state = AppBackendConfig(
        useProductionBackend: prefs.getBool('cfg_prod') ?? true,
        backendBaseUrl: effectiveUrl,
        apiKey: prefs.getString('cfg_api_key') ?? '',
        mqttBrokerHost:
            prefs.getString('cfg_mqtt') ?? 'mqtt://192.168.1.50:1883',
        jweAccessToken: prefs.getString('cfg_jwe_access') ?? '',
        jweRefreshToken: prefs.getString('cfg_jwe_refresh') ?? '',
        userEmail: prefs.getString('cfg_user_email') ?? '',
        userDisplayName: prefs.getString('cfg_user_name') ?? '',
        fcmDeviceToken: prefs.getString('cfg_fcm_token') ?? '',
      );
    } catch (_) {}
  }

  Future<void> save(AppBackendConfig next) async {
    state = next;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('cfg_prod', next.useProductionBackend);
      await prefs.setString('cfg_base_url', next.backendBaseUrl);
      await prefs.setString('cfg_api_key', next.apiKey);
      await prefs.setString('cfg_mqtt', next.mqttBrokerHost);
      await prefs.setString('cfg_jwe_access', next.jweAccessToken);
      await prefs.setString('cfg_jwe_refresh', next.jweRefreshToken);
      await prefs.setString('cfg_user_email', next.userEmail);
      await prefs.setString('cfg_user_name', next.userDisplayName);
      await prefs.setString('cfg_fcm_token', next.fcmDeviceToken);
    } catch (_) {}
  }
}

final backendConfigProvider =
    NotifierProvider<BackendConfigNotifier, AppBackendConfig>(
  BackendConfigNotifier.new,
);

final backendAuthPushClientProvider = Provider<BackendAuthAndPushClient>((ref) {
  final cfg = ref.watch(backendConfigProvider);
  return BackendAuthAndPushClient(config: cfg);
});

final llmAssistantClientProvider = Provider<LlmAssistantClient>((ref) {
  final cfg = ref.watch(backendConfigProvider);
  return LlmAssistantClient(config: cfg);
});

final webSocketMonitoringServiceProvider =
    Provider<WebSocketMonitoringService>((ref) {
  final cfg = ref.watch(backendConfigProvider);
  final svc = WebSocketMonitoringService(config: cfg);
  ref.onDispose(() {
    svc.dispose();
  });
  return svc;
});

final firebasePushServiceProvider = Provider<FirebasePushService>((ref) {
  final svc = FirebasePushService();
  ref.onDispose(() {
    svc.dispose();
  });
  return svc;
});

class NotificationPrefsNotifier extends Notifier<NotificationPreferences> {
  @override
  NotificationPreferences build() {
    _load();
    return const NotificationPreferences();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      state = NotificationPreferences(
        criticalEnabled: prefs.getBool('np_crit') ?? true,
        warningEnabled: prefs.getBool('np_warn') ?? true,
        infoEnabled: prefs.getBool('np_info') ?? true,
        quietHoursEnabled: prefs.getBool('np_quiet') ?? false,
        quietStartHour: prefs.getInt('np_qstart') ?? 22,
        quietEndHour: prefs.getInt('np_qend') ?? 7,
        allowCriticalInQuietHours: prefs.getBool('np_bypass') ?? true,
      );
    } catch (_) {}
  }

  Future<void> update(NotificationPreferences next) async {
    state = next;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('np_crit', next.criticalEnabled);
      await prefs.setBool('np_warn', next.warningEnabled);
      await prefs.setBool('np_info', next.infoEnabled);
      await prefs.setBool('np_quiet', next.quietHoursEnabled);
      await prefs.setInt('np_qstart', next.quietStartHour);
      await prefs.setInt('np_qend', next.quietEndHour);
      await prefs.setBool('np_bypass', next.allowCriticalInQuietHours);
    } catch (_) {}
  }
}

final notificationPrefsProvider =
    NotifierProvider<NotificationPrefsNotifier, NotificationPreferences>(
  NotificationPrefsNotifier.new,
);

/// Swappable VisionInferenceEngine (Phase 1 Simulated vs Phase 2 Remote REST API).
final visionInferenceEngineProvider = Provider<VisionInferenceEngine>((ref) {
  final cfg = ref.watch(backendConfigProvider);
  final sim = ref.watch(simulatedVisionEngineProvider);
  if (cfg.useProductionBackend) {
    return RemoteVisionApiEngine(config: cfg, fallbackEngine: sim);
  }
  return sim;
});

/// Swappable SensorTelemetryRepository (Phase 1 Simulated vs Phase 2 MQTT).
final sensorTelemetryRepositoryProvider =
    Provider<SensorTelemetryRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final cfg = ref.watch(backendConfigProvider);
  final sim = SimulatedSensorRepository(db);
  if (cfg.useProductionBackend) {
    return MqttSensorRepositoryStub(config: cfg, fallback: sim);
  }
  return sim;
});

// ---------------------------------------------------------------------------
// Reactive Data Store & Multi-Aquarium Scoping
// ---------------------------------------------------------------------------

class DataRevisionNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state++;
}

final dataRevisionProvider = NotifierProvider<DataRevisionNotifier, int>(
  DataRevisionNotifier.new,
);

final appBootstrapProvider = FutureProvider<bool>((ref) async {
  final db = ref.watch(databaseProvider);
  await db.seedInitialDataIfEmpty();
  return true;
});

final speciesCatalogProvider = FutureProvider<List<FishSpecies>>((ref) async {
  await ref.watch(appBootstrapProvider.future);
  return ref.watch(databaseProvider).getAllSpecies();
});

final speciesMapProvider = Provider<Map<String, FishSpecies>>((ref) {
  final list = ref.watch(speciesCatalogProvider).asData?.value ?? const [];
  return {for (final s in list) s.id: s};
});

final aquariumsProvider = FutureProvider<List<Aquarium>>((ref) async {
  await ref.watch(appBootstrapProvider.future);
  ref.watch(dataRevisionProvider);
  return ref.watch(databaseProvider).getAllAquariums();
});

class SelectedAquariumIdNotifier extends Notifier<String> {
  @override
  String build() => SeedData.tankPlantedId;

  void select(String aquariumId) {
    state = aquariumId;
  }
}

final selectedAquariumIdProvider =
    NotifierProvider<SelectedAquariumIdNotifier, String>(
  SelectedAquariumIdNotifier.new,
);

final activeAquariumProvider = Provider<Aquarium?>((ref) {
  final tanks = ref.watch(aquariumsProvider).asData?.value;
  if (tanks == null || tanks.isEmpty) return null;
  final selectedId = ref.watch(selectedAquariumIdProvider);
  for (final t in tanks) {
    if (t.id == selectedId) return t;
  }
  return tanks.first;
});

class AcknowledgedOutageNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => const <String>{};

  void acknowledge(String deviceId) {
    state = {...state, deviceId};
  }

  void clear(String deviceId) {
    final next = Set<String>.from(state)..remove(deviceId);
    state = next;
  }

  void clearAll() {
    state = const <String>{};
  }
}

final acknowledgedOutageDevicesProvider =
    NotifierProvider<AcknowledgedOutageNotifier, Set<String>>(
  AcknowledgedOutageNotifier.new,
);

/// Scoped snapshot bundle for any aquariumId (used both by active tank screens & All-Tanks Overview).
class TankBundle {
  const TankBundle({
    required this.aquarium,
    required this.inhabitants,
    required this.waterReadings,
    required this.sensors,
    required this.sensorTodos,
    required this.careReminders,
    required this.behaviors,
    required this.videoEvents,
    required this.contextLogs,
    required this.recommendations,
    required this.thresholds,
    required this.waterContextReport,
    required this.healthScore,
    required this.stockingReport,
  });

  final Aquarium aquarium;
  final List<TankInhabitant> inhabitants;
  final List<WaterReading> waterReadings;
  final List<SensorDevice> sensors;
  final List<SensorTodoItem> sensorTodos;
  final List<CareReminder> careReminders;
  final List<BehaviorSnapshot> behaviors;
  final List<VideoEventLog> videoEvents;
  final List<UserContextLog> contextLogs;
  final List<AdvisorRecommendation> recommendations;
  final DynamicWaterThresholds thresholds;
  final WaterReadingContextReport waterContextReport;
  final TankHealthScore healthScore;
  final StockingReport stockingReport;

  WaterReading? get latestWater =>
      waterReadings.isEmpty ? null : waterReadings.last;

  WaterReading? get previousWater => waterReadings.length < 2
      ? null
      : waterReadings[waterReadings.length - 2];

  BehaviorSnapshot? get latestBehavior =>
      behaviors.isEmpty ? null : behaviors.last;

  int get openRecommendationsCount => recommendations
      .where((r) => r.status != RecommendationStatus.resolved)
      .length;

  int get missedRemindersCount =>
      careReminders.where((r) => r.isMissed).length;
}

final tankBundleProvider =
    FutureProvider.family<TankBundle?, String>((ref, aquariumId) async {
  ref.watch(dataRevisionProvider);
  final acknowledgedOutages = ref.watch(acknowledgedOutageDevicesProvider);
  final db = ref.watch(databaseProvider);
  await ref.watch(appBootstrapProvider.future);
  final tanks = await db.getAllAquariums();
  Aquarium? tank;
  for (final t in tanks) {
    if (t.id == aquariumId) {
      tank = t;
      break;
    }
  }
  if (tank == null) return null;

  final speciesList = await db.getAllSpecies();
  final speciesById = {for (final s in speciesList) s.id: s};

  final results = await Future.wait([
    db.getInhabitants(aquariumId),
    db.getWaterReadings(aquariumId),
    db.getSensors(aquariumId),
    db.getSensorTodos(aquariumId),
    db.getCareReminders(aquariumId),
    db.getBehaviorSnapshots(aquariumId),
    db.getVideoEvents(aquariumId),
    db.getContextLogs(aquariumId),
    db.getRecommendations(aquariumId),
  ]);

  final inhabitants = results[0] as List<TankInhabitant>;
  final waterReadings = results[1] as List<WaterReading>;
  final sensors = results[2] as List<SensorDevice>;
  final sensorTodos = results[3] as List<SensorTodoItem>;
  final careReminders = results[4] as List<CareReminder>;
  final behaviors = results[5] as List<BehaviorSnapshot>;
  final videoEvents = results[6] as List<VideoEventLog>;
  final contextLogs = results[7] as List<UserContextLog>;
  final recommendations = results[8] as List<AdvisorRecommendation>;

  final thresholds = WaterSafetyAnalyzer.calculateDynamicThresholds(
    aquarium: tank,
    inhabitants: inhabitants,
    speciesById: speciesById,
  );

  final waterContextReport = WaterSafetyAnalyzer.analyzeFreshnessAndContext(
    aquarium: tank,
    readings: waterReadings,
    inhabitants: inhabitants,
    contextLogs: contextLogs,
  );

  final latestWater = waterReadings.isEmpty ? null : waterReadings.last;
  final prevWater = waterReadings.length < 2
      ? null
      : waterReadings[waterReadings.length - 2];
  final latestBehavior = behaviors.isEmpty ? null : behaviors.last;

  final healthScore = TankHealthScoreEngine.compute(
    aquarium: tank,
    latestWater: latestWater,
    previousWater: prevWater,
    thresholds: thresholds,
    latestBehavior: latestBehavior,
    recentVideoEvents: videoEvents,
    sensors: sensors,
    acknowledgedDeviceIds: acknowledgedOutages,
  );

  final stockingReport = StockingCalculator.evaluate(
    aquarium: tank,
    inhabitants: inhabitants,
    speciesById: speciesById,
    latestWater: latestWater,
  );

  return TankBundle(
    aquarium: tank,
    inhabitants: inhabitants,
    waterReadings: waterReadings,
    sensors: sensors,
    sensorTodos: sensorTodos,
    careReminders: careReminders,
    behaviors: behaviors,
    videoEvents: videoEvents,
    contextLogs: contextLogs,
    recommendations: recommendations,
    thresholds: thresholds,
    waterContextReport: waterContextReport,
    healthScore: healthScore,
    stockingReport: stockingReport,
  );
});

final activeTankBundleProvider = FutureProvider<TankBundle?>((ref) async {
  final tanks = await ref.watch(aquariumsProvider.future);
  if (tanks.isEmpty) return null;
  final selectedId = ref.watch(selectedAquariumIdProvider);
  final effectiveId = tanks.any((t) => t.id == selectedId)
      ? selectedId
      : tanks.first.id;
  return ref.watch(tankBundleProvider(effectiveId).future);
});

final allNotificationsProvider =
    FutureProvider<List<AlertNotification>>((ref) async {
  await ref.watch(appBootstrapProvider.future);
  ref.watch(dataRevisionProvider);
  return ref.watch(databaseProvider).getAllNotifications();
});

final unreadNotificationsCountProvider = Provider<int>((ref) {
  final list = ref.watch(allNotificationsProvider).asData?.value ?? const [];
  return list.where((n) => !n.isRead && !n.isSnoozed).length;
});

// ---------------------------------------------------------------------------
// 24/7 Video Monitoring Runtime State
// ---------------------------------------------------------------------------

class AutoDiscoveryPrompt {
  const AutoDiscoveryPrompt({
    required this.aquariumId,
    required this.speciesId,
    required this.speciesNamePl,
    required this.detectedCount,
    required this.confidence,
  });

  final String aquariumId;
  final String speciesId;
  final String speciesNamePl;
  final int detectedCount;
  final double confidence;
}

class LiveMonitoringState {
  const LiveMonitoringState({
    required this.status,
    this.autoDiscoveryPrompt,
    this.showSpeciesHud = true,
    this.showDiseaseHud = true,
    this.showBehaviorHud = true,
    this.selectedSource = CameraSourceMode.simulated,
    this.localVideoPath,
    this.wsConnectionState = WsConnectionState.disconnected,
  });

  final MonitoringStatus status;
  final AutoDiscoveryPrompt? autoDiscoveryPrompt;
  final bool showSpeciesHud;
  final bool showDiseaseHud;
  final bool showBehaviorHud;
  final CameraSourceMode selectedSource;
  final String? localVideoPath;
  final WsConnectionState wsConnectionState;

  LiveMonitoringState copyWith({
    MonitoringStatus? status,
    AutoDiscoveryPrompt? autoDiscoveryPrompt,
    bool clearAutoDiscovery = false,
    bool? showSpeciesHud,
    bool? showDiseaseHud,
    bool? showBehaviorHud,
    CameraSourceMode? selectedSource,
    String? localVideoPath,
    WsConnectionState? wsConnectionState,
  }) {
    return LiveMonitoringState(
      status: status ?? this.status,
      autoDiscoveryPrompt: clearAutoDiscovery
          ? null
          : (autoDiscoveryPrompt ?? this.autoDiscoveryPrompt),
      showSpeciesHud: showSpeciesHud ?? this.showSpeciesHud,
      showDiseaseHud: showDiseaseHud ?? this.showDiseaseHud,
      showBehaviorHud: showBehaviorHud ?? this.showBehaviorHud,
      selectedSource: selectedSource ?? this.selectedSource,
      localVideoPath: localVideoPath ?? this.localVideoPath,
      wsConnectionState: wsConnectionState ?? this.wsConnectionState,
    );
  }
}

class LiveMonitoringNotifier extends Notifier<LiveMonitoringState> {
  Timer? _loopTimer;
  StreamSubscription<VideoEventLog>? _wsEventSub;
  StreamSubscription<WsConnectionState>? _wsStatusSub;
  int _frameCounter = 0;

  @override
  LiveMonitoringState build() {
    final cfg = ref.watch(backendConfigProvider);
    ref.onDispose(() {
      _loopTimer?.cancel();
      _wsEventSub?.cancel();
      _wsStatusSub?.cancel();
    });
    return LiveMonitoringState(
      status: MonitoringStatus(
        isRunning: true,
        isRemoteBackendWorker: cfg.useProductionBackend,
        samplingIntervalSeconds: 2,
        framesAnalyzed: 128,
        startedAt: DateTime.now().subtract(const Duration(minutes: 42)),
        lastCheckAt: DateTime.now(),
      ),
    );
  }

  void ensureRunning() {
    if (_loopTimer != null) return;
    if (state.status.isRunning) {
      _startTimer();
      _syncWebSocketStream();
    }
  }

  void _syncWebSocketStream() {
    final cfg = ref.read(backendConfigProvider);
    _wsEventSub?.cancel();
    _wsStatusSub?.cancel();
    if (!cfg.useProductionBackend || !state.status.isRunning) {
      return;
    }

    final wsSvc = ref.read(webSocketMonitoringServiceProvider);
    final tankId = ref.read(selectedAquariumIdProvider);

    _wsStatusSub = wsSvc.statusStream.listen((wsState) {
      state = state.copyWith(wsConnectionState: wsState);
    });
    _wsEventSub = wsSvc.eventStream.listen((event) async {
      final db = ref.read(databaseProvider);
      await db.upsertVideoEvent(event);
      if (event.severity != AlertSeverity.info) {
        final alert = AlertNotification(
          id: 'al_ws_${event.id}',
          aquariumId: event.aquariumId,
          createdAt: event.timestamp,
          tier: event.severity == AlertSeverity.critical
              ? AlertTier.critical
              : AlertTier.warning,
          sourceModule: AlertSourceModule.video24x7,
          titlePl: event.titlePl,
          messagePl: event.summaryPl,
          deepLinkRoute: event.eventType == VideoEventType.diseaseSuspected
              ? '/advisor'
              : '/video',
        );
        await db.upsertNotification(alert);
        await ref.read(notificationServiceProvider).dispatchAlert(
              alert: alert,
              preferences: ref.read(notificationPrefsProvider),
            );
      }
      state = state.copyWith(
        status: state.status.copyWith(
          framesAnalyzed: state.status.framesAnalyzed + 1,
          lastCheckAt: event.timestamp,
          latestDetections: event.detections.isNotEmpty
              ? event.detections
              : state.status.latestDetections,
        ),
      );
      ref.read(dataRevisionProvider.notifier).bump();
    });

    wsSvc.startMonitoring(
      aquariumId: tankId,
      intervalSeconds: state.status.samplingIntervalSeconds,
    );
  }

  void _startTimer() {
    _loopTimer?.cancel();
    _runSingleFrameTick();
    _loopTimer = Timer.periodic(
      Duration(seconds: state.status.samplingIntervalSeconds),
      (_) => _runSingleFrameTick(),
    );
  }

  Future<void> _runSingleFrameTick() async {
    final tanks = await ref.read(aquariumsProvider.future);
    if (tanks.isEmpty) return;
    final selectedId = ref.read(selectedAquariumIdProvider);
    final activeTank = tanks.firstWhere(
      (t) => t.id == selectedId,
      orElse: () => tanks.first,
    );
    final bundle = await ref.read(tankBundleProvider(activeTank.id).future);
    final speciesList = await ref.read(speciesCatalogProvider.future);
    final speciesMap = {for (final s in speciesList) s.id: s};
    if (bundle == null || speciesMap.isEmpty) return;

    _frameCounter++;
    final engine = ref.read(visionInferenceEngineProvider);
    final result = await engine.analyzeFrame(
      frame: VideoFramePacket(
        aquariumId: activeTank.id,
        capturedAt: DateTime.now(),
        sourceMode: state.selectedSource,
        frameIndex: _frameCounter,
      ),
      knownInhabitants: bundle.inhabitants,
      speciesById: speciesMap,
    );

    AutoDiscoveryPrompt? prompt = state.autoDiscoveryPrompt;
    if (result.autoDiscoveredSpeciesId != null &&
        result.autoDiscoveredSpeciesNamePl != null &&
        !bundle.inhabitants
            .any((i) => i.speciesId == result.autoDiscoveredSpeciesId)) {
      prompt = AutoDiscoveryPrompt(
        aquariumId: activeTank.id,
        speciesId: result.autoDiscoveredSpeciesId!,
        speciesNamePl: result.autoDiscoveredSpeciesNamePl!,
        detectedCount: result.autoDiscoveredCount,
        confidence: 0.93,
      );
    }

    state = state.copyWith(
      status: state.status.copyWith(
        framesAnalyzed: state.status.framesAnalyzed + 1,
        lastCheckAt: result.analyzedAt,
        latestDetections: result.detections,
      ),
      autoDiscoveryPrompt: prompt,
    );
  }

  Future<void> runOnDemandFrameScan() async {
    await _runSingleFrameTick();
    if (ref.read(backendConfigProvider).useProductionBackend &&
        state.status.isRunning) {
      _syncWebSocketStream();
    }
  }

  void toggleMonitoring() {
    final nextRunning = !state.status.isRunning;
    final cfg = ref.read(backendConfigProvider);
    final tankId = ref.read(selectedAquariumIdProvider);

    if (nextRunning) {
      state = state.copyWith(
        status: state.status.copyWith(
          isRunning: true,
          startedAt: DateTime.now(),
        ),
      );
      _startTimer();
      if (cfg.useProductionBackend) {
        _syncWebSocketStream();
        final activeTank = ref.read(activeAquariumProvider);
        ref.read(webSocketMonitoringServiceProvider).startServerWorker(
              aquariumId: tankId,
              rtspUrl: activeTank?.rtspUrl,
              intervalSeconds: state.status.samplingIntervalSeconds,
            );
      }
    } else {
      _loopTimer?.cancel();
      _loopTimer = null;
      _wsEventSub?.cancel();
      _wsStatusSub?.cancel();
      if (cfg.useProductionBackend) {
        final ws = ref.read(webSocketMonitoringServiceProvider);
        ws.stopMonitoring();
        ws.stopServerWorker(tankId);
      }
      state = state.copyWith(
        status: state.status.copyWith(isRunning: false),
        wsConnectionState: WsConnectionState.disconnected,
      );
    }
  }

  void setSamplingInterval(int seconds) {
    state = state.copyWith(
      status: state.status.copyWith(samplingIntervalSeconds: seconds),
    );
    if (state.status.isRunning) {
      _startTimer();
    }
  }

  void setSourceMode(CameraSourceMode mode, {String? localVideoPath}) {
    ref.read(videoSourceAdapterProvider).setMode(mode);
    state = state.copyWith(
      selectedSource: mode,
      localVideoPath: localVideoPath,
    );
    _runSingleFrameTick();
  }

  void setHudVisibility({bool? species, bool? disease, bool? behavior}) {
    state = state.copyWith(
      showSpeciesHud: species,
      showDiseaseHud: disease,
      showBehaviorHud: behavior,
    );
  }

  void dismissAutoDiscovery() {
    final activeTank = ref.read(activeAquariumProvider);
    if (activeTank != null) {
      final sim = ref.read(simulatedVisionEngineProvider);
      sim.updateScenario(
        activeTank.id,
        sim.scenarioFor(activeTank.id).copyWith(injectNewSpeciesAutoId: false),
      );
    }
    state = state.copyWith(clearAutoDiscovery: true);
  }
}

final liveMonitoringProvider =
    NotifierProvider<LiveMonitoringNotifier, LiveMonitoringState>(
  LiveMonitoringNotifier.new,
);

// ---------------------------------------------------------------------------
// Unified Domain Actions & Demo Simulator Controller
// ---------------------------------------------------------------------------

class AppActionsController {
  AppActionsController(this._ref);

  final Ref _ref;

  AppDatabase get _db => _ref.read(databaseProvider);

  void _refresh() {
    _ref.read(dataRevisionProvider.notifier).bump();
  }

  Future<void> _pushAlert(AlertNotification alert) async {
    await _db.upsertNotification(alert);
    final prefs = _ref.read(notificationPrefsProvider);
    await _ref.read(notificationServiceProvider).dispatchAlert(
          alert: alert,
          preferences: prefs,
        );
  }

  // ---- Multi-Aquarium CRUD ----

  Future<void> createAquariumWithInitialTodos(Aquarium tank) async {
    await _db.upsertAquarium(tank);

    // Seed initial baseline reading so charts & dashboard render immediately
    final now = DateTime.now();
    await _db.insertWaterReading(
      WaterReading(
        id: 'wr_${_uuid.v4()}',
        aquariumId: tank.id,
        recordedAt: now,
        source: ReadingSource.manual,
        tempC: tank.isMarine ? 25.0 : 24.5,
        ph: tank.isMarine ? 8.2 : 7.0,
        nh3MgL: 0.0,
        no2MgL: 0.0,
        no3MgL: 5.0,
        ghDgh: tank.isMarine ? 10.0 : 8.0,
        khDkh: tank.isMarine ? 8.0 : 4.0,
        tdsPpm: tank.isMarine ? 34000 : 220,
        salinityPpt: tank.isMarine ? 34.5 : 0.0,
        dissolvedO2MgL: 7.8,
        co2Ppm: tank.co2Enabled ? 20.0 : 4.0,
      ),
    );

    // Seed tailored initial Sensor To-Do items based on tank type
    final todos = <SensorTodoItem>[
      SensorTodoItem(
        id: 'todo_${_uuid.v4()}',
        aquariumId: tank.id,
        titlePl: 'Zamontuj kamerę Wi-Fi / RTSP naprzeciw przedniej szyby',
        descriptionPl:
            'Ustaw kamerę na statywie bez odbić światła, aby uruchomić ciągły monitoring AI 24/7.',
        category: SensorTodoCategory.installation,
        priority: TodoPriority.high,
        estimatedCostPln: '90–180 zł',
        diyEsp32TipPl: 'Alternatywa: kamera Tapo C110 z RTSP lub ESP32-CAM.',
      ),
      SensorTodoItem(
        id: 'todo_${_uuid.v4()}',
        aquariumId: tank.id,
        titlePl: 'Dodaj czujnik temperatury z termostatem i alarmem',
        descriptionPl:
            'Chroni obsadę przed przegrzaniem w razie awarii bimetalicznej grzałki.',
        category: SensorTodoCategory.recommendedHardware,
        priority: TodoPriority.high,
        estimatedCostPln: '55–140 zł',
        diyEsp32TipPl: 'DIY: Sonda wodoodporna DS18B20 + ESP32 przez MQTT (~35 zł).',
      ),
      SensorTodoItem(
        id: 'todo_${_uuid.v4()}',
        aquariumId: tank.id,
        titlePl: 'Zamontuj czujnik wycieku wody pod szafką',
        descriptionPl: 'Natychmiastowe powiadomienie krytyczne w razie rozszczelnienia filtra.',
        category: SensorTodoCategory.recommendedHardware,
        priority: TodoPriority.medium,
        estimatedCostPln: '45–85 zł',
      ),
      if (tank.co2Enabled || tank.tankType == TankType.planted)
        SensorTodoItem(
          id: 'todo_${_uuid.v4()}',
          aquariumId: tank.id,
          titlePl: 'Zainstaluj sondę pH z elektrozaworem CO₂',
          descriptionPl:
              'Automatycznie odcina CO₂ przy spadku pH, chroniąc ryby przed przyduchą.',
          category: SensorTodoCategory.recommendedHardware,
          priority: TodoPriority.high,
          estimatedCostPln: '250–490 zł',
        ),
      if (tank.isMarine)
        SensorTodoItem(
          id: 'todo_${_uuid.v4()}',
          aquariumId: tank.id,
          titlePl: 'Dodaj sondę zasolenia (EC/Salinity) oraz automatyczną dolewkę ATO',
          descriptionPl:
              'W zbiorniku morskim parowanie szybko podnosi zasolenie — ATO jest kluczowe dla korali.',
          category: SensorTodoCategory.recommendedHardware,
          priority: TodoPriority.high,
          estimatedCostPln: '220–450 zł',
        ),
    ];

    for (final t in todos) {
      await _db.upsertSensorTodo(t);
    }

    await _db.upsertSensor(
      SensorDevice(
        id: 'sen_${_uuid.v4()}',
        aquariumId: tank.id,
        namePl: 'Sonda temperatury (Symulowana)',
        sensorType: SensorType.temperature,
        connectionMode: SensorConnectionMode.simulated,
        status: SensorStatus.online,
        currentValue: tank.isMarine ? 25.0 : 24.5,
        unit: '°C',
        batteryPct: 100,
        lastUpdatedAt: now,
        mqttTopicPlaceholder: 'aquasense/${tank.id}/sensors/temperature',
      ),
    );

    _ref.read(selectedAquariumIdProvider.notifier).select(tank.id);
    _refresh();
  }

  Future<void> updateAquarium(Aquarium tank) async {
    await _db.upsertAquarium(tank);
    _refresh();
  }

  Future<void> deleteAquarium(String aquariumId) async {
    final all = await _db.getAllAquariums();
    if (all.length <= 1) return;
    await _db.deleteAquariumCascade(aquariumId);
    final remaining = all.where((t) => t.id != aquariumId).toList();
    if (remaining.isNotEmpty) {
      _ref.read(selectedAquariumIdProvider.notifier).select(remaining.first.id);
    }
    _refresh();
  }

  // ---- Stocking / Inhabitants ----

  Future<void> addOrUpdateInhabitant({
    required String aquariumId,
    required String speciesId,
    required int quantity,
    DiscoverySource source = DiscoverySource.manual,
    double? confidence,
    String notes = '',
  }) async {
    final existing = await _db.getInhabitants(aquariumId);
    TankInhabitant? match;
    for (final i in existing) {
      if (i.speciesId == speciesId) {
        match = i;
        break;
      }
    }
    if (match != null) {
      await _db.upsertInhabitant(
        match.copyWith(quantity: match.quantity + quantity),
      );
    } else {
      await _db.upsertInhabitant(
        TankInhabitant(
          id: 'inh_${_uuid.v4()}',
          aquariumId: aquariumId,
          speciesId: speciesId,
          quantity: quantity,
          addedAt: DateTime.now(),
          discoverySource: source,
          detectionConfidence: confidence,
          healthState: InhabitantHealthState.healthy,
          notes: notes,
        ),
      );
    }

    final spName = _ref.read(speciesMapProvider)[speciesId]?.polishName ?? speciesId;
    await _db.insertContextLog(
      UserContextLog(
        id: 'ctx_${_uuid.v4()}',
        aquariumId: aquariumId,
        timestamp: DateTime.now(),
        category: ContextCategory.newInhabitant,
        titlePl: 'Dodano do obsady: $spName ($quantity szt.)',
        detailsPl: source == DiscoverySource.videoAutoDetected
            ? 'Automatycznie rozpoznane przez Wideo AI i potwierdzone przez użytkownika.'
            : 'Dodane ręcznie w planerze obsady.',
      ),
    );
    _refresh();
  }

  /// Saves owner-given names of individual fish of one stock entry.
  Future<void> setFishNames(TankInhabitant item, List<String> names) async {
    final trimmed = [for (final n in names.take(item.quantity)) n.trim()];
    while (trimmed.isNotEmpty && trimmed.last.isEmpty) {
      trimmed.removeLast();
    }
    await _db.upsertInhabitant(item.copyWith(fishNames: trimmed));
    _refresh();
  }

  Future<void> setInhabitantQuantity(TankInhabitant item, int nextQty) async {
    if (nextQty <= 0) {
      await _db.deleteInhabitant(item.id);
    } else {
      await _db.upsertInhabitant(item.copyWith(quantity: nextQty));
    }
    _refresh();
  }

  // ---- Water Readings ----

  Future<void> addWaterReading(WaterReading reading) async {
    await _db.insertWaterReading(reading);
    if (_ref.read(backendConfigProvider).useProductionBackend) {
      unawaited(
        _ref.read(backendAuthPushClientProvider).syncWaterReading(reading),
      );
    }

    // Automatically check for critical NH3 / NO2 and generate Advisor plan + alert
    if (reading.nh3MgL >= 0.25 || reading.no2MgL >= 0.2) {
      final bundle = await _ref.read(tankBundleProvider(reading.aquariumId).future);
      if (bundle != null) {
        final rec = CorrelatedAdvisorEngine.buildNitrogenEmergencyPlan(
          id: 'rec_${_uuid.v4()}',
          aquarium: bundle.aquarium,
          reading: reading,
          behavior: bundle.latestBehavior,
          recentContext: bundle.contextLogs,
        );
        await _db.upsertRecommendation(rec);
        await _pushAlert(
          AlertNotification(
            id: 'al_${_uuid.v4()}',
            aquariumId: reading.aquariumId,
            createdAt: DateTime.now(),
            tier: AlertTier.critical,
            sourceModule: AlertSourceModule.water,
            titlePl: 'Krytyczny poziom toksyn — ${bundle.aquarium.name}',
            messagePl:
                'NH₃: ${reading.nh3MgL.toStringAsFixed(2)} mg/L, NO₂⁻: ${reading.no2MgL.toStringAsFixed(2)} mg/L. '
                'Zalecana natychmiastowa podmiana ${rec.suggestedWaterChangeLiters?.toStringAsFixed(0)} L.',
            deepLinkRoute: '/advisor',
          ),
        );
      }
    }

    _refresh();
  }

  // ---- Sensors & Sensor To-Do ----

  Future<void> addSensor(SensorDevice sensor) async {
    await _db.upsertSensor(sensor);
    _refresh();
  }

  Future<void> calibrateSensor(String sensorId) async {
    await _ref.read(sensorTelemetryRepositoryProvider).calibrateSensor(sensorId);
    _refresh();
  }

  /// Pulses fresh simulated readings on all online sensors for the active aquarium.
  Future<void> refreshSimulatedSensors(String aquariumId) async {
    final sensors = await _db.getSensors(aquariumId);
    final now = DateTime.now();
    for (final s in sensors) {
      if (s.status == SensorStatus.offline) continue;
      double? nextVal = s.currentValue;
      if (nextVal != null) {
        final delta = ((now.millisecond % 5) - 2) * 0.05;
        if (s.sensorType == SensorType.temperature ||
            s.sensorType == SensorType.heaterController) {
          nextVal = double.parse((nextVal + delta).toStringAsFixed(1));
        } else if (s.sensorType == SensorType.phProbe) {
          nextVal = double.parse((nextVal + delta * 0.4).toStringAsFixed(2));
        } else if (s.sensorType == SensorType.tdsEc) {
          nextVal = (nextVal + (now.second % 3) - 1).clamp(10, 40000);
        }
      }
      await _db.upsertSensor(
        s.copyWith(currentValue: nextVal, lastUpdatedAt: now),
      );
    }
    _refresh();
  }

  /// Tracks disease recovery across days: Aktywna -> W trakcie leczenia -> Wyleczona.
  Future<String> cycleDiseaseRecoveryStatus(VideoEventLog event) async {
    const activePrefix = '[Status: Aktywna] ';
    const treatingPrefix = '[Status: W trakcie leczenia] ';
    const curedPrefix = '[Status: Wyleczona] ';

    String cleanSummary = event.summaryPl
        .replaceFirst(activePrefix, '')
        .replaceFirst(treatingPrefix, '')
        .replaceFirst(curedPrefix, '');

    final String nextLabel;
    final String nextPrefix;
    final bool reviewed;
    final InhabitantHealthState nextHealth;

    if (event.summaryPl.startsWith(treatingPrefix)) {
      nextLabel = 'Wyleczona';
      nextPrefix = curedPrefix;
      reviewed = true;
      nextHealth = InhabitantHealthState.healthy;
    } else if (event.summaryPl.startsWith(curedPrefix)) {
      nextLabel = 'Aktywna';
      nextPrefix = activePrefix;
      reviewed = false;
      nextHealth = InhabitantHealthState.sick;
    } else {
      nextLabel = 'W trakcie leczenia';
      nextPrefix = treatingPrefix;
      reviewed = false;
      nextHealth = InhabitantHealthState.quarantined;
    }

    await _db.upsertVideoEvent(
      event.copyWith(
        summaryPl: '$nextPrefix$cleanSummary',
        isReviewed: reviewed,
      ),
    );

    // Sync affected inhabitant health state when known
    if (event.detections.isNotEmpty) {
      final targetSpeciesId = event.detections.first.speciesId;
      final inhabitants = await _db.getInhabitants(event.aquariumId);
      for (final inh in inhabitants) {
        if (inh.speciesId == targetSpeciesId) {
          await _db.upsertInhabitant(inh.copyWith(healthState: nextHealth));
        }
      }
    }

    await _db.insertContextLog(
      UserContextLog(
        id: 'ctx_${_uuid.v4()}',
        aquariumId: event.aquariumId,
        timestamp: DateTime.now(),
        category: ContextCategory.medication,
        titlePl: 'Status choroby zmieniony na: $nextLabel',
        detailsPl: event.titlePl,
      ),
    );
    _refresh();
    return nextLabel;
  }

  Future<void> toggleSensorTodo(SensorTodoItem item) async {
    await _db.upsertSensorTodo(item.copyWith(isCompleted: !item.isCompleted));
    _refresh();
  }

  Future<void> addSensorTodo(SensorTodoItem item) async {
    await _db.upsertSensorTodo(item);
    _refresh();
  }

  Future<void> deleteSensorTodo(String id) async {
    await _db.deleteSensorTodo(id);
    _refresh();
  }

  // ---- Context Logs & Advisor Actions ----

  Future<void> addContextLog(UserContextLog log) async {
    await _db.insertContextLog(log);
    _refresh();
  }

  Future<void> toggleAdvisorStep(
    AdvisorRecommendation rec,
    String stepId,
  ) async {
    final nextSteps = rec.steps
        .map((s) => s.id == stepId ? s.copyWith(isDone: !s.isDone) : s)
        .toList();
    final allDone = nextSteps.every((s) => s.isDone);
    final anyDone = nextSteps.any((s) => s.isDone);
    final nextStatus = allDone
        ? RecommendationStatus.resolved
        : (anyDone ? RecommendationStatus.inProgress : RecommendationStatus.open);

    await _db.upsertRecommendation(
      rec.copyWith(steps: nextSteps, status: nextStatus),
    );
    _refresh();
  }

  Future<void> answerAdvisorQuestion({
    required AdvisorRecommendation rec,
    required ContextQuestion question,
    required String answerPl,
  }) async {
    final refined = CorrelatedAdvisorEngine.applyContextAnswer(
      recommendation: rec,
      questionId: question.id,
      selectedOptionPl: answerPl,
    );
    await _db.upsertRecommendation(refined);
    await _db.insertContextLog(
      UserContextLog(
        id: 'ctx_${_uuid.v4()}',
        aquariumId: rec.aquariumId,
        timestamp: DateTime.now(),
        category: ContextCategory.aiFollowupAnswer,
        titlePl: 'Kontekst AI: ${question.questionPl}',
        detailsPl: 'Odpowiedź użytkownika: $answerPl',
      ),
    );
    _refresh();
  }

  Future<void> generateDiseaseTreatmentPlan({
    required String aquariumId,
    required DiseaseFlag disease,
    required double confidence,
  }) async {
    final bundle = await _ref.read(tankBundleProvider(aquariumId).future);
    if (bundle == null) return;
    final speciesById = _ref.read(speciesMapProvider);
    final plan = CorrelatedAdvisorEngine.buildDiseaseTreatmentPlan(
      id: 'rec_dis_${_uuid.v4()}',
      aquarium: bundle.aquarium,
      disease: disease,
      confidence: confidence,
      inhabitants: bundle.inhabitants,
      speciesById: speciesById,
      latestWater: bundle.latestWater,
      latestBehavior: bundle.latestBehavior,
    );
    await _db.upsertRecommendation(plan);
    _refresh();
  }

  Future<void> toggleCloserMonitoring(Aquarium tank) async {
    await _db.upsertAquarium(
      tank.copyWith(closerMonitoringEnabled: !tank.closerMonitoringEnabled),
    );
    _refresh();
  }

  Future<void> updateWaterReading(WaterReading reading) async {
    await _db.insertWaterReading(reading);
    _refresh();
  }

  Future<void> deleteWaterReading(String id) async {
    await _db.deleteWaterReading(id);
    _refresh();
  }

  // ---- Story 4: Recurring Care Reminders ----

  Future<void> upsertCareReminder(CareReminder reminder) async {
    await _db.upsertCareReminder(reminder);
    _refresh();
  }

  Future<void> completeCareReminder(CareReminder reminder) async {
    final now = DateTime.now();
    await _db.upsertCareReminder(
      reminder.copyWith(
        lastCompletedAt: now,
        nextDueAt: now.add(Duration(days: reminder.intervalDays)),
        clearSnooze: true,
      ),
    );
    await _db.insertContextLog(
      UserContextLog(
        id: 'ctx_${_uuid.v4()}',
        aquariumId: reminder.aquariumId,
        timestamp: now,
        category: reminder.category == CareReminderCategory.waterChange
            ? ContextCategory.waterChange
            : (reminder.category == CareReminderCategory.filterMaintenance
                ? ContextCategory.equipmentChange
                : ContextCategory.manualObservation),
        titlePl: 'Wykonano zadanie z harmonogramu: ${reminder.titlePl}',
        detailsPl:
            'Następny termin przesunięto automatycznie o ${reminder.intervalDays} dni.',
      ),
    );
    _refresh();
  }

  Future<void> snoozeCareReminder(
    CareReminder reminder,
    Duration duration,
  ) async {
    final target = DateTime.now().add(duration);
    await _db.upsertCareReminder(reminder.copyWith(snoozedUntil: target));
    _refresh();
  }

  Future<void> deleteCareReminder(String id) async {
    await _db.deleteCareReminder(id);
    _refresh();
  }

  // ---- Story 6: Device Outage Acknowledge & Resume ----

  void acknowledgeDeviceOutage(String deviceId) {
    _ref.read(acknowledgedOutageDevicesProvider.notifier).acknowledge(deviceId);
    _refresh();
  }

  Future<void> reconnectSensor(SensorDevice sensor) async {
    final now = DateTime.now();
    await _db.upsertSensor(
      sensor.copyWith(status: SensorStatus.online, lastUpdatedAt: now),
    );
    _ref.read(acknowledgedOutageDevicesProvider.notifier).clear(sensor.id);
    await _db.insertContextLog(
      UserContextLog(
        id: 'ctx_${_uuid.v4()}',
        aquariumId: sensor.aquariumId,
        timestamp: now,
        category: ContextCategory.equipmentChange,
        titlePl: 'Przywrócono łączność: ${sensor.namePl}',
        detailsPl: 'Urządzenie ponownie przesyła bieżące odczyty.',
      ),
    );
    _refresh();
  }

  // ---- Notifications ----

  Future<void> markNotificationRead(AlertNotification alert) async {
    await _db.upsertNotification(alert.copyWith(isRead: true));
    _refresh();
  }

  Future<void> acknowledgeNotification(AlertNotification alert) async {
    await _db.upsertNotification(
      alert.copyWith(isRead: true, isAcknowledged: true),
    );
    _refresh();
  }

  Future<void> dismissNotification(AlertNotification alert) async {
    await _db.deleteNotification(alert.id);
    _refresh();
  }

  Future<void> snoozeNotification(
    AlertNotification alert,
    Duration duration,
  ) async {
    await _db.upsertNotification(
      alert.copyWith(
        isRead: true,
        snoozedUntil: DateTime.now().add(duration),
      ),
    );
    _refresh();
  }

  Future<void> sendTestNotification() async {
    final activeTank = _ref.read(activeAquariumProvider);
    final tankId = activeTank?.id ?? SeedData.tankPlantedId;
    final tankName = activeTank?.name ?? 'Akwarium';
    await _pushAlert(
      AlertNotification(
        id: 'al_test_${_uuid.v4()}',
        aquariumId: tankId,
        createdAt: DateTime.now(),
        tier: AlertTier.info,
        sourceModule: AlertSourceModule.maintenance,
        titlePl: 'Testowe powiadomienie AquaSense AI',
        messagePl:
            'Powiadomienia lokalne dla "$tankName" działają poprawnie.',
        deepLinkRoute: '/dashboard',
      ),
    );
    _refresh();
  }

  // -------------------------------------------------------------------------
  // Interactive Demo & Simulation Scenarios (6 1-Tap Scenarios)
  // -------------------------------------------------------------------------

  Future<String> triggerAmmoniaSpikeScenario(String aquariumId) async {
    final bundle = await _ref.read(tankBundleProvider(aquariumId).future);
    if (bundle == null) return 'Nie znaleziono akwarium.';
    final base = bundle.latestWater;
    final now = DateTime.now();

    final spikeReading = WaterReading(
      id: 'wr_demo_nh3_${_uuid.v4()}',
      aquariumId: aquariumId,
      recordedAt: now,
      source: ReadingSource.sensor,
      tempC: base?.tempC ?? 24.5,
      ph: base?.ph ?? 7.0,
      nh3MgL: 1.2,
      no2MgL: 0.35,
      no3MgL: (base?.no3MgL ?? 15) + 8,
      ghDgh: base?.ghDgh ?? 7,
      khDkh: base?.khDkh ?? 4,
      tdsPpm: (base?.tdsPpm ?? 220) + 35,
      dissolvedO2MgL: 5.6,
      co2Ppm: base?.co2Ppm ?? 12,
    );

    await addWaterReading(spikeReading);
    return 'Zasymulowano skok amoniaku NH₃ → 1.2 mg/L! Wygenerowano plan podmiany i wysłano alarm.';
  }

  Future<String> triggerIchDetectionScenario(String aquariumId) async {
    final bundle = await _ref.read(tankBundleProvider(aquariumId).future);
    if (bundle == null) return 'Nie znaleziono akwarium.';
    final now = DateTime.now();
    final speciesById = _ref.read(speciesMapProvider);

    final sim = _ref.read(simulatedVisionEngineProvider);
    sim.updateScenario(
      aquariumId,
      sim.scenarioFor(aquariumId).copyWith(
            injectedDisease: DiseaseFlag.ich,
            injectedBehavior: BehaviorTag.flashing,
          ),
    );

    final targetSpecies = bundle.inhabitants.isNotEmpty
        ? speciesById[bundle.inhabitants.first.speciesId]
        : null;
    final speciesName = targetSpecies?.polishName ?? 'Neon Innesa';

    final det = VideoFrameDetection(
      trackId: 'ID-01',
      normalizedRect: const NormalizedRect(
        left: 0.32,
        top: 0.34,
        width: 0.22,
        height: 0.16,
      ),
      speciesId: targetSpecies?.id ?? 'neon_innesa',
      speciesNamePl: speciesName,
      speciesConfidence: 0.94,
      behaviorTag: BehaviorTag.flashing,
      behaviorConfidence: 0.87,
      diseaseFlag: DiseaseFlag.ich,
      diseaseConfidence: 0.89,
    );

    await _db.upsertVideoEvent(
      VideoEventLog(
        id: 've_ich_${_uuid.v4()}',
        aquariumId: aquariumId,
        timestamp: now,
        eventType: VideoEventType.diseaseSuspected,
        severity: AlertSeverity.critical,
        titlePl: 'Wykryto ospę rybią (Ich) • 89% ($speciesName)',
        summaryPl:
            'Wideo AI wykryło białe punkciki na płetwach oraz ocieranie się o dekoracje. Sprawdź plan leczenia.',
        confidence: 0.89,
        snapshotRef: 'sim_frame_ich_demo',
        detections: [det],
      ),
    );

    final plan = CorrelatedAdvisorEngine.buildDiseaseTreatmentPlan(
      id: 'rec_ich_${_uuid.v4()}',
      aquarium: bundle.aquarium,
      disease: DiseaseFlag.ich,
      confidence: 0.89,
      inhabitants: bundle.inhabitants,
      speciesById: speciesById,
      latestWater: bundle.latestWater,
      latestBehavior: bundle.latestBehavior,
    );
    await _db.upsertRecommendation(plan);

    await _pushAlert(
      AlertNotification(
        id: 'al_ich_${_uuid.v4()}',
        aquariumId: aquariumId,
        createdAt: now,
        tier: AlertTier.critical,
        sourceModule: AlertSourceModule.videoDisease,
        titlePl:
            'Możliwy problem zdrowotny (wstępnie 89%): Ospa rybia (Ich) — ${bundle.aquarium.name}',
        messagePl:
            'Zaobserwowano białe punkty u $speciesName (obserwacja z kamery ≠ diagnoza). Otwórz klatkę dowodową, sprawdź parametry wody i rozważ konsultację z weterynarzem; Posejdon nie przepisuje leków na podstawie kamery.',
        deepLinkRoute: '/advisor',
      ),
    );

    _refresh();
    await _ref.read(liveMonitoringProvider.notifier).runOnDemandFrameScan();
    return 'Zasymulowano wstępną obserwację ospy rybiej (89%) na Wideo 24/7 + bezpieczną listę weryfikacji w Doradcy AI.';
  }

  Future<String> triggerAutoSpeciesDiscoveryScenario(String aquariumId) async {
    final bundle = await _ref.read(tankBundleProvider(aquariumId).future);
    if (bundle == null) return 'Nie znaleziono akwarium.';
    final now = DateTime.now();

    final sim = _ref.read(simulatedVisionEngineProvider);
    sim.updateScenario(
      aquariumId,
      sim.scenarioFor(aquariumId).copyWith(injectNewSpeciesAutoId: true),
    );

    await _db.upsertVideoEvent(
      VideoEventLog(
        id: 've_sp_${_uuid.v4()}',
        aquariumId: aquariumId,
        timestamp: now,
        eventType: VideoEventType.speciesDiscovered,
        severity: AlertSeverity.info,
        titlePl: 'Wykryto nowy gatunek: Razbora Klinowa (6 szt.)',
        summaryPl:
            'Automatyczne rozpoznawanie gatunków na kamerze wykryło 6 osobników spoza listy obsady (pewność 93%).',
        confidence: 0.93,
      ),
    );

    await _pushAlert(
      AlertNotification(
        id: 'al_sp_${_uuid.v4()}',
        aquariumId: aquariumId,
        createdAt: now,
        tier: AlertTier.info,
        sourceModule: AlertSourceModule.videoSpecies,
        titlePl: 'Nowy gatunek na wideo: Razbora Klinowa (6 szt.)',
        messagePl:
            'Otwórz Wideo 24/7, aby jednym kliknięciem dodać wykryte ryby do obsady zbiornika.',
        deepLinkRoute: '/video',
      ),
    );

    _refresh();
    await _ref.read(liveMonitoringProvider.notifier).runOnDemandFrameScan();
    return 'Wykryto nowy gatunek na wideo: Razbora Klinowa (6 szt.)! Przejdź do Wideo 24/7, aby dodać do obsady.';
  }

  Future<String> triggerSurfaceGaspingScenario(String aquariumId) async {
    final bundle = await _ref.read(tankBundleProvider(aquariumId).future);
    if (bundle == null) return 'Nie znaleziono akwarium.';
    final now = DateTime.now();

    final sim = _ref.read(simulatedVisionEngineProvider);
    sim.updateScenario(
      aquariumId,
      sim.scenarioFor(aquariumId).copyWith(
            injectedBehavior: BehaviorTag.surfaceGasping,
          ),
    );

    final snap = BehaviorSnapshot(
      id: 'beh_hyp_${_uuid.v4()}',
      aquariumId: aquariumId,
      timestamp: now,
      activityIndex: 42,
      baselineActivityIndex: 74,
      surfaceTimePct: 68,
      hidingTimePct: 10,
      aggressionEventsCount: 0,
      flashingEventsCount: 1,
      schoolingCohesion: 48,
      anomalyScore: 84,
    );
    await _db.insertBehaviorSnapshot(snap);

    await _db.upsertVideoEvent(
      VideoEventLog(
        id: 've_hyp_${_uuid.v4()}',
        aquariumId: aquariumId,
        timestamp: now,
        eventType: VideoEventType.behaviorAnomaly,
        severity: AlertSeverity.critical,
        titlePl: 'Przyducha: ryby pływają przy tafli (68% czasu)',
        summaryPl:
            'Gwałtowny wzrost przebywania przy powierzchni. Sprawdź napowietrzanie, CO₂ i poziom amoniaku!',
        confidence: 0.92,
      ),
    );

    final plan = CorrelatedAdvisorEngine.buildHypoxiaPlan(
      id: 'rec_hyp_${_uuid.v4()}',
      aquarium: bundle.aquarium,
      behavior: snap,
      latestWater: bundle.latestWater,
    );
    await _db.upsertRecommendation(plan);

    await _pushAlert(
      AlertNotification(
        id: 'al_hyp_${_uuid.v4()}',
        aquariumId: aquariumId,
        createdAt: now,
        tier: AlertTier.critical,
        sourceModule: AlertSourceModule.behavior,
        titlePl: 'PILNE: Przyducha w ${bundle.aquarium.name}',
        messagePl:
            'Ryby łapią powietrze przy tafli. Zwiększ napowietrzanie i sprawdź CO₂ oraz temperaturę.',
        deepLinkRoute: '/advisor',
      ),
    );

    _refresh();
    await _ref.read(liveMonitoringProvider.notifier).runOnDemandFrameScan();
    return 'Zasymulowano przyduchę (pływanie przy tafli 68%) + wygenerowano pilny plan napowietrzania.';
  }

  Future<String> triggerSensorDisconnectScenario(String aquariumId) async {
    final sensors = await _db.getSensors(aquariumId);
    SensorDevice? tempSensor;
    for (final s in sensors) {
      if (s.sensorType == SensorType.temperature ||
          s.sensorType == SensorType.heaterController) {
        tempSensor = s;
        break;
      }
    }
    tempSensor ??= sensors.isNotEmpty ? sensors.first : null;
    if (tempSensor == null) return 'Brak sensorów w wybranym akwarium.';

    await _db.upsertSensor(
      tempSensor.copyWith(
        status: SensorStatus.offline,
        lastUpdatedAt: DateTime.now().subtract(const Duration(minutes: 22)),
      ),
    );

    await _pushAlert(
      AlertNotification(
        id: 'al_sen_${_uuid.v4()}',
        aquariumId: aquariumId,
        createdAt: DateTime.now(),
        tier: AlertTier.warning,
        sourceModule: AlertSourceModule.sensor,
        titlePl: 'Przerwa łączności urządzenia: ${tempSensor.namePl}',
        messagePl:
            'Problem łączności (nie awaria akwarium): brak danych od ponad 22 min. Sprawdź zasilanie lub Wi-Fi/MQTT; brak danych nie oznacza, że woda jest w normie.',
        deepLinkRoute: '/water?tab=sensors',
      ),
    );

    _refresh();
    return 'Oznaczono "${tempSensor.namePl}" jako Offline (przerwa łączności) i wysłano powiadomienie.';
  }

  Future<String> resetDemoData() async {
    _ref.read(simulatedVisionEngineProvider).resetAllScenarios();
    _ref.read(liveMonitoringProvider.notifier).dismissAutoDiscovery();
    await _db.resetDemoData();
    _ref
        .read(selectedAquariumIdProvider.notifier)
        .select(SeedData.tankPlantedId);
    _refresh();
    await _ref.read(liveMonitoringProvider.notifier).runOnDemandFrameScan();
    return 'Przywrócono początkowe dane demo dla wszystkich 3 akwariów.';
  }
}

final appActionsProvider = Provider<AppActionsController>((ref) {
  return AppActionsController(ref);
});

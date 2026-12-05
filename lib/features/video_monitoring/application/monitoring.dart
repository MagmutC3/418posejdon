import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/ports/vision_inference_engine.dart';
import '../domain/behavior_deviation_detector.dart';

/// A species seen on video that is not (yet) part of the tank's stocking.
class SpeciesDiscovery {
  const SpeciesDiscovery({required this.speciesId, required this.namePl, required this.count, required this.confidence});
  final String speciesId;
  final String namePl;
  final int count;
  final double confidence;
}

class DiscoveryNotifier extends Notifier<Map<String, List<SpeciesDiscovery>>> {
  final Set<String> _ignored = {};

  @override
  Map<String, List<SpeciesDiscovery>> build() => const {};

  bool isIgnored(String aquariumId, String speciesId) => _ignored.contains('$aquariumId/$speciesId');

  void add(String aquariumId, SpeciesDiscovery d) {
    if (isIgnored(aquariumId, d.speciesId)) return;
    final list = [...?state[aquariumId]]..removeWhere((x) => x.speciesId == d.speciesId);
    state = {...state, aquariumId: [...list, d]};
  }

  void dismiss(String aquariumId, String speciesId, {bool ignore = false}) {
    if (ignore) _ignored.add('$aquariumId/$speciesId');
    state = {...state, aquariumId: [...?state[aquariumId]]..removeWhere((x) => x.speciesId == speciesId)};
  }

  void clearAll() {
    _ignored.clear();
    state = const {};
  }
}

final discoveryProvider = NotifierProvider<DiscoveryNotifier, Map<String, List<SpeciesDiscovery>>>(DiscoveryNotifier.new);

/// Whether the 24/7 loop starts automatically (disabled in widget tests).
final monitoringAutoStartProvider = Provider<bool>((ref) => true);

class MonitoringState {
  const MonitoringState({
    this.aquariumId,
    this.running = false,
    this.startedAt,
    this.frames = 0,
    this.intervalSec = 2,
    this.latestDetections = const [],
    this.lastAnalysisAt,
    this.errorPl,
  });

  final String? aquariumId;
  final bool running;
  final DateTime? startedAt;
  final int frames;
  final int intervalSec;
  final List<VideoFrameDetection> latestDetections;
  final DateTime? lastAnalysisAt;
  final String? errorPl;

  MonitoringState copyWith({
    bool? running,
    DateTime? startedAt,
    int? frames,
    int? intervalSec,
    List<VideoFrameDetection>? latestDetections,
    DateTime? lastAnalysisAt,
    String? errorPl,
    bool clearError = false,
  }) =>
      MonitoringState(
        aquariumId: aquariumId,
        running: running ?? this.running,
        startedAt: startedAt ?? this.startedAt,
        frames: frames ?? this.frames,
        intervalSec: intervalSec ?? this.intervalSec,
        latestDetections: latestDetections ?? this.latestDetections,
        lastAnalysisAt: lastAnalysisAt ?? this.lastAnalysisAt,
        errorPl: clearError ? null : (errorPl ?? this.errorPl),
      );
}

/// On-device 24/7 analysis loop for the active aquarium (Phase 1). Samples a
/// frame every N seconds, runs the vision engine and turns detections into
/// species discoveries, disease events, behavior anomalies and snapshots.
class MonitoringController extends Notifier<MonitoringState> {
  Timer? _timer;
  DateTime? _lastSnapshotAt;
  bool _busy = false;

  /// Optional frame grabber registered by the video screen (phone camera).
  Future<Uint8List?> Function()? frameGrabber;

  @override
  MonitoringState build() {
    final aq = ref.watch(selectedAquariumProvider.select((a) => a?.id));
    final enabled = ref.watch(selectedAquariumProvider.select((a) => a?.is24x7MonitoringEnabled ?? false));
    final interval = ref.read(settingsProvider).samplingIntervalSec;
    ref.onDispose(() {
      _timer?.cancel();
      _timer = null;
    });
    final initial = MonitoringState(aquariumId: aq, intervalSec: interval);
    if (aq != null && enabled && ref.read(monitoringAutoStartProvider)) {
      Future.microtask(() {
        if (ref.mounted) start();
      });
    }
    return initial;
  }

  void start() {
    if (state.aquariumId == null) return;
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: state.intervalSec), (_) => analyzeNow());
    final now = ref.read(clockProvider)();
    state = state.copyWith(running: true, startedAt: state.startedAt ?? now, clearError: true);
    analyzeNow();
  }

  void pause() {
    _timer?.cancel();
    _timer = null;
    state = state.copyWith(running: false);
  }

  void toggle() => state.running ? pause() : start();

  void setInterval(int seconds) {
    ref.read(settingsProvider.notifier).modify((s) => s.copyWith(samplingIntervalSec: seconds));
    state = state.copyWith(intervalSec: seconds);
    if (state.running) {
      _timer?.cancel();
      _timer = Timer.periodic(Duration(seconds: seconds), (_) => analyzeNow());
    }
  }

  double get _sceneTime => ref.read(sceneClockProvider).elapsedMilliseconds / 1000.0;

  /// Runs one inference pass on the current frame.
  Future<List<VideoFrameDetection>> analyzeNow({Uint8List? imageBytes}) async {
    final aq = state.aquariumId;
    if (aq == null || _busy) return state.latestDetections;
    _busy = true;
    try {
      ref.read(simulatedSceneProvider(aq)); // make sure the scene is registered
      final engine = ref.read(visionEngineProvider);
      final now = ref.read(clockProvider)();
      final bytes = imageBytes ?? (engine.isRemote ? await frameGrabber?.call() : null);
      final source = ref.read(aquariumByIdProvider(aq))?.cameraSourceMode ?? CameraSourceMode.simulated;
      final dets = await engine.analyzeFrame(
        FrameInput(aquariumId: aq, timestamp: now, sceneTimeSec: _sceneTime, source: source, imageBytes: bytes),
      );
      if (!ref.mounted) return dets;
      state = state.copyWith(frames: state.frames + 1, latestDetections: dets, lastAnalysisAt: now, clearError: true);
      await _process(aq, dets, now);
      return dets;
    } catch (e) {
      debugPrint('Analysis failed: $e');
      if (ref.mounted) {
        state = state.copyWith(errorPl: e.toString().contains('BackendNotConfigured')
            ? 'Backend niedostępny – sprawdź konfigurację w Ustawieniach.'
            : 'Błąd analizy: $e');
      }
      return const [];
    } finally {
      _busy = false;
    }
  }

  Future<void> _process(String aq, List<VideoFrameDetection> dets, DateTime now) async {
    final db = ref.read(databaseProvider);
    final alerts = ref.read(alertServiceProvider);
    final inhabitants = await db.inhabitantDao.getFor(aq);
    final present = inhabitants.map((i) => i.speciesId).toSet();
    final newId = ref.read(idGeneratorProvider);

    // 1. Species auto-discovery.
    final unknown = <String, List<VideoFrameDetection>>{};
    for (final d in dets) {
      if (!present.contains(d.speciesId) && d.speciesConfidence >= 0.75) {
        (unknown[d.speciesId] ??= []).add(d);
      }
    }
    final discoveries = ref.read(discoveryProvider.notifier);
    for (final e in unknown.entries) {
      if (discoveries.isIgnored(aq, e.key)) continue;
      final conf = e.value.map((d) => d.speciesConfidence).reduce((a, b) => a + b) / e.value.length;
      final name = e.value.first.speciesNamePl;
      discoveries.add(aq, SpeciesDiscovery(speciesId: e.key, namePl: name, count: e.value.length, confidence: conf));
      final alert = await alerts.raise(
        aquariumId: aq,
        tier: Severity.info,
        source: AlertSource.videoSpecies,
        titlePl: 'Nowy gatunek na wideo: $name',
        messagePl: 'Rozpoznano $name (${e.value.length} szt., pewność ${(conf * 100).round()}%). Dodać do obsady?',
        route: '/wideo',
        dedupKey: 'species:$aq:${e.key}',
        dedupWindow: const Duration(hours: 24),
      );
      if (alert != null) {
        await db.videoEventDao.upsert(VideoEventLog(
          id: newId(),
          aquariumId: aq,
          timestamp: now,
          eventType: VideoEventType.speciesDiscovered,
          severity: Severity.info,
          titlePl: 'Wykryto nowy gatunek: $name',
          summaryPl: 'Gatunku nie ma w obsadzie. Widoczne osobniki: ${e.value.length}.',
          confidence: conf,
          snapshotRef: 'sim://$aq/${now.millisecondsSinceEpoch}',
          detectionsJson: VideoFrameDetection.encodeList(dets),
          isReviewed: false,
          speciesId: e.key,
        ));
      }
    }

    // 2. Disease detections (high confidence only, skip known active cases).
    final recent = await db.videoEventDao.getSince(aq, now.subtract(const Duration(days: 7)));
    final knownDiseases = recent
        .where((e) => e.eventType == VideoEventType.diseaseSuspected && e.diseaseStatus != DiseaseStatus.cured)
        .map((e) => e.diseaseFlag)
        .toSet();
    final diseased = dets.where((d) => d.hasDisease && d.diseaseConfidence >= 0.8);
    for (final d in diseased) {
      if (knownDiseases.contains(d.diseaseFlag)) continue;
      knownDiseases.add(d.diseaseFlag);
      await recordDisease(aq, d, dets, now);
    }

    // 3. Behavior anomalies.
    final gasping = dets.where((d) => d.behaviorTag == BehaviorTag.surfaceGasping).length;
    if (gasping >= 2) {
      final existing = await db.alertDao.findRecentByKey('behavior:$aq:gasping', now.subtract(const Duration(hours: 2)));
      if (existing == null) {
        final ev = VideoEventLog(
          id: newId(),
          aquariumId: aq,
          timestamp: now,
          eventType: VideoEventType.behaviorAnomaly,
          severity: Severity.critical,
          titlePl: 'Przyducha – $gasping ryb przy tafli',
          summaryPl: 'Ryby gromadzą się przy powierzchni i łapią powietrze. Sprawdź natlenienie i NH₃/NO₂⁻.',
          confidence: 0.9,
          detectionsJson: VideoFrameDetection.encodeList(dets),
          isReviewed: false,
        );
        await db.videoEventDao.upsert(ev);
        await alerts.raise(
          aquariumId: aq,
          tier: Severity.critical,
          source: AlertSource.behavior,
          titlePl: 'Przyducha: ryby przy tafli',
          messagePl: '$gasping ryb pływa przy powierzchni. Natychmiast zwiększ napowietrzanie.',
          route: '/wideo/zdarzenie/${ev.id}',
          dedupKey: 'behavior:$aq:gasping',
          dedupWindow: const Duration(hours: 2),
        );
      }
    }

    // 4. Periodic behavior snapshot (every 5 minutes).
    if (_lastSnapshotAt == null || now.difference(_lastSnapshotAt!) >= const Duration(minutes: 5)) {
      _lastSnapshotAt = now;
      await _writeSnapshot(aq, dets, now);
    }
  }

  Future<void> _writeSnapshot(String aq, List<VideoFrameDetection> dets, DateTime now) async {
    if (dets.isEmpty) return;
    final db = ref.read(databaseProvider);
    final prev = await db.behaviorDao.getLatest(aq);
    final baseline = prev?.baselineActivityIndex ?? 55;
    final n = dets.length;
    int count(BehaviorTag t) => dets.where((d) => d.behaviorTag == t).length;
    final lethargic = count(BehaviorTag.lethargy) + count(BehaviorTag.hiding);
    final gasping = count(BehaviorTag.surfaceGasping);
    final activity = (baseline * (1 - 0.6 * lethargic / n - 0.3 * gasping / n)).clamp(0, 100).toDouble();
    final surface = gasping / n * 100;
    final hiding = count(BehaviorTag.hiding) / n * 100;
    final flashing = count(BehaviorTag.flashing) * 3;
    final aggression = count(BehaviorTag.chasingAggression) * 2;
    final cohesion = (88 - 60 * (gasping + lethargic) / n).clamp(0, 100).toDouble();
    final anomaly = BehaviorDeviationDetector.anomalyScoreFor(
      activityIndex: activity,
      baseline: baseline,
      surfaceTimePct: surface,
      hidingTimePct: hiding,
      aggressionEvents: aggression,
      flashingEvents: flashing,
      schoolingCohesion: cohesion,
    );
    await db.behaviorDao.insert(BehaviorSnapshot(
      id: ref.read(idGeneratorProvider)(),
      aquariumId: aq,
      timestamp: now,
      activityIndex: activity,
      baselineActivityIndex: baseline,
      surfaceTimePct: surface,
      hidingTimePct: hiding,
      aggressionEventsCount: aggression,
      flashingEventsCount: flashing,
      schoolingCohesion: cohesion,
      anomalyScore: anomaly,
    ));
  }

  /// Records a disease detection: event log + sick inhabitant + critical alert
  /// + advisor treatment plan. Returns the created event.
  Future<VideoEventLog> recordDisease(String aq, VideoFrameDetection d, List<VideoFrameDetection> frame, DateTime now) async {
    final db = ref.read(databaseProvider);
    final ev = VideoEventLog(
      id: ref.read(idGeneratorProvider)(),
      aquariumId: aq,
      timestamp: now,
      eventType: VideoEventType.diseaseSuspected,
      severity: d.diseaseConfidence >= 0.8 ? Severity.critical : Severity.warning,
      titlePl: '${d.diseaseFlag.pl} • ${(d.diseaseConfidence * 100).round()}%',
      summaryPl: 'Wykryto objawy u: ${d.speciesNamePl} (ID ścieżki #${d.trackId}). Sprawdź pozostałe ryby.',
      confidence: d.diseaseConfidence,
      snapshotRef: 'sim://$aq/${now.millisecondsSinceEpoch}',
      detectionsJson: VideoFrameDetection.encodeList(frame),
      isReviewed: false,
      diseaseFlag: d.diseaseFlag,
      diseaseStatus: DiseaseStatus.active,
      speciesId: d.speciesId,
    );
    await db.videoEventDao.upsert(ev);
    final inh = (await db.inhabitantDao.getFor(aq)).where((i) => i.speciesId == d.speciesId).firstOrNull;
    if (inh != null) await db.inhabitantDao.upsert(inh.copyWith(healthState: HealthState.sick));
    await ref.read(alertServiceProvider).raise(
          aquariumId: aq,
          tier: Severity.critical,
          source: AlertSource.videoDisease,
          titlePl: '${d.diseaseFlag.pl} wykryta na wideo (${(d.diseaseConfidence * 100).round()}%)',
          messagePl: 'Objawy u: ${d.speciesNamePl}. Otwórz kartę choroby i wygeneruj plan leczenia.',
          route: '/wideo/zdarzenie/${ev.id}',
        );
    await ref.read(analysisServiceProvider).evaluate(aq, push: false);
    return ev;
  }
}

final monitoringProvider = NotifierProvider<MonitoringController, MonitoringState>(MonitoringController.new);

/// Use cases on recorded video events.
class VideoEventActions {
  VideoEventActions(this.ref);
  final Ref ref;

  Future<void> markReviewed(VideoEventLog e) => ref.read(databaseProvider).videoEventDao.upsert(e.copyWith(isReviewed: true));

  Future<void> setDiseaseStatus(VideoEventLog e, DiseaseStatus status) async {
    final db = ref.read(databaseProvider);
    await db.videoEventDao.upsert(e.copyWith(diseaseStatus: status, isReviewed: true));
    if (e.speciesId != null) {
      final inh = (await db.inhabitantDao.getFor(e.aquariumId)).where((i) => i.speciesId == e.speciesId).firstOrNull;
      if (inh != null) {
        await db.inhabitantDao.upsert(inh.copyWith(
          healthState: switch (status) {
            DiseaseStatus.active => HealthState.sick,
            DiseaseStatus.treating => HealthState.sick,
            DiseaseStatus.cured => HealthState.healthy,
          },
        ));
      }
    }
    if (status == DiseaseStatus.cured) {
      final scen = ref.read(scenarioProvider.notifier);
      scen.set(e.aquariumId, scen.of(e.aquariumId).copyWith(ich: false));
      for (final r in await db.advisorDao.getFor(e.aquariumId)) {
        if (r.ruleKey == 'disease_${e.diseaseFlag?.name}' && r.status != RecommendationStatus.resolved) {
          await db.advisorDao.upsert(r.copyWith(status: RecommendationStatus.resolved));
        }
      }
    }
    await ref.read(analysisServiceProvider).evaluate(e.aquariumId, push: false);
  }

  /// Ensures a treatment plan exists for a detection and returns its id.
  Future<String?> generateTreatmentPlan(String aquariumId, DiseaseFlag flag) async {
    final recs = await ref.read(analysisServiceProvider).evaluate(aquariumId, push: false);
    return recs.where((r) => r.ruleKey == 'disease_${flag.name}').firstOrNull?.id;
  }
}

final videoEventActionsProvider = Provider<VideoEventActions>(VideoEventActions.new);

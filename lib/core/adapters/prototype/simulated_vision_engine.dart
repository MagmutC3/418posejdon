import 'dart:math' as math;

import '../../database/seed_data.dart';
import '../../domain/models.dart';
import '../../ports/video_source_adapter.dart';
import '../../ports/vision_inference_engine.dart';

/// Scenario override flags controlled by the Demo & Simulation Panel.
class VisionScenarioState {
  const VisionScenarioState({
    this.injectedDisease = DiseaseFlag.none,
    this.injectedBehavior = BehaviorTag.normalSwimming,
    this.injectNewSpeciesAutoId = false,
  });

  final DiseaseFlag injectedDisease;
  final BehaviorTag injectedBehavior;
  final bool injectNewSpeciesAutoId;

  VisionScenarioState copyWith({
    DiseaseFlag? injectedDisease,
    BehaviorTag? injectedBehavior,
    bool? injectNewSpeciesAutoId,
  }) {
    return VisionScenarioState(
      injectedDisease: injectedDisease ?? this.injectedDisease,
      injectedBehavior: injectedBehavior ?? this.injectedBehavior,
      injectNewSpeciesAutoId:
          injectNewSpeciesAutoId ?? this.injectNewSpeciesAutoId,
    );
  }
}

/// Deterministic Phase 1 Vision Inference Engine capable of simulating smooth fish tracking,
/// species auto-identification, disease markers, and behavioral anomaly flags on live or simulated frames.
class SimulatedVisionEngine implements VisionInferenceEngine {
  SimulatedVisionEngine();

  final Map<String, VisionScenarioState> _scenariosByTank = {};

  @override
  String get engineId => 'simulated_vision_engine_v1';

  VisionScenarioState scenarioFor(String aquariumId) =>
      _scenariosByTank[aquariumId] ?? const VisionScenarioState();

  void updateScenario(String aquariumId, VisionScenarioState state) {
    _scenariosByTank[aquariumId] = state;
  }

  void resetAllScenarios() {
    _scenariosByTank.clear();
  }

  @override
  Future<VisionInferenceResult> analyzeFrame({
    required VideoFramePacket frame,
    required List<TankInhabitant> knownInhabitants,
    required Map<String, FishSpecies> speciesById,
  }) async {
    final scenario = scenarioFor(frame.aquariumId);
    final t = frame.frameIndex * 0.45;
    final detections = <VideoFrameDetection>[];

    // Pick up to 4 visible fish tracks from known inhabitants (prioritizing fish over snails/shrimp)
    final visibleInhabitants = knownInhabitants
        .where((i) => i.quantity > 0)
        .toList()
      ..sort((a, b) {
        final sa = speciesById[a.speciesId]?.category == SpeciesCategory.fish
            ? 0
            : 1;
        final sb = speciesById[b.speciesId]?.category == SpeciesCategory.fish
            ? 0
            : 1;
        return sa.compareTo(sb);
      });

    var trackCounter = 1;
    for (final inh in visibleInhabitants.take(4)) {
      final sp = speciesById[inh.speciesId];
      if (sp == null) continue;

      final phase = trackCounter * 1.45;
      final isGasping = scenario.injectedBehavior == BehaviorTag.surfaceGasping;
      final isFlashing = scenario.injectedBehavior == BehaviorTag.flashing ||
          (frame.aquariumId == SeedData.tankAmazonId && trackCounter == 1);

      final baseTop = switch (sp.swimmingZone) {
        SwimmingZone.top => 0.16,
        SwimmingZone.middle => 0.42,
        SwimmingZone.bottom => 0.68,
        SwimmingZone.all => 0.50,
      };

      final left =
          (0.12 + 0.56 * ((math.sin(t + phase) + 1) / 2)).clamp(0.06, 0.72);
      final top = isGasping
          ? (0.08 + 0.05 * math.sin(t * 2 + phase)).clamp(0.05, 0.22)
          : (baseTop + 0.09 * math.cos(t * 0.8 + phase)).clamp(0.08, 0.74);

      final width = (sp.maxLengthCm > 10 ? 0.23 : 0.17).clamp(0.14, 0.26);
      final height = (sp.maxLengthCm > 10 ? 0.22 : 0.13).clamp(0.11, 0.24);

      // Determine disease flag (either hospital tank seeded Ich or demo injected disease)
      DiseaseFlag disease = DiseaseFlag.none;
      double diseaseConf = 0.05;
      if (trackCounter == 1) {
        if (scenario.injectedDisease != DiseaseFlag.none) {
          disease = scenario.injectedDisease;
          diseaseConf = 0.89;
        } else if (frame.aquariumId == SeedData.tankHospitalId) {
          disease = DiseaseFlag.ich;
          diseaseConf = 0.88;
        }
      }

      BehaviorTag behavior = sp.minSchoolSize >= 6
          ? BehaviorTag.schooling
          : BehaviorTag.normalSwimming;
      double behaviorConf = 0.91;

      if (isGasping) {
        behavior = BehaviorTag.surfaceGasping;
        behaviorConf = 0.92;
      } else if (isFlashing && trackCounter == 1) {
        behavior = BehaviorTag.flashing;
        behaviorConf = 0.85;
      }

      detections.add(
        VideoFrameDetection(
          trackId: 'ID-${trackCounter.toString().padLeft(2, '0')}',
          normalizedRect: NormalizedRect(
            left: left,
            top: top,
            width: width,
            height: height,
          ),
          speciesId: sp.id,
          speciesNamePl: sp.polishName,
          speciesConfidence: (0.90 + (trackCounter % 3) * 0.02).clamp(0.86, 0.97),
          behaviorTag: behavior,
          behaviorConfidence: behaviorConf,
          diseaseFlag: disease,
          diseaseConfidence: diseaseConf,
        ),
      );
      trackCounter++;
    }

    // Optional Auto-Discovery track (Razbora Klinowa not yet in active tank)
    String? discoveredId;
    String? discoveredName;
    int discoveredCount = 0;

    if (scenario.injectNewSpeciesAutoId &&
        !knownInhabitants.any((i) => i.speciesId == 'razbora_klinowa')) {
      discoveredId = 'razbora_klinowa';
      discoveredName = 'Razbora Klinowa';
      discoveredCount = 6;
      detections.add(
        VideoFrameDetection(
          trackId: 'NEW-01',
          normalizedRect: NormalizedRect(
            left: (0.50 + 0.16 * math.cos(t)).clamp(0.1, 0.72),
            top: (0.34 + 0.06 * math.sin(t)).clamp(0.15, 0.65),
            width: 0.19,
            height: 0.13,
          ),
          speciesId: 'razbora_klinowa',
          speciesNamePl: 'Razbora Klinowa',
          speciesConfidence: 0.93,
          behaviorTag: BehaviorTag.schooling,
          behaviorConfidence: 0.90,
          diseaseFlag: DiseaseFlag.none,
          diseaseConfidence: 0.02,
        ),
      );
    }

    return VisionInferenceResult(
      aquariumId: frame.aquariumId,
      analyzedAt: frame.capturedAt,
      detections: detections,
      engineName: 'Symulator Wizji AI (Lokalny)',
      autoDiscoveredSpeciesId: discoveredId,
      autoDiscoveredSpeciesNamePl: discoveredName,
      autoDiscoveredCount: discoveredCount,
    );
  }
}

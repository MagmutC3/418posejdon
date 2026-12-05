import 'dart:math' as math;

import '../../domain/entities.dart';
import '../../domain/enums.dart';

/// Demo scenario toggles injected from "Tryb Demo i Symulacja".
class ScenarioFlags {
  const ScenarioFlags({this.ich = false, this.newSpecies = false, this.gasping = false});
  final bool ich;
  final bool newSpecies;
  final bool gasping;

  ScenarioFlags copyWith({bool? ich, bool? newSpecies, bool? gasping}) => ScenarioFlags(
        ich: ich ?? this.ich,
        newSpecies: newSpecies ?? this.newSpecies,
        gasping: gasping ?? this.gasping,
      );

  static const none = ScenarioFlags();
}

/// One stocked species as seen by the scene builder.
class SceneStock {
  const SceneStock(this.species, this.quantity, {this.healthState = HealthState.healthy, this.disease});
  final FishSpecies species;
  final int quantity;
  final HealthState healthState;

  /// Active disease of this species (from the event log), if any.
  final DiseaseFlag? disease;
}

class SceneFish {
  SceneFish({
    required this.trackId,
    required this.species,
    required this.width,
    required this.height,
    required this.speed,
    required this.phase,
    required this.phaseY,
    required this.baseY,
    required this.amplitudeX,
    required this.amplitudeY,
    required this.centerX,
    required this.defaultTag,
    this.disease = DiseaseFlag.none,
    this.diseaseConfidence = 0,
    this.isNewSpecies = false,
    this.gasping = false,
  });

  final int trackId;
  final FishSpecies species;
  final double width;
  final double height;
  final double speed;
  final double phase;
  final double phaseY;
  final double baseY;
  final double amplitudeX;
  final double amplitudeY;
  final double centerX;
  final BehaviorTag defaultTag;
  final DiseaseFlag disease;
  final double diseaseConfidence;
  final bool isNewSpecies;
  final bool gasping;
}

class SceneFishPose {
  const SceneFishPose({
    required this.fish,
    required this.cx,
    required this.cy,
    required this.facingRight,
    required this.behavior,
    required this.behaviorConfidence,
    required this.speciesConfidence,
  });

  final SceneFish fish;
  final double cx;
  final double cy;
  final bool facingRight;
  final BehaviorTag behavior;
  final double behaviorConfidence;
  final double speciesConfidence;

  NormalizedRect get rect => NormalizedRect(
        (cx - fish.width / 2).clamp(0.0, 1.0 - fish.width),
        (cy - fish.height / 2).clamp(0.0, 1.0 - fish.height),
        fish.width,
        fish.height,
      );

  VideoFrameDetection toDetection() => VideoFrameDetection(
        trackId: fish.trackId,
        normalizedRect: rect,
        speciesId: fish.species.id,
        speciesNamePl: fish.species.polishName,
        speciesConfidence: speciesConfidence,
        behaviorTag: behavior,
        behaviorConfidence: behaviorConfidence,
        diseaseFlag: fish.disease,
        diseaseConfidence: fish.diseaseConfidence,
      );
}

/// Deterministic simulated aquarium scene. Shared by the animated canvas (so
/// the fish you see and the boxes the "AI" draws line up perfectly) and by the
/// `SimulatedVisionEngine`.
class SimulatedScene {
  SimulatedScene._(this.aquariumId, this.fish);

  final String aquariumId;
  final List<SceneFish> fish;

  /// Species auto-added by the "new fish on camera" scenario.
  static const newSpeciesId = 'sp_harlequin';

  factory SimulatedScene.build({
    required String aquariumId,
    required List<SceneStock> stock,
    required ScenarioFlags flags,
    FishSpecies? newSpecies,
  }) {
    final list = <SceneFish>[];
    var track = 1;
    var ichAssigned = false;

    final entries = [...stock];
    if (flags.newSpecies && newSpecies != null && !stock.any((s) => s.species.id == newSpecies.id)) {
      entries.add(SceneStock(newSpecies, 6));
    }

    for (final e in entries) {
      final s = e.species;
      final rnd = math.Random(_hash('$aquariumId/${s.id}'));
      final isShrimp = s.category == SpeciesCategory.shrimp;
      final isSnail = s.category == SpeciesCategory.snail || s.category == SpeciesCategory.coral;
      final cap = isSnail ? 2 : (isShrimp ? 4 : 6);
      final visible = math.min(e.quantity, cap);
      final groupPhase = rnd.nextDouble() * math.pi * 2;
      final groupSpeed = isSnail ? 0.015 : (isShrimp ? 0.08 : 0.16 + rnd.nextDouble() * 0.18);
      final isNew = flags.newSpecies && newSpecies != null && s.id == newSpecies.id && !stock.any((x) => x.species.id == s.id);

      for (var k = 0; k < visible; k++) {
        final w = isSnail ? 0.04 : (isShrimp ? 0.045 : (0.04 + s.maxLengthCm * 0.008).clamp(0.05, 0.2));
        final h = isSnail ? w * 0.8 : (isShrimp ? w * 0.5 : w * (s.id == 'sp_angelfish' ? 1.1 : 0.45));
        final (yMin, yMax) = switch (s.swimmingZone) {
          SwimmingZone.top => (0.1, 0.3),
          SwimmingZone.middle => (0.3, 0.62),
          SwimmingZone.bottom => isShrimp || isSnail ? (0.86, 0.9) : (0.74, 0.84),
          SwimmingZone.all => (0.2, 0.8),
        };
        final schooling = s.isSchooling && !isShrimp;
        var disease = DiseaseFlag.none;
        var diseaseConf = 0.0;
        if (e.disease != null && e.disease != DiseaseFlag.none && k < 2) {
          disease = e.disease!;
          diseaseConf = k == 0 ? 0.87 : 0.74;
        } else if (flags.ich && !ichAssigned && s.category == SpeciesCategory.fish && !isNew) {
          disease = DiseaseFlag.ich;
          diseaseConf = 0.89;
          ichAssigned = true;
        }
        final gasping = flags.gasping && s.category == SpeciesCategory.fish && (k % 4 != 3);
        list.add(SceneFish(
          trackId: track++,
          species: s,
          width: w.toDouble(),
          height: h.toDouble(),
          speed: schooling ? groupSpeed : groupSpeed * (0.7 + rnd.nextDouble() * 0.6),
          phase: schooling ? groupPhase + k * 0.12 : rnd.nextDouble() * math.pi * 2,
          phaseY: rnd.nextDouble() * math.pi * 2,
          baseY: yMin + (yMax - yMin) * (schooling ? 0.5 + (k % 3 - 1) * 0.25 : rnd.nextDouble()),
          amplitudeX: isSnail ? 0.08 : (schooling ? 0.36 : 0.3 + rnd.nextDouble() * 0.1),
          amplitudeY: isSnail || isShrimp ? 0.005 : (yMax - yMin) * 0.3,
          centerX: isSnail ? 0.15 + rnd.nextDouble() * 0.7 : 0.5 + (schooling ? (k % 4) * 0.025 : 0),
          defaultTag: schooling
              ? BehaviorTag.schooling
              : (s.swimmingZone == SwimmingZone.bottom ? BehaviorTag.feeding : BehaviorTag.normalSwimming),
          disease: disease,
          diseaseConfidence: diseaseConf,
          isNewSpecies: isNew,
          gasping: gasping,
        ));
      }
    }
    return SimulatedScene._(aquariumId, list);
  }

  List<SceneFishPose> posesAt(double t) => [for (final f in fish) _pose(f, t)];

  SceneFishPose _pose(SceneFish f, double t) {
    final arg = f.speed * t + f.phase;
    var cx = f.centerX + f.amplitudeX * math.sin(arg);
    var cy = f.baseY + f.amplitudeY * math.sin(0.7 * arg + f.phaseY);
    final facingRight = math.cos(arg) >= 0;
    var behavior = f.defaultTag;
    var bConf = 0.78 + 0.15 * _noise(f.trackId, t * 0.2);

    if (f.gasping) {
      cy = 0.07 + 0.02 * math.sin(t * 2 + f.trackId);
      behavior = BehaviorTag.surfaceGasping;
      bConf = 0.88 + 0.08 * _noise(f.trackId, t);
    } else if (f.disease == DiseaseFlag.ich || f.disease == DiseaseFlag.velvet) {
      // Flashing: periodic dives towards the substrate.
      final cycle = (t * 0.35 + f.trackId) % 6;
      if (cycle < 1.4) {
        cy = 0.8;
        behavior = BehaviorTag.flashing;
        bConf = 0.8;
      }
    } else if (f.disease != DiseaseFlag.none) {
      behavior = BehaviorTag.lethargy;
      cx = f.centerX + f.amplitudeX * 0.3 * math.sin(arg * 0.3);
    } else if (f.species.id == 'sp_bristlenose' && math.sin(t * 0.05 + f.phase) > 0.4) {
      behavior = BehaviorTag.hiding;
    }
    cx = cx.clamp(f.width / 2, 1 - f.width / 2);
    cy = cy.clamp(f.height / 2 + 0.02, 0.93 - f.height / 2);
    final sConf = (0.84 + 0.13 * _noise(f.trackId * 7, 0) + 0.02 * math.sin(t * 0.5 + f.trackId)).clamp(0.5, 0.99);
    return SceneFishPose(
      fish: f,
      cx: cx,
      cy: cy,
      facingRight: facingRight,
      behavior: behavior,
      behaviorConfidence: bConf.clamp(0.5, 0.99).toDouble(),
      speciesConfidence: sConf.toDouble(),
    );
  }

  static double _noise(int seed, double t) {
    final v = math.sin(seed * 12.9898 + t * 78.233) * 43758.5453;
    return v - v.floorToDouble();
  }

  static int _hash(String s) {
    var h = 0;
    for (final c in s.codeUnits) {
      h = (h * 31 + c) & 0x7fffffff;
    }
    return h;
  }
}

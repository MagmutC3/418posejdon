import 'dart:math' as math;

import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../water_parameters/domain/threshold_calculator.dart';
import '../../water_parameters/domain/water_safety_analyzer.dart';

class HealthBreakdown {
  const HealthBreakdown({
    required this.water,
    required this.behavior,
    required this.video,
    required this.sensors,
    required this.total,
  });

  final int water;
  final int behavior;
  final int video;
  final int sensors;
  final int total;

  Severity get severity => total >= 80 ? Severity.info : (total >= 60 ? Severity.warning : Severity.critical);
}

/// Weighted Tank Health Score (0–100): water 40%, behavior 20%,
/// video health 25%, sensors 15%.
class HealthScoreEngine {
  const HealthScoreEngine._();

  static const paramWarningPenalty = 15;
  static const paramCriticalPenalty = 45;

  static HealthBreakdown compute({
    required Aquarium aquarium,
    required WaterReading? latest,
    required ThresholdSet thresholds,
    required BehaviorSnapshot? behavior,
    required List<VideoEventLog> recentEvents,
    required List<TankInhabitant> inhabitants,
    required List<SensorDevice> sensors,
    required DateTime now,
  }) {
    // Water.
    var water = 100;
    if (latest == null) {
      water = 70;
    } else {
      for (final p in ThresholdCalculator.visibleParams(aquarium)) {
        final st = WaterSafetyAnalyzer.evaluate(p, latest.valueOf(p), thresholds[p], marine: aquarium.isMarine);
        if (st == ParamStatus.warning) water -= paramWarningPenalty;
        if (st == ParamStatus.critical) water -= paramCriticalPenalty;
      }
    }

    // Behavior.
    final behaviorScore = behavior == null ? 90 : (100 - behavior.anomalyScore * 0.9).round();

    // Video health.
    var video = 100;
    final weekAgo = now.subtract(const Duration(days: 7));
    final dayAgo = now.subtract(const Duration(hours: 24));
    for (final e in recentEvents) {
      if (e.eventType == VideoEventType.diseaseSuspected && e.timestamp.isAfter(weekAgo)) {
        switch (e.diseaseStatus ?? DiseaseStatus.active) {
          case DiseaseStatus.active:
            video -= e.severity == Severity.critical ? 45 : 25;
          case DiseaseStatus.treating:
            video -= 30;
          case DiseaseStatus.cured:
            break;
        }
      } else if (e.eventType == VideoEventType.behaviorAnomaly && e.timestamp.isAfter(dayAgo) && !e.isReviewed) {
        video -= e.severity == Severity.critical ? 30 : 15;
      }
    }
    video -= 10 * inhabitants.where((i) => i.healthState == HealthState.sick).length;

    // Sensors.
    var sensorScore = sensors.isEmpty ? 80 : 100;
    for (final s in sensors) {
      switch (s.status) {
        case SensorStatus.offline:
          sensorScore -= 30;
        case SensorStatus.needsCalibration:
          sensorScore -= 12;
        case SensorStatus.lowBattery:
          sensorScore -= 8;
        case SensorStatus.online:
          if (s.nextCalibrationDue != null && s.nextCalibrationDue!.isBefore(now)) sensorScore -= 12;
      }
    }

    int clamp(num v) => math.max(0, math.min(100, v.round()));
    final w = clamp(water), b = clamp(behaviorScore), v = clamp(video), s = clamp(sensorScore);
    final total = clamp(w * 0.40 + b * 0.20 + v * 0.25 + s * 0.15);
    return HealthBreakdown(water: w, behavior: b, video: v, sensors: s, total: total);
  }
}

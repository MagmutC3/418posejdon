import 'models.dart';
import 'water_analyzer.dart';

class TankHealthScore {
  const TankHealthScore({
    required this.overallScore,
    required this.waterScore,
    required this.behaviorScore,
    required this.videoHealthScore,
    required this.sensorScore,
    required this.statusPl,
    required this.severity,
  });

  final int overallScore;
  final int waterScore;
  final int behaviorScore;
  final int videoHealthScore;
  final int sensorScore;
  final String statusPl;
  final AlertSeverity severity;
}

/// Deterministic Tank Health Score engine combining water, behavior, video disease, and sensor signals.
abstract final class TankHealthScoreEngine {
  static TankHealthScore compute({
    required Aquarium aquarium,
    WaterReading? latestWater,
    WaterReading? previousWater,
    required DynamicWaterThresholds thresholds,
    BehaviorSnapshot? latestBehavior,
    required List<VideoEventLog> recentVideoEvents,
    required List<SensorDevice> sensors,
  }) {
    // 1. Water Score (weight 40%)
    int waterScore = 95;
    if (latestWater != null) {
      final evals = WaterSafetyAnalyzer.evaluateReading(
        aquarium: aquarium,
        latest: latestWater,
        previous: previousWater,
        thresholds: thresholds,
      );
      waterScore = 100;
      for (final e in evals) {
        if (e.status == ParameterStatus.critical) {
          waterScore -= (e.key == 'nh3MgL' || e.key == 'no2MgL') ? 45 : 22;
        } else if (e.status == ParameterStatus.warning) {
          waterScore -= 12;
        }
      }
      waterScore = waterScore.clamp(5, 100);
    }

    // 2. Behavior Score (weight 25%)
    int behaviorScore = 96;
    if (latestBehavior != null) {
      behaviorScore = (100 - latestBehavior.anomalyScore).round();
      if (latestBehavior.surfaceTimePct > 30) behaviorScore -= 25;
      if (latestBehavior.flashingEventsCount >= 3) behaviorScore -= 15;
      if (latestBehavior.aggressionEventsCount >= 2) behaviorScore -= 10;
      behaviorScore = behaviorScore.clamp(10, 100);
    }

    // 3. Video Disease Health Score (weight 25%)
    int videoHealthScore = 98;
    final cutoff = DateTime.now().subtract(const Duration(hours: 72));
    final recentDiseases = recentVideoEvents.where(
      (e) =>
          e.eventType == VideoEventType.diseaseSuspected &&
          e.timestamp.isAfter(cutoff),
    );
    for (final d in recentDiseases) {
      videoHealthScore -= d.severity == AlertSeverity.critical ? 42 : 22;
    }
    videoHealthScore = videoHealthScore.clamp(15, 100);

    // 4. Sensor Score (weight 10%)
    int sensorScore = 100;
    if (sensors.isEmpty) {
      sensorScore = 70;
    } else {
      for (final s in sensors) {
        switch (s.status) {
          case SensorStatus.offline:
            sensorScore -= 25;
          case SensorStatus.needsCalibration:
            sensorScore -= 12;
          case SensorStatus.lowBattery:
            sensorScore -= 8;
          case SensorStatus.online:
            break;
        }
      }
      sensorScore = sensorScore.clamp(20, 100);
    }

    var overall = (waterScore * 0.40 +
            behaviorScore * 0.25 +
            videoHealthScore * 0.25 +
            sensorScore * 0.10)
        .round()
        .clamp(0, 100);

    // Hard safety cap if critical toxin or active severe disease exists
    if (latestWater != null &&
        (latestWater.nh3MgL >= 0.25 || latestWater.no2MgL >= 0.2)) {
      overall = overall.clamp(0, 48);
    }

    final AlertSeverity severity;
    final String statusPl;
    if (overall >= 82) {
      severity = AlertSeverity.info;
      statusPl = 'W normie';
    } else if (overall >= 60) {
      severity = AlertSeverity.warning;
      statusPl = 'Wymaga uwagi';
    } else {
      severity = AlertSeverity.critical;
      statusPl = 'Alarm krytyczny';
    }

    return TankHealthScore(
      overallScore: overall,
      waterScore: waterScore,
      behaviorScore: behaviorScore,
      videoHealthScore: videoHealthScore,
      sensorScore: sensorScore,
      statusPl: statusPl,
      severity: severity,
    );
  }
}

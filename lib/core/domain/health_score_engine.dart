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
    this.isDataIncompleteOrUnmonitored = false,
    this.monitoringSummaryPl = 'Monitoring aktywny',
    this.deviceOutages = const [],
  });

  final int overallScore;
  final int waterScore;
  final int behaviorScore;
  final int videoHealthScore;
  final int sensorScore;
  final String statusPl;
  final AlertSeverity severity;
  final bool isDataIncompleteOrUnmonitored;
  final String monitoringSummaryPl;
  final List<DeviceOutageItem> deviceOutages;

  bool get hasDeviceOutage => deviceOutages.isNotEmpty;
}

/// Deterministic Tank Health Score engine with honest monitoring/freshness limits
/// (Stories 1, 5, 6: never implies an unmonitored or stale tank is healthy; separates device outages from tank health).
abstract final class TankHealthScoreEngine {
  static List<DeviceOutageItem> detectDeviceOutages({
    required Aquarium aquarium,
    required List<SensorDevice> sensors,
    Set<String> acknowledgedDeviceIds = const {},
    DateTime? now,
  }) {
    final clock = now ?? DateTime.now();
    final outages = <DeviceOutageItem>[];

    for (final s in sensors) {
      final staleMinutes = clock.difference(s.lastUpdatedAt).inMinutes;
      if (s.status == SensorStatus.offline) {
        outages.add(
          DeviceOutageItem(
            deviceId: s.id,
            aquariumId: aquarium.id,
            aquariumName: aquarium.name,
            deviceNamePl: s.namePl,
            lastReceivedAt: s.lastUpdatedAt,
            reasonPl: 'Urządzenie rozłączone (Offline) — brak bieżących danych.',
            isAcknowledged: acknowledgedDeviceIds.contains(s.id),
          ),
        );
      } else if (staleMinutes >= 15) {
        outages.add(
          DeviceOutageItem(
            deviceId: s.id,
            aquariumId: aquarium.id,
            aquariumName: aquarium.name,
            deviceNamePl: s.namePl,
            lastReceivedAt: s.lastUpdatedAt,
            reasonPl:
                'Dane przestarzałe (ostatni sygnał $staleMinutes min temu).',
            isAcknowledged: acknowledgedDeviceIds.contains(s.id),
          ),
        );
      }
    }

    if (!aquarium.is24x7MonitoringEnabled) {
      outages.add(
        DeviceOutageItem(
          deviceId: 'cam_disabled_${aquarium.id}',
          aquariumId: aquarium.id,
          aquariumName: aquarium.name,
          deviceNamePl: 'Monitoring wideo 24/7',
          lastReceivedAt: aquarium.createdAt,
          reasonPl:
              'Monitoring kamery jest wyłączony — brak alertów nie oznacza braku problemów.',
          isAcknowledged:
              acknowledgedDeviceIds.contains('cam_disabled_${aquarium.id}'),
        ),
      );
    }

    return outages;
  }

  static TankHealthScore compute({
    required Aquarium aquarium,
    WaterReading? latestWater,
    WaterReading? previousWater,
    required DynamicWaterThresholds thresholds,
    BehaviorSnapshot? latestBehavior,
    required List<VideoEventLog> recentVideoEvents,
    required List<SensorDevice> sensors,
    Set<String> acknowledgedDeviceIds = const {},
    DateTime? now,
  }) {
    final clock = now ?? DateTime.now();
    final outages = detectDeviceOutages(
      aquarium: aquarium,
      sensors: sensors,
      acknowledgedDeviceIds: acknowledgedDeviceIds,
      now: clock,
    );

    final waterStale = latestWater == null ||
        clock.difference(latestWater.recordedAt) >
            (latestWater.source == ReadingSource.sensor
                ? const Duration(hours: 6)
                : const Duration(hours: 72));

    final incomplete =
        latestWater == null || !aquarium.is24x7MonitoringEnabled || waterStale;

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
    } else {
      waterScore = 50;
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
    final cutoff = clock.subtract(const Duration(hours: 72));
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
      sensorScore = 60;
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

    if (latestWater != null &&
        (latestWater.nh3MgL >= 0.25 || latestWater.no2MgL >= 0.2)) {
      overall = overall.clamp(0, 48);
    }

    final AlertSeverity severity;
    final String statusPl;
    if (overall < 60) {
      severity = AlertSeverity.critical;
      statusPl = 'Wymaga pilnej weryfikacji';
    } else if (incomplete) {
      severity = AlertSeverity.warning;
      statusPl = 'Niepełne / nieaktualne dane';
    } else if (overall >= 82) {
      severity = AlertSeverity.info;
      statusPl = 'W normie';
    } else {
      severity = AlertSeverity.warning;
      statusPl = 'Wymaga uwagi';
    }

    final String monitoringSummaryPl;
    if (outages.isNotEmpty) {
      monitoringSummaryPl =
          'Przerwa monitoringu (${outages.length} urz.) — brak alertów nie potwierdza zdrowia zbiornika';
    } else if (waterStale) {
      monitoringSummaryPl = 'Dane wody nieaktualne — wykonaj świeży pomiar';
    } else {
      monitoringSummaryPl = 'Monitoring aktywny • bieżące dane';
    }

    return TankHealthScore(
      overallScore: overall,
      waterScore: waterScore,
      behaviorScore: behaviorScore,
      videoHealthScore: videoHealthScore,
      sensorScore: sensorScore,
      statusPl: statusPl,
      severity: severity,
      isDataIncompleteOrUnmonitored: incomplete,
      monitoringSummaryPl: monitoringSummaryPl,
      deviceOutages: outages,
    );
  }
}

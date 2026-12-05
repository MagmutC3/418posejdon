import 'package:aquasense_ai/core/domain/entities.dart';
import 'package:aquasense_ai/core/domain/enums.dart';
import 'package:aquasense_ai/features/dashboard/domain/health_score_engine.dart';
import 'package:aquasense_ai/features/video_monitoring/domain/behavior_deviation_detector.dart';
import 'package:aquasense_ai/features/water_parameters/domain/threshold_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fixtures.dart';

SensorDevice sensor(SensorStatus status) => SensorDevice(
      id: 's_${status.name}',
      aquariumId: 'aq_test',
      namePl: 'Sonda',
      sensorType: SensorType.temperature,
      connectionMode: ConnectionMode.simulated,
      status: status,
      unit: '°C',
      lastUpdatedAt: fixedNow,
      nextCalibrationDue: fixedNow.add(const Duration(days: 30)),
    );

void main() {
  final a = tank();
  final thresholds = ThresholdCalculator.compute(tankType: a.tankType, co2Enabled: a.co2Enabled, species: const []);

  HealthBreakdown score({WaterReading? latest, BehaviorSnapshot? b, List<VideoEventLog> events = const [], List<SensorDevice>? sensors}) =>
      HealthScoreEngine.compute(
        aquarium: a,
        latest: latest ?? reading(),
        thresholds: thresholds,
        behavior: b ?? behavior(),
        recentEvents: events,
        inhabitants: const [],
        sensors: sensors ?? [sensor(SensorStatus.online)],
        now: fixedNow,
      );

  test('healthy tank scores above 85', () {
    final s = score();
    expect(s.total, greaterThan(85));
    expect(s.severity, Severity.info);
    expect(s.water, 100);
  });

  test('critical ammonia drops water score and total', () {
    final healthy = score();
    final spiked = score(latest: reading(nh3: 1.2));
    expect(spiked.water, 100 - HealthScoreEngine.paramCriticalPenalty);
    expect(spiked.total, lessThan(healthy.total - 15));
  });

  test('active high-confidence disease and offline sensor lower the score', () {
    final disease = VideoEventLog(
      id: 'e',
      aquariumId: 'aq_test',
      timestamp: fixedNow.subtract(const Duration(hours: 1)),
      eventType: VideoEventType.diseaseSuspected,
      severity: Severity.critical,
      titlePl: '',
      summaryPl: '',
      confidence: 0.9,
      isReviewed: false,
      diseaseFlag: DiseaseFlag.ich,
      diseaseStatus: DiseaseStatus.active,
    );
    final s = score(events: [disease], sensors: [sensor(SensorStatus.offline)]);
    expect(s.video, 55);
    expect(s.sensors, 70);
    expect(s.total, lessThan(85));
  });

  test('behavior detector flags surface gasping as critical', () {
    final assessment = BehaviorDeviationDetector.assess(behavior(surface: 42, anomaly: 78));
    expect(assessment.statuses[BehaviorSignal.surfaceGasping], ParamStatus.critical);
    expect(assessment.mood, BehaviorMood.stressed);
  });
}

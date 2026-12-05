import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';

enum BehaviorSignal { activity, surfaceGasping, flashing, hiding, aggression, schooling }

enum BehaviorMood { calm, active, stressed }

class BehaviorAssessment {
  const BehaviorAssessment({
    required this.statuses,
    required this.activityDeviationPct,
    required this.mood,
    required this.anomalyScore,
  });

  final Map<BehaviorSignal, ParamStatus> statuses;

  /// Activity relative to the 7-day baseline, e.g. -35 means 35% lower.
  final double activityDeviationPct;
  final BehaviorMood mood;
  final double anomalyScore;

  ParamStatus get worst {
    if (statuses.values.contains(ParamStatus.critical)) return ParamStatus.critical;
    if (statuses.values.contains(ParamStatus.warning)) return ParamStatus.warning;
    return statuses.isEmpty ? ParamStatus.unknown : ParamStatus.ok;
  }
}

/// Compares the latest behavior snapshot against the rolling baseline.
class BehaviorDeviationDetector {
  const BehaviorDeviationDetector._();

  static ParamStatus _band(double v, double warn, double crit) =>
      v >= crit ? ParamStatus.critical : (v >= warn ? ParamStatus.warning : ParamStatus.ok);

  static BehaviorAssessment assess(BehaviorSnapshot? s) {
    if (s == null) {
      return const BehaviorAssessment(statuses: {}, activityDeviationPct: 0, mood: BehaviorMood.calm, anomalyScore: 0);
    }
    final dev = s.baselineActivityIndex <= 0 ? 0.0 : (s.activityIndex - s.baselineActivityIndex) / s.baselineActivityIndex * 100;
    final statuses = <BehaviorSignal, ParamStatus>{
      BehaviorSignal.activity: _band(dev.abs(), 25, 45),
      BehaviorSignal.surfaceGasping: _band(s.surfaceTimePct, 8, 20),
      BehaviorSignal.flashing: _band(s.flashingEventsCount.toDouble(), 3, 7),
      BehaviorSignal.hiding: _band(s.hidingTimePct, 25, 45),
      BehaviorSignal.aggression: _band(s.aggressionEventsCount.toDouble(), 3, 7),
      BehaviorSignal.schooling: s.schoolingCohesion >= 60
          ? ParamStatus.ok
          : (s.schoolingCohesion >= 40 ? ParamStatus.warning : ParamStatus.critical),
    };
    final BehaviorMood mood;
    if (s.anomalyScore >= 40 || statuses.values.contains(ParamStatus.critical)) {
      mood = BehaviorMood.stressed;
    } else if (dev > 15) {
      mood = BehaviorMood.active;
    } else {
      mood = BehaviorMood.calm;
    }
    return BehaviorAssessment(statuses: statuses, activityDeviationPct: dev, mood: mood, anomalyScore: s.anomalyScore);
  }

  /// Anomaly score 0..100 derived from the raw behavior signals.
  static double anomalyScoreFor({
    required double activityIndex,
    required double baseline,
    required double surfaceTimePct,
    required double hidingTimePct,
    required int aggressionEvents,
    required int flashingEvents,
    required double schoolingCohesion,
  }) {
    final dev = baseline <= 0 ? 0 : ((activityIndex - baseline).abs() / baseline * 100);
    final score = dev * 0.4 +
        surfaceTimePct * 1.2 +
        (hidingTimePct > 20 ? (hidingTimePct - 20) * 0.8 : 0) +
        aggressionEvents * 3 +
        flashingEvents * 4 +
        (schoolingCohesion < 60 ? (60 - schoolingCohesion) * 0.5 : 0);
    return score.clamp(0, 100).toDouble();
  }
}

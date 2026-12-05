import 'dart:math' as math;

import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import 'threshold_calculator.dart';

class ParamEvaluation {
  const ParamEvaluation(this.param, this.value, this.range, this.status, this.trend);
  final WaterParam param;
  final double? value;
  final ParamRange range;
  final ParamStatus status;
  final Trend trend;
}

/// Evaluates readings against species-aware ranges and computes trends.
class WaterSafetyAnalyzer {
  const WaterSafetyAnalyzer._();

  static ParamStatus evaluate(WaterParam p, double? v, ParamRange r, {bool marine = false}) {
    if (v == null) return ParamStatus.unknown;
    if (_isCritical(p, v, r, marine)) return ParamStatus.critical;
    if (v < r.min - 1e-9 || v > r.max + 1e-9) {
      // O2 above max is never a problem; CO2 below min is not dangerous.
      if (p == WaterParam.o2 && v > r.max) return ParamStatus.ok;
      if (p == WaterParam.co2 && v < r.min) return ParamStatus.ok;
      return ParamStatus.warning;
    }
    return ParamStatus.ok;
  }

  static bool _isCritical(WaterParam p, double v, ParamRange r, bool marine) => switch (p) {
        WaterParam.temp => v < r.min - 3 || v > r.max + 3,
        WaterParam.ph => v < r.min - 1 || v > r.max + 1,
        WaterParam.nh3 => v >= 0.25,
        WaterParam.no2 => v >= 0.5,
        WaterParam.no3 => v >= (marine ? 40 : 80),
        WaterParam.o2 => v < 4,
        WaterParam.co2 => v > 40,
        WaterParam.salinity => marine && (v < 30 || v > 38),
        _ => false,
      };

  /// Trend of the most recent values (oldest first).
  static Trend trend(List<double> values, {double? rangeSpan}) {
    if (values.length < 4) return Trend.flat;
    final recent = values.sublist(values.length - 3);
    final previous = values.sublist(math.max(0, values.length - 12), values.length - 3);
    if (previous.isEmpty) return Trend.flat;
    final a = recent.reduce((x, y) => x + y) / recent.length;
    final b = previous.reduce((x, y) => x + y) / previous.length;
    final scale = math.max((rangeSpan ?? 0) * 0.05, b.abs() * 0.04);
    final tol = scale <= 0 ? 0.01 : scale;
    if (a - b > tol) return Trend.up;
    if (b - a > tol) return Trend.down;
    return Trend.flat;
  }

  static List<ParamEvaluation> evaluateAll({
    required Aquarium aquarium,
    required WaterReading? latest,
    required List<WaterReading> history,
    required ThresholdSet thresholds,
  }) {
    return [
      for (final p in ThresholdCalculator.visibleParams(aquarium))
        ParamEvaluation(
          p,
          latest?.valueOf(p),
          thresholds[p],
          evaluate(p, latest?.valueOf(p), thresholds[p], marine: aquarium.isMarine),
          trend(history.map((r) => r.valueOf(p)).whereType<double>().toList(), rangeSpan: thresholds[p].span),
        ),
    ];
  }

  static ParamStatus worst(Iterable<ParamStatus> list) {
    var w = ParamStatus.ok;
    for (final s in list) {
      if (s == ParamStatus.critical) return ParamStatus.critical;
      if (s == ParamStatus.warning) w = ParamStatus.warning;
    }
    return w;
  }
}

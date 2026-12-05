import 'dart:math' as math;

import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';

class ParamRange {
  const ParamRange(this.min, this.max);
  final double min;
  final double max;

  bool contains(double v) => v >= min && v <= max;
  double get span => (max - min).abs();

  @override
  String toString() => 'ParamRange($min, $max)';
}

/// Two inhabitants whose ideal ranges for [param] do not overlap.
class ParameterConflict {
  const ParameterConflict({
    required this.param,
    required this.lowSpecies,
    required this.highSpecies,
    required this.lowSpeciesMax,
    required this.highSpeciesMin,
  });

  final WaterParam param;

  /// Species whose maximum is the lowest of all inhabitants.
  final FishSpecies lowSpecies;

  /// Species whose minimum is the highest of all inhabitants.
  final FishSpecies highSpecies;
  final double lowSpeciesMax;
  final double highSpeciesMin;
}

class ThresholdSet {
  const ThresholdSet({required this.ranges, required this.conflicts, required this.speciesDerived});

  final Map<WaterParam, ParamRange> ranges;
  final List<ParameterConflict> conflicts;

  /// Parameters whose range was computed from the current inhabitants.
  final Set<WaterParam> speciesDerived;

  ParamRange operator [](WaterParam p) => ranges[p]!;
  bool hasConflict(WaterParam p) => conflicts.any((c) => c.param == p);
}

/// Computes species-aware safe zones: the intersection of the ideal ranges of
/// every species living in the tank, falling back to tank-type defaults.
class ThresholdCalculator {
  const ThresholdCalculator._();

  static const _speciesParams = [WaterParam.temp, WaterParam.ph, WaterParam.gh];

  static Map<WaterParam, ParamRange> defaultsFor(TankType type, {bool co2Enabled = false}) {
    if (type == TankType.marine) {
      return {
        WaterParam.temp: const ParamRange(24, 27),
        WaterParam.ph: const ParamRange(8.0, 8.4),
        WaterParam.nh3: const ParamRange(0, 0.01),
        WaterParam.no2: const ParamRange(0, 0.05),
        WaterParam.no3: const ParamRange(0, 10),
        WaterParam.gh: const ParamRange(0, 30),
        WaterParam.kh: const ParamRange(7, 11),
        WaterParam.tds: const ParamRange(0, 50000),
        WaterParam.salinity: const ParamRange(33, 35),
        WaterParam.o2: const ParamRange(6, 9),
        WaterParam.co2: const ParamRange(0, 10),
      };
    }
    final shrimp = type == TankType.shrimp;
    final biotope = type == TankType.biotope;
    final planted = type == TankType.planted;
    return {
      WaterParam.temp: shrimp ? const ParamRange(20, 26) : const ParamRange(22, 27),
      WaterParam.ph: biotope ? const ParamRange(5.5, 7.0) : const ParamRange(6.5, 7.5),
      WaterParam.nh3: const ParamRange(0, 0.02),
      WaterParam.no2: const ParamRange(0, 0.1),
      WaterParam.no3: shrimp ? const ParamRange(0, 20) : (planted ? const ParamRange(5, 25) : const ParamRange(0, 25)),
      WaterParam.gh: const ParamRange(4, 12),
      WaterParam.kh: shrimp ? const ParamRange(2, 6) : const ParamRange(2, 8),
      WaterParam.tds: shrimp ? const ParamRange(150, 250) : (biotope ? const ParamRange(30, 150) : const ParamRange(100, 350)),
      WaterParam.salinity: const ParamRange(0, 1),
      WaterParam.o2: const ParamRange(6, 12),
      WaterParam.co2: co2Enabled ? const ParamRange(15, 30) : const ParamRange(0, 15),
    };
  }

  static ThresholdSet compute({
    required TankType tankType,
    required bool co2Enabled,
    required List<FishSpecies> species,
  }) {
    final ranges = Map<WaterParam, ParamRange>.of(defaultsFor(tankType, co2Enabled: co2Enabled));
    final conflicts = <ParameterConflict>[];
    final derived = <WaterParam>{};
    final unique = {for (final s in species) s.id: s}.values.toList();
    if (unique.isEmpty) {
      return ThresholdSet(ranges: ranges, conflicts: conflicts, speciesDerived: derived);
    }

    for (final p in _speciesParams) {
      if (p == WaterParam.gh && tankType == TankType.marine) continue;
      FishSpecies? highMinSpecies;
      FishSpecies? lowMaxSpecies;
      var lo = -double.infinity;
      var hi = double.infinity;
      for (final s in unique) {
        final (sMin, sMax) = _rangeOf(s, p);
        if (sMin > lo) {
          lo = sMin;
          highMinSpecies = s;
        }
        if (sMax < hi) {
          hi = sMax;
          lowMaxSpecies = s;
        }
      }
      derived.add(p);
      if (lo <= hi) {
        ranges[p] = ParamRange(lo, hi);
      } else {
        // No common range: keep the "compromise band" between the two extremes
        // and report which species pull in opposite directions.
        ranges[p] = ParamRange(math.min(lo, hi), math.max(lo, hi));
        conflicts.add(ParameterConflict(
          param: p,
          lowSpecies: lowMaxSpecies!,
          highSpecies: highMinSpecies!,
          lowSpeciesMax: hi,
          highSpeciesMin: lo,
        ));
      }
    }
    return ThresholdSet(ranges: ranges, conflicts: conflicts, speciesDerived: derived);
  }

  static (double, double) _rangeOf(FishSpecies s, WaterParam p) => switch (p) {
        WaterParam.temp => (s.tempMinC, s.tempMaxC),
        WaterParam.ph => (s.phMin, s.phMax),
        WaterParam.gh => (s.ghMin, s.ghMax),
        _ => (-double.infinity, double.infinity),
      };

  /// Parameters shown in the UI for a tank.
  static List<WaterParam> visibleParams(Aquarium a) {
    if (a.isMarine) {
      return const [
        WaterParam.temp,
        WaterParam.salinity,
        WaterParam.ph,
        WaterParam.nh3,
        WaterParam.no2,
        WaterParam.no3,
        WaterParam.kh,
        WaterParam.o2,
      ];
    }
    return const [
      WaterParam.temp,
      WaterParam.ph,
      WaterParam.nh3,
      WaterParam.no2,
      WaterParam.no3,
      WaterParam.gh,
      WaterParam.kh,
      WaterParam.tds,
      WaterParam.o2,
      WaterParam.co2,
    ];
  }
}

import 'package:aquasense_ai/core/database/seed/species_catalog.dart';
import 'package:aquasense_ai/core/domain/enums.dart';
import 'package:aquasense_ai/features/water_parameters/domain/threshold_calculator.dart';
import 'package:aquasense_ai/features/water_parameters/domain/water_safety_analyzer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ThresholdCalculator', () {
    test('intersects the ideal ranges of all inhabitants', () {
      final set = ThresholdCalculator.compute(
        tankType: TankType.planted,
        co2Enabled: true,
        species: [
          kSpeciesById['sp_neon']!, // 20–26°C, pH 5.5–7.5, GH 1–10
          kSpeciesById['sp_panda_cory']!, // 20–25°C, pH 6.0–7.5, GH 2–12
          kSpeciesById['sp_betta']!, // 23–30°C, pH 6.0–8.0, GH 4–15
          kSpeciesById['sp_red_cherry']!, // 18–28°C, pH 6.5–8.0, GH 4–14
          kSpeciesById['sp_helmet_snail']!, // 22–28°C, pH 6.5–8.0, GH 6–15
        ],
      );
      expect(set[WaterParam.temp].min, 23);
      expect(set[WaterParam.temp].max, 25);
      expect(set[WaterParam.ph].min, 6.5);
      expect(set[WaterParam.ph].max, 7.5);
      expect(set[WaterParam.gh].min, 6);
      expect(set[WaterParam.gh].max, 10);
      expect(set.conflicts, isEmpty);
      expect(set.speciesDerived, containsAll([WaterParam.temp, WaterParam.ph, WaterParam.gh]));
      // CO₂-enabled tanks get a CO₂ target band.
      expect(set[WaterParam.co2].min, 15);
    });

    test('reports conflicting species when ranges do not overlap', () {
      final set = ThresholdCalculator.compute(
        tankType: TankType.freshwater,
        co2Enabled: false,
        species: [kSpeciesById['sp_white_cloud']!, kSpeciesById['sp_ram']!],
      );
      final conflict = set.conflicts.firstWhere((c) => c.param == WaterParam.temp);
      expect(conflict.lowSpecies.id, 'sp_white_cloud');
      expect(conflict.highSpecies.id, 'sp_ram');
      expect(conflict.lowSpeciesMax, 22);
      expect(conflict.highSpeciesMin, 26);
    });

    test('falls back to tank-type defaults for an empty tank', () {
      final set = ThresholdCalculator.compute(tankType: TankType.marine, co2Enabled: false, species: const []);
      expect(set[WaterParam.ph].min, 8.0);
      expect(set[WaterParam.salinity].min, 33);
      expect(set.speciesDerived, isEmpty);
    });

    test('adding a species narrows the safe zone', () {
      final before = ThresholdCalculator.compute(tankType: TankType.planted, co2Enabled: false, species: [kSpeciesById['sp_neon']!]);
      final after = ThresholdCalculator.compute(
        tankType: TankType.planted,
        co2Enabled: false,
        species: [kSpeciesById['sp_neon']!, kSpeciesById['sp_harlequin']!],
      );
      expect(after[WaterParam.temp].min, greaterThan(before[WaterParam.temp].min));
    });
  });

  group('WaterSafetyAnalyzer', () {
    const nh3 = ParamRange(0, 0.02);
    test('classifies ammonia levels', () {
      expect(WaterSafetyAnalyzer.evaluate(WaterParam.nh3, 0.0, nh3), ParamStatus.ok);
      expect(WaterSafetyAnalyzer.evaluate(WaterParam.nh3, 0.1, nh3), ParamStatus.warning);
      expect(WaterSafetyAnalyzer.evaluate(WaterParam.nh3, 1.2, nh3), ParamStatus.critical);
      expect(WaterSafetyAnalyzer.evaluate(WaterParam.nh3, null, nh3), ParamStatus.unknown);
    });

    test('high oxygen is never a problem', () {
      expect(WaterSafetyAnalyzer.evaluate(WaterParam.o2, 14, const ParamRange(6, 12)), ParamStatus.ok);
      expect(WaterSafetyAnalyzer.evaluate(WaterParam.o2, 3.5, const ParamRange(6, 12)), ParamStatus.critical);
    });

    test('detects trends', () {
      expect(WaterSafetyAnalyzer.trend([10, 10, 10, 10, 10, 14, 15, 16], rangeSpan: 25), Trend.up);
      expect(WaterSafetyAnalyzer.trend([7.0, 7.0, 7.0, 7.0, 7.0, 7.0], rangeSpan: 1), Trend.flat);
      expect(WaterSafetyAnalyzer.trend([30, 30, 30, 30, 20, 19, 18], rangeSpan: 25), Trend.down);
    });
  });
}

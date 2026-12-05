import 'package:aquasense_ai/core/database/seed_data.dart';
import 'package:aquasense_ai/core/domain/advisor_engine.dart';
import 'package:aquasense_ai/core/domain/health_score_engine.dart';
import 'package:aquasense_ai/core/domain/models.dart';
import 'package:aquasense_ai/core/domain/stocking_calculator.dart';
import 'package:aquasense_ai/core/domain/water_analyzer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 12, 4, 12, 0);
  final catalog = SeedData.buildSpeciesCatalog();
  final speciesById = {for (final s in catalog) s.id: s};
  final tanks = SeedData.buildStarterAquariums(now);
  final plantedTank = tanks.first; // 120L planted

  group('StockingCalculator', () {
    test('detects schooling warning, shrimp-predator conflict, and fin-nipping',
        () {
      final inhabitants = [
        TankInhabitant(
          id: 'i1',
          aquariumId: plantedTank.id,
          speciesId: 'neon_innesa',
          quantity: 3, // below minSchoolSize 8
          addedAt: now,
          discoverySource: DiscoverySource.manual,
          healthState: InhabitantHealthState.healthy,
        ),
        TankInhabitant(
          id: 'i2',
          aquariumId: plantedTank.id,
          speciesId: 'skalar_zaglowiec', // predator for shrimp & needs 180L
          quantity: 2,
          addedAt: now,
          discoverySource: DiscoverySource.manual,
          healthState: InhabitantHealthState.healthy,
        ),
        TankInhabitant(
          id: 'i3',
          aquariumId: plantedTank.id,
          speciesId: 'krewetka_red_cherry',
          quantity: 10,
          addedAt: now,
          discoverySource: DiscoverySource.manual,
          healthState: InhabitantHealthState.healthy,
        ),
        TankInhabitant(
          id: 'i4',
          aquariumId: plantedTank.id,
          speciesId: 'brzanka_sumatrzanska', // fin nipper vs skalar
          quantity: 8,
          addedAt: now,
          discoverySource: DiscoverySource.manual,
          healthState: InhabitantHealthState.healthy,
        ),
      ];

      final report = StockingCalculator.evaluate(
        aquarium: plantedTank,
        inhabitants: inhabitants,
        speciesById: speciesById,
      );

      expect(report.hasCriticalConflict, isTrue);
      expect(
        report.warnings.any((w) => w.titlePl.contains('Za mała ławica')),
        isTrue,
      );
      expect(
        report.warnings.any((w) => w.titlePl.contains('Ryzyko dla krewetek')),
        isTrue,
      );
      expect(
        report.warnings.any((w) => w.titlePl.contains('podgryza długie płetwy')),
        isTrue,
      );
      expect(
        report.warnings.any((w) => w.titlePl.contains('Za mały zbiornik')),
        isTrue,
      );
    });

    test('suggests compatible species without introducing critical conflicts',
        () {
      final inhabitants = SeedData.buildStarterInhabitants(now)
          .where((i) => i.aquariumId == plantedTank.id)
          .toList();
      final latestWater = SeedData.buildStarterWaterReadings(now)
          .where((r) => r.aquariumId == plantedTank.id)
          .last;

      final suggestions = StockingCalculator.suggestCompatibleSpecies(
        aquarium: plantedTank,
        currentInhabitants: inhabitants,
        catalog: catalog,
        latestWater: latestWater,
      );

      expect(suggestions, isNotEmpty);
      // Should never recommend marine fish or fin-nipping barbs for the Betta tank
      expect(
        suggestions.any((s) => s.species.waterType == WaterType.marine),
        isFalse,
      );
      expect(
        suggestions.any((s) => s.species.id == 'brzanka_sumatrzanska'),
        isFalse,
      );
    });
  });

  group('WaterSafetyAnalyzer (Dynamic Species-Aware Thresholds)', () {
    test('calculates intersection of species ranges accurately', () {
      // Neon Innesa: 20-25C, pH 5.5-7.2; Bojownik: 24-28C, pH 6.0-7.5
      // Intersection: 24-25C, pH 6.0-7.2
      final inhabitants = [
        TankInhabitant(
          id: 'i1',
          aquariumId: plantedTank.id,
          speciesId: 'neon_innesa',
          quantity: 10,
          addedAt: now,
          discoverySource: DiscoverySource.manual,
          healthState: InhabitantHealthState.healthy,
        ),
        TankInhabitant(
          id: 'i2',
          aquariumId: plantedTank.id,
          speciesId: 'bojownik_wspanialy',
          quantity: 1,
          addedAt: now,
          discoverySource: DiscoverySource.manual,
          healthState: InhabitantHealthState.healthy,
        ),
      ];

      final thresholds = WaterSafetyAnalyzer.calculateDynamicThresholds(
        aquarium: plantedTank,
        inhabitants: inhabitants,
        speciesById: speciesById,
      );

      expect(thresholds.tempC.min, 24.0);
      expect(thresholds.tempC.max, 25.0);
      expect(thresholds.ph.min, 6.0);
      expect(thresholds.ph.max, 7.2);
      expect(thresholds.speciesConflictsPl, isEmpty);
    });

    test('flags conflict when incompatible species share a tank', () {
      // Danio pręgowane (max 25C) + Pielęgniczka Ramireza (min 25C ok)
      // Better: Neon Czerwony (pH 5.0-7.0) + Błazenek (pH 8.0-8.4)
      final inhabitants = [
        TankInhabitant(
          id: 'i1',
          aquariumId: plantedTank.id,
          speciesId: 'neon_czerwony',
          quantity: 8,
          addedAt: now,
          discoverySource: DiscoverySource.manual,
          healthState: InhabitantHealthState.healthy,
        ),
        TankInhabitant(
          id: 'i2',
          aquariumId: plantedTank.id,
          speciesId: 'blazenek_okoniowy',
          quantity: 2,
          addedAt: now,
          discoverySource: DiscoverySource.manual,
          healthState: InhabitantHealthState.healthy,
        ),
      ];

      final thresholds = WaterSafetyAnalyzer.calculateDynamicThresholds(
        aquarium: plantedTank,
        inhabitants: inhabitants,
        speciesById: speciesById,
      );

      expect(thresholds.ph.hasConflict, isTrue);
      expect(thresholds.speciesConflictsPl, isNotEmpty);
    });
  });

  group('CorrelatedAdvisorEngine', () {
    test('calculates exact water-change liters on NH3 spike', () {
      final spike = WaterReading(
        id: 'w1',
        aquariumId: plantedTank.id, // 120L
        recordedAt: now,
        source: ReadingSource.sensor,
        tempC: 24.5,
        ph: 6.8,
        nh3MgL: 1.2, // >= 0.8 => 50% change = 60L
        no2MgL: 0.3,
        no3MgL: 18.0,
        ghDgh: 7.0,
        khDkh: 4.0,
        tdsPpm: 230,
        dissolvedO2MgL: 5.8,
      );

      final rec = CorrelatedAdvisorEngine.buildNitrogenEmergencyPlan(
        id: 'rec_1',
        aquarium: plantedTank,
        reading: spike,
      );

      expect(rec.severity, AlertSeverity.critical);
      expect(rec.suggestedWaterChangePct, 50.0);
      expect(rec.suggestedWaterChangeLiters, 60.0);
      expect(rec.steps.first.instructionPl, contains('powtórz test'));
      expect(
        rec.steps.any((s) => s.instructionPl.contains('60 L')),
        isTrue,
      );
    });

    test('includes copper/malachite safety warning and non-prescriptive vet advice when shrimp exist in tank',
        () {
      final inhabitants = SeedData.buildStarterInhabitants(now)
          .where((i) => i.aquariumId == plantedTank.id)
          .toList(); // includes Red Cherry shrimp & Helmet snails

      final rec = CorrelatedAdvisorEngine.buildDiseaseTreatmentPlan(
        id: 'rec_ich',
        aquarium: plantedTank,
        disease: DiseaseFlag.ich,
        confidence: 0.89,
        inhabitants: inhabitants,
        speciesById: speciesById,
      );

      expect(rec.severity, AlertSeverity.critical);
      expect(
        rec.safetyWarningsPl.any(
          (w) => w.contains('miedź') && w.contains('krewetki'),
        ),
        isTrue,
      );
      expect(
        rec.safetyWarningsPl.any(
          (w) => w.contains('nie przepisuje leków'),
        ),
        isTrue,
      );
      expect(
        rec.steps.any((s) => s.instructionPl.contains('weterynarii')),
        isTrue,
      );
      expect(rec.suggestedWaterChangeLiters, 36.0); // 30% of 120L
    });

    test('refines recommendation dynamically when user answers context Q&A', () {
      final spike = WaterReading(
        id: 'w2',
        aquariumId: plantedTank.id,
        recordedAt: now,
        source: ReadingSource.manual,
        tempC: 24.5,
        ph: 7.0,
        nh3MgL: 0.5,
        no2MgL: 0.1,
        no3MgL: 12,
        ghDgh: 7,
        khDkh: 4,
        tdsPpm: 220,
        dissolvedO2MgL: 7.2,
      );
      final rec = CorrelatedAdvisorEngine.buildNitrogenEmergencyPlan(
        id: 'rec_2',
        aquarium: plantedTank,
        reading: spike,
      );

      final refined = CorrelatedAdvisorEngine.applyContextAnswer(
        recommendation: rec,
        questionId: 'q_n_1',
        selectedOptionPl: 'Tak',
      );

      expect(refined.steps.length, greaterThan(rec.steps.length));
      expect(refined.rootCauseExplanationPl, contains('chlorowanej kranówce'));
    });
  });

  group('TankHealthScoreEngine', () {
    test('scores healthy seeded tank high and ammonia-spiked tank critical',
        () {
      final inhabitants = SeedData.buildStarterInhabitants(now)
          .where((i) => i.aquariumId == plantedTank.id)
          .toList();
      final readings = SeedData.buildStarterWaterReadings(now)
          .where((r) => r.aquariumId == plantedTank.id)
          .toList();
      final sensors = SeedData.buildStarterSensors(now)
          .where((s) => s.aquariumId == plantedTank.id)
          .toList();
      final behaviors = SeedData.buildStarterBehaviors(now)
          .where((b) => b.aquariumId == plantedTank.id)
          .toList();
      final thresholds = WaterSafetyAnalyzer.calculateDynamicThresholds(
        aquarium: plantedTank,
        inhabitants: inhabitants,
        speciesById: speciesById,
      );

      final healthyScore = TankHealthScoreEngine.compute(
        aquarium: plantedTank,
        latestWater: readings.last,
        previousWater: readings[readings.length - 2],
        thresholds: thresholds,
        latestBehavior: behaviors.last,
        recentVideoEvents: const [],
        sensors: sensors,
        now: now,
      );

      expect(healthyScore.overallScore, greaterThanOrEqualTo(85));
      expect(healthyScore.statusPl, 'W normie');

      final spikedScore = TankHealthScoreEngine.compute(
        aquarium: plantedTank,
        latestWater: readings.last.copyWith(nh3MgL: 1.2, no2MgL: 0.4),
        previousWater: readings.last,
        thresholds: thresholds,
        latestBehavior: behaviors.last,
        recentVideoEvents: const [],
        sensors: sensors,
        now: now,
      );

      expect(spikedScore.overallScore, lessThanOrEqualTo(48));
      expect(spikedScore.severity, AlertSeverity.critical);
    });
  });
}

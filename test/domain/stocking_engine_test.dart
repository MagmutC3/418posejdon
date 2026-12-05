import 'package:aquasense_ai/core/database/seed/species_catalog.dart';
import 'package:aquasense_ai/core/domain/enums.dart';
import 'package:aquasense_ai/features/stocking/domain/stocking_engine.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fixtures.dart';

void main() {
  group('StockingEngine.analyze', () {
    test('seeded planted 120L community has no warnings and moderate bioload', () {
      final report = StockingEngine.analyze(tank(), [
        entry('sp_neon', 12),
        entry('sp_panda_cory', 6),
        entry('sp_betta', 1),
        entry('sp_red_cherry', 15),
        entry('sp_helmet_snail', 3),
      ]);
      expect(report.issues.where((i) => i.severity != Severity.info), isEmpty);
      expect(report.bioloadPct, inInclusiveRange(20, 60));
      expect(report.totalIndividuals, 37);
    });

    test('warns when schooling fish are kept below their minimum group size', () {
      final report = StockingEngine.analyze(tank(), [entry('sp_neon', 4)]);
      final schooling = report.issues.where((i) => i.type == StockingIssueType.schooling).toList();
      expect(schooling, hasLength(1));
      expect(schooling.single.severity, Severity.warning);
      expect(schooling.single.messagePl, contains('min. 6'));
    });

    test('detects parameter mismatch between tropical and coldwater species', () {
      final report = StockingEngine.analyze(tank(), [entry('sp_betta', 1), entry('sp_white_cloud', 6)]);
      expect(report.issues.any((i) => i.type == StockingIssueType.parameters), isTrue);
      expect(report.thresholds.hasConflict(WaterParam.temp), isTrue);
    });

    test('flags angelfish eating shrimp as a critical predation conflict', () {
      final report = StockingEngine.analyze(tank(volume: 240), [entry('sp_angelfish', 2), entry('sp_red_cherry', 20)]);
      final predation = report.issues.where((i) => i.type == StockingIssueType.predation).toList();
      expect(predation, isNotEmpty);
      expect(predation.first.severity, Severity.critical);
      expect(predation.first.speciesIds, containsAll(['sp_angelfish', 'sp_red_cherry']));
    });

    test('flags fin nipping between tiger barbs and bettas', () {
      final report = StockingEngine.analyze(tank(), [entry('sp_tiger_barb', 6), entry('sp_betta', 1)]);
      expect(report.issues.any((i) => i.type == StockingIssueType.finNipping), isTrue);
    });

    test('bioload scales with filtration class', () {
      final stock = [entry('sp_neon', 20)];
      final canister = StockingEngine.analyze(tank(filter: 'Filtr kubełkowy'), stock).bioloadPct;
      final sponge = StockingEngine.analyze(tank(filter: 'Filtr gąbkowy'), stock).bioloadPct;
      expect(sponge, greaterThan(canister));
      // 20 units / (120 * 0.5 * 1.25 * 1.05) = 25.4%
      expect(canister, closeTo(25.4, 0.2));
    });

    test('overstocked tank is critical', () {
      final report = StockingEngine.analyze(tank(volume: 30, filter: 'gąbkowy'), [entry('sp_angelfish', 4)]);
      expect(report.issues.any((i) => i.type == StockingIssueType.overstock && i.severity == Severity.critical), isTrue);
    });
  });

  group('StockingEngine.suggest / whatIf', () {
    test('suggestions never include conflicting or already present species', () {
      final stock = [entry('sp_neon', 12), entry('sp_red_cherry', 15)];
      final suggestions = StockingEngine.suggest(tank(), stock, kSpeciesCatalog);
      expect(suggestions, isNotEmpty);
      final ids = suggestions.map((s) => s.species.id).toSet();
      expect(ids.contains('sp_neon'), isFalse);
      expect(ids.contains('sp_angelfish'), isFalse, reason: 'eats shrimp');
      expect(ids.contains('sp_clownfish'), isFalse, reason: 'marine species');
      for (final s in suggestions) {
        expect(s.reasonsPl, isNotEmpty);
        expect(s.qtyMax, greaterThanOrEqualTo(s.qtyMin));
      }
    });

    test('what-if reports new conflicts before committing', () {
      final result = StockingEngine.whatIf(tank(), [entry('sp_red_cherry', 15)], kSpeciesById['sp_angelfish']!, 2);
      expect(result.isSafe, isFalse);
      expect(result.newIssues.any((i) => i.type == StockingIssueType.predation), isTrue);
      expect(result.bioloadDelta, greaterThan(0));
    });
  });
}

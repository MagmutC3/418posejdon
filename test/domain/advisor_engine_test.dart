import 'dart:convert';

import 'package:aquasense_ai/core/domain/entities.dart';
import 'package:aquasense_ai/core/domain/enums.dart';
import 'package:aquasense_ai/features/advisor/domain/advisor_engine.dart';
import 'package:aquasense_ai/features/stocking/domain/stocking_engine.dart';
import 'package:aquasense_ai/features/water_parameters/domain/threshold_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fixtures.dart';

AdvisorInput input({
  required List<StockEntry> stock,
  Aquarium? aquarium,
  WaterReading? latest,
  BehaviorSnapshot? behaviorSnapshot,
  List<VideoEventLog> events = const [],
  List<UserContextLog> context = const [],
  List<SensorDevice> sensors = const [],
}) {
  final a = aquarium ?? tank();
  return AdvisorInput(
    aquarium: a,
    stock: stock,
    inhabitants: [for (final e in stock) inhabitant(e.species.id, e.quantity)],
    latest: latest ?? reading(),
    thresholds: ThresholdCalculator.compute(
      tankType: a.tankType,
      co2Enabled: a.co2Enabled,
      species: stock.map((e) => e.species).toList(),
    ),
    behavior: behaviorSnapshot ?? behavior(),
    recentEvents: events,
    recentContext: context,
    sensors: sensors,
    now: fixedNow,
  );
}

final communityStock = [
  entry('sp_neon', 12),
  entry('sp_panda_cory', 6),
  entry('sp_betta', 1),
  entry('sp_red_cherry', 15),
  entry('sp_helmet_snail', 3),
];

VideoEventLog ichEvent({double confidence = 0.89, DiseaseStatus status = DiseaseStatus.active}) => VideoEventLog(
      id: 'ev_ich',
      aquariumId: 'aq_test',
      timestamp: fixedNow.subtract(const Duration(minutes: 5)),
      eventType: VideoEventType.diseaseSuspected,
      severity: Severity.critical,
      titlePl: 'Ospa rybia',
      summaryPl: '',
      confidence: confidence,
      isReviewed: false,
      diseaseFlag: DiseaseFlag.ich,
      diseaseStatus: status,
      speciesId: 'sp_neon',
    );

void main() {
  test('healthy tank produces no recommendations', () {
    expect(AdvisorEngine.evaluate(input(stock: communityStock)), isEmpty);
  });

  test('water-change liters are calculated from tank volume', () {
    expect(AdvisorEngine.waterChangeLiters(120, 40), 48);
    expect(AdvisorEngine.waterChangeLiters(240, 40), 96);
    expect(AdvisorEngine.waterChangeLiters(30, 25), 7.5);
  });

  test('mini-cycle: NO2 + surface gasping + new fish => 40% water change (48 l)', () {
    final recs = AdvisorEngine.evaluate(input(
      stock: communityStock,
      latest: reading(no2: 0.35),
      behaviorSnapshot: behavior(surface: 18, anomaly: 45),
      context: [
        UserContextLog(
          id: 'c1',
          aquariumId: 'aq_test',
          timestamp: fixedNow.subtract(const Duration(days: 2)),
          category: ContextCategory.newInhabitant,
          titlePl: 'Dodano 10 nowych ryb',
          detailsPl: '',
        ),
      ],
    ));
    final rec = recs.firstWhere((r) => r.ruleKey == 'nitrogen_cycle');
    expect(rec.titlePl, contains('Mini-cykl'));
    expect(rec.suggestedWaterChangePct, 40);
    expect(rec.suggestedWaterChangeLiters, 48);
    expect(rec.severity, Severity.critical);
    expect(rec.correlatedTriggers.any((t) => t.contains('Dodano 10 nowych ryb')), isTrue);
    expect(rec.steps.first.instructionPl, contains('48 l'));
    expect(rec.followUpQuestions.map((q) => q.id), contains('q_filter_rinse'));
  });

  test('ammonia spike 1.2 mg/l => critical 50% water change', () {
    final recs = AdvisorEngine.evaluate(input(stock: communityStock, latest: reading(nh3: 1.2)));
    final rec = recs.firstWhere((r) => r.ruleKey == 'nitrogen_cycle');
    expect(rec.severity, Severity.critical);
    expect(rec.suggestedWaterChangePct, 50);
    expect(rec.suggestedWaterChangeLiters, 60);
  });

  test('follow-up answer refines root cause', () {
    final answer = UserContextLog(
      id: 'a1',
      aquariumId: 'aq_test',
      timestamp: fixedNow,
      category: ContextCategory.aiFollowupAnswer,
      titlePl: 'Odpowiedź',
      detailsPl: '',
      metadataJson: jsonEncode({'questionId': 'q_filter_rinse', 'answer': 'Tak'}),
    );
    final rec = AdvisorEngine.evaluate(input(stock: communityStock, latest: reading(nh3: 0.3), context: [answer]))
        .firstWhere((r) => r.ruleKey == 'nitrogen_cycle');
    expect(rec.titlePl, contains('czyszczeniu filtra'));
    expect(rec.followUpQuestions.firstWhere((q) => q.id == 'q_filter_rinse').answer, 'Tak');
  });

  test('Ich with shrimp: copper warning and temperature capped by inhabitants', () {
    final recs = AdvisorEngine.evaluate(input(
      stock: communityStock,
      latest: reading(temp: 23),
      behaviorSnapshot: behavior(flashing: 9, anomaly: 40),
      events: [ichEvent()],
    ));
    final rec = recs.firstWhere((r) => r.ruleKey == 'disease_ich');
    expect(rec.severity, Severity.critical);
    expect(rec.safetyWarningsPl.first, contains('Masz krewetki'));
    expect(rec.safetyWarningsPl.first, contains('miedzią (Cu)'));
    expect(rec.correlatedTriggers.any((t) => t.contains('89%')), isTrue);
    expect(rec.correlatedTriggers.any((t) => t.contains('ocieranie')), isTrue);
    // Kirysek Panda tolerates max 25°C — the plan must not exceed it.
    final tempStep = rec.steps.first.instructionPl;
    expect(tempStep, contains('25.0°C'));
    expect(tempStep, contains('Kirysek Panda'));
    expect(rec.steps.any((s) => s.instructionPl.contains('Przenieś bezkręgowce')), isTrue);
    // Flashing early-warning must not duplicate an already detected Ich.
    expect(recs.any((r) => r.ruleKey == 'flashing_early'), isFalse);
  });

  test('Ich without invertebrates recommends standard medication', () {
    final recs = AdvisorEngine.evaluate(input(
      stock: [entry('sp_guppy', 2)],
      aquarium: tank(volume: 30, type: TankType.quarantine, filter: 'gąbkowy', plants: PlantDensity.none),
      latest: reading(temp: 25, ph: 7.4, gh: 12),
      events: [ichEvent()],
    ));
    final rec = recs.firstWhere((r) => r.ruleKey == 'disease_ich');
    expect(rec.safetyWarningsPl.any((w) => w.contains('Masz krewetki')), isFalse);
    expect(rec.steps.any((s) => s.instructionPl.contains('zieleń malachitowa')), isTrue);
    expect(rec.steps.first.instructionPl, contains('28.0°C'));
  });

  test('high nitrate with heavy feeding computes liters for 240 l tank', () {
    final recs = AdvisorEngine.evaluate(input(
      stock: [entry('sp_angelfish', 4), entry('sp_glowlight', 10), entry('sp_bristlenose', 2)],
      aquarium: tank(volume: 240, type: TankType.biotope, feeding: '2–3 razy dziennie, obficie'),
      latest: reading(temp: 26, ph: 6.8, gh: 6, no3: 42, tds: 140),
    ));
    final rec = recs.firstWhere((r) => r.ruleKey == 'high_nitrate');
    expect(rec.severity, Severity.warning);
    expect(rec.suggestedWaterChangePct, 40);
    expect(rec.suggestedWaterChangeLiters, 96);
    expect(rec.correlatedTriggers.any((t) => t.contains('obficie')), isTrue);
    expect(rec.steps.any((s) => s.instructionPl.contains('rośliny')), isTrue);
  });

  test('surface gasping with CO2 enabled recommends turning CO2 off', () {
    final recs = AdvisorEngine.evaluate(input(
      stock: communityStock,
      aquarium: tank(co2: true),
      latest: reading(o2: 3.8, co2: 35),
      behaviorSnapshot: behavior(surface: 42, anomaly: 78),
    ));
    final rec = recs.firstWhere((r) => r.ruleKey == 'hypoxia');
    expect(rec.severity, Severity.critical);
    expect(rec.steps.any((s) => s.instructionPl.contains('CO₂')), isTrue);
  });

  test('merge keeps completed steps', () {
    final draft = AdvisorEngine.evaluate(input(stock: communityStock, latest: reading(nh3: 1.2))).first;
    final existing = draft.copyWith(
      id: 'rec1',
      steps: [for (final s in draft.steps) s.copyWith(isDone: s.id.endsWith('-0'))],
    );
    final merged = AdvisorEngine.mergeInto(existing, draft);
    expect(merged.id, 'rec1');
    expect(merged.steps.first.isDone, isTrue);
    expect(merged.steps[1].isDone, isFalse);
  });
}

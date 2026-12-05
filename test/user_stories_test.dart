import 'dart:convert';

import 'package:aquasense_ai/core/adapters/prototype/local_notification_service.dart';
import 'package:aquasense_ai/core/adapters/remote_stubs/firebase_push_service.dart';
import 'package:aquasense_ai/core/adapters/remote_stubs/llm_assistant_client.dart';
import 'package:aquasense_ai/core/database/app_database.dart';
import 'package:aquasense_ai/core/database/seed_data.dart';
import 'package:aquasense_ai/core/domain/advisor_engine.dart';
import 'package:aquasense_ai/core/domain/health_score_engine.dart';
import 'package:aquasense_ai/core/domain/models.dart';
import 'package:aquasense_ai/core/domain/setup_assistant_parser.dart';
import 'package:aquasense_ai/core/domain/water_analyzer.dart';
import 'package:aquasense_ai/core/state/app_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart' as http_testing;
import 'package:shared_preferences/shared_preferences.dart';

ProviderContainer _createContainer(AppDatabase db) {
  return ProviderContainer(
    overrides: [
      databaseProvider.overrideWithValue(db),
      notificationServiceProvider.overrideWithValue(
        LocalNotificationService(testMode: true),
      ),
      firebasePushServiceProvider.overrideWithValue(
        FirebasePushService(testMode: true),
      ),
    ],
  );
}

void main() {
  final now = DateTime(2026, 12, 4, 14, 0);
  final catalog = SeedData.buildSpeciesCatalog();
  final speciesById = {for (final s in catalog) s.id: s};

  group('User Stories 1–6 End-to-End Verification', () {
    test('Story 1 (Ernest): closer monitoring priority, non-prescriptive health alerts, dismiss & acknowledge', () async {
      SharedPreferences.setMockInitialValues({});
      final db = AppDatabase.inMemory();
      final container = _createContainer(db);
      addTearDown(() async {
        container.dispose();
        await db.close();
      });

      final tanks = await container.read(aquariumsProvider.future);
      final planted = tanks.firstWhere((t) => t.id == SeedData.tankPlantedId);
      expect(planted.closerMonitoringEnabled, isFalse);

      // Enable higher-priority closer monitoring for this tank
      await container.read(appActionsProvider).toggleCloserMonitoring(planted);
      final updatedTanks = await container.read(aquariumsProvider.future);
      final updatedPlanted =
          updatedTanks.firstWhere((t) => t.id == SeedData.tankPlantedId);
      expect(updatedPlanted.closerMonitoringEnabled, isTrue);

      // Trigger visual disease observation -> must communicate possibility, not diagnosis, and NOT prescribe medication
      await container
          .read(appActionsProvider)
          .triggerIchDetectionScenario(SeedData.tankPlantedId);

      final alerts = await container.read(allNotificationsProvider.future);
      final diseaseAlert = alerts.firstWhere(
        (a) => a.sourceModule == AlertSourceModule.videoDisease,
      );
      expect(diseaseAlert.titlePl, contains('Możliwy problem'));
      expect(diseaseAlert.messagePl, contains('nie przepisuje leków'));

      // Acknowledge and dismiss alert cleanly
      await container
          .read(appActionsProvider)
          .acknowledgeNotification(diseaseAlert);
      final afterAck = await container.read(allNotificationsProvider.future);
      expect(
        afterAck.firstWhere((a) => a.id == diseaseAlert.id).isAcknowledged,
        isTrue,
      );

      await container
          .read(appActionsProvider)
          .dismissNotification(diseaseAlert);
      final afterDismiss = await container.read(allNotificationsProvider.future);
      expect(afterDismiss.any((a) => a.id == diseaseAlert.id), isFalse);

      // Verify advisor plan supports "Fałszywy alarm" feedback
      final bundle = await container
          .read(tankBundleProvider(SeedData.tankPlantedId).future);
      final diseaseRec = bundle!.recommendations.firstWhere(
        (r) => r.titlePl.contains('Ospa rybia'),
      );
      final dismissedPlan = CorrelatedAdvisorEngine.applyContextAnswer(
        recommendation: diseaseRec,
        questionId: 'q_dis_1',
        selectedOptionPl: 'Fałszywy alarm',
      );
      expect(dismissedPlan.status, RecommendationStatus.resolved);
    });

    test('Story 2 (Maya): BeginnerSetupAssistant parses Polish text, surfaces unknowns, separates general vs tank-specific checks, and disclaims guarantee', () {
      final result = BeginnerSetupAssistant.interpret(
        userDescriptionPl:
            'Planuję 60 litrów z roślinami dla bojownika i krewetek red cherry.',
        catalog: catalog,
      );

      expect(result.inferredVolumeLiters, 60.0);
      expect(result.volumeWasGuessed, isFalse);
      expect(result.inferredTankType, TankType.planted);
      expect(
        result.matchedSpecies.any((s) => s.id == 'bojownik_wspanialy'),
        isTrue,
      );
      expect(
        result.matchedSpecies.any((s) => s.id == 'krewetka_red_cherry'),
        isTrue,
      );

      // Surfaces important unknowns (e.g. water source, filter/heater not mentioned)
      expect(result.importantUnknownsPl, isNotEmpty);

      // Distinguishes general vs tank-specific checks, each explaining why it matters
      expect(result.checksWithReasons.any((c) => c.isTankSpecific), isTrue);
      expect(result.checksWithReasons.any((c) => !c.isTankSpecific), isTrue);
      expect(
        result.checksWithReasons.every((c) => c.whyItMattersPl.isNotEmpty),
        isTrue,
      );

      // Points out species compatibility needing further research & does NOT guarantee success
      expect(result.furtherResearchNotesPl, isNotEmpty);
      expect(result.honestDisclaimerPl, contains('nie gwarantują'));

      // User can override/correct assistant's interpretation
      final corrected = BeginnerSetupAssistant.interpret(
        userDescriptionPl: 'Planuję akwarium dla rybek',
        catalog: catalog,
        overrideVolumeLiters: 112.0,
        overrideTankType: TankType.biotope,
        overrideWaterSource: WaterSource.roRemineralized,
      );
      expect(corrected.inferredVolumeLiters, 112.0);
      expect(corrected.volumeWasGuessed, isFalse);
      expect(corrected.inferredTankType, TankType.biotope);
      expect(corrected.inferredWaterSource, WaterSource.roRemineralized);
    });

    test('Story 3 (Sam): detects stale measurements & missing context, and supports editing/deleting recorded readings', () async {
      SharedPreferences.setMockInitialValues({});
      final db = AppDatabase.inMemory();
      final container = _createContainer(db);
      addTearDown(() async {
        container.dispose();
        await db.close();
      });

      final tanks = await container.read(aquariumsProvider.future);
      final tank = tanks.first;

      // Stale reading (> 72h old manual test)
      final staleReading = WaterReading(
        id: 'wr_stale_1',
        aquariumId: tank.id,
        recordedAt: now.subtract(const Duration(days: 5)),
        source: ReadingSource.manual,
        tempC: 24.0,
        ph: 7.0,
        nh3MgL: 0.0,
        no2MgL: 0.0,
        no3MgL: 20.0,
        ghDgh: 7.0,
        khDkh: 4.0,
        tdsPpm: 210.0,
        dissolvedO2MgL: 7.5,
      );

      final ctxReport = WaterSafetyAnalyzer.analyzeFreshnessAndContext(
        aquarium: tank,
        readings: [staleReading],
        inhabitants: const [],
        contextLogs: const [],
        now: now,
      );
      expect(ctxReport.isStale, isTrue);
      expect(ctxReport.dataBasisPl, isNotEmpty);
      expect(ctxReport.missingContextPl, isNotEmpty);
      expect(ctxReport.cautionNotePl, isNotEmpty);

      // Add, edit/correct, and delete water reading via AppActionsController
      final customTime = DateTime(2026, 12, 3, 19, 30);
      final newReading = staleReading.copyWith(
        id: 'wr_sam_edit',
        recordedAt: customTime,
        no3MgL: 45.0,
      );
      await container.read(appActionsProvider).addWaterReading(newReading);
      await container
          .read(appActionsProvider)
          .updateWaterReading(newReading.copyWith(no3MgL: 18.0));

      final readingsAfterEdit = await db.getWaterReadings(tank.id);
      final edited = readingsAfterEdit.firstWhere((r) => r.id == 'wr_sam_edit');
      expect(edited.no3MgL, 18.0);
      expect(edited.recordedAt, customTime);

      await container.read(appActionsProvider).deleteWaterReading('wr_sam_edit');
      final readingsAfterDelete = await db.getWaterReadings(tank.id);
      expect(readingsAfterDelete.any((r) => r.id == 'wr_sam_edit'), isFalse);
    });

    test('Story 4 (Jo): create, edit, snooze, and complete tank-scoped care reminders with missed task detection', () async {
      SharedPreferences.setMockInitialValues({});
      final db = AppDatabase.inMemory();
      final container = _createContainer(db);
      addTearDown(() async {
        container.dispose();
        await db.close();
      });

      final bundle = await container
          .read(tankBundleProvider(SeedData.tankAmazonId).future);
      // Seeded biotope tank starts with 1 missed care reminder
      expect(bundle!.missedRemindersCount, greaterThanOrEqualTo(1));

      final overdue = CareReminder(
        id: 'rem_jo_1',
        aquariumId: SeedData.tankPlantedId,
        titlePl: 'Czyszczenie prefiltra',
        category: CareReminderCategory.filterMaintenance,
        intervalDays: 14,
        nextDueAt: DateTime.now().subtract(const Duration(hours: 6)),
        notesPl: 'Płucz gąbkę wyłącznie w wodzie z akwarium.',
      );
      expect(overdue.isMissed, isTrue);

      await container.read(appActionsProvider).upsertCareReminder(overdue);
      final savedList = await db.getCareReminders(SeedData.tankPlantedId);
      expect(savedList.any((r) => r.id == 'rem_jo_1'), isTrue);

      // Snooze by 24h -> no longer missed
      await container
          .read(appActionsProvider)
          .snoozeCareReminder(overdue, const Duration(hours: 24));
      final snoozed = (await db.getCareReminders(SeedData.tankPlantedId))
          .firstWhere((r) => r.id == 'rem_jo_1');
      expect(snoozed.isSnoozed, isTrue);
      expect(snoozed.isMissed, isFalse);

      // Complete -> advances nextDueAt by intervalDays and clears snooze
      await container.read(appActionsProvider).completeCareReminder(snoozed);
      final completed = (await db.getCareReminders(SeedData.tankPlantedId))
          .firstWhere((r) => r.id == 'rem_jo_1');
      expect(completed.lastCompletedAt, isNotNull);
      expect(completed.snoozedUntil, isNull);
      expect(completed.nextDueAt.isAfter(DateTime.now().add(const Duration(days: 13))), isTrue);
    });

    test('Story 5 (Alex): unmonitored or stale tank never implies healthy status', () {
      final unmonitoredTank = SeedData.buildStarterAquariums(now).first.copyWith(
            is24x7MonitoringEnabled: false,
          );
      final thresholds = WaterSafetyAnalyzer.calculateDynamicThresholds(
        aquarium: unmonitoredTank,
        inhabitants: const [],
        speciesById: speciesById,
      );

      final score = TankHealthScoreEngine.compute(
        aquarium: unmonitoredTank,
        latestWater: null,
        previousWater: null,
        thresholds: thresholds,
        latestBehavior: null,
        recentVideoEvents: const [],
        sensors: const [],
        now: now,
      );

      expect(score.isDataIncompleteOrUnmonitored, isTrue);
      expect(score.statusPl, isNot('W normie'));
      expect(score.statusPl, contains('Niepełne'));
      expect(score.hasDeviceOutage, isTrue);
    });

    test('Story 6 (Priya): distinguishes device/connectivity outage from tank health, allows acknowledge, and clears on reconnect', () async {
      SharedPreferences.setMockInitialValues({});
      final db = AppDatabase.inMemory();
      final container = _createContainer(db);
      addTearDown(() async {
        container.dispose();
        await db.close();
      });

      await container.read(appBootstrapProvider.future);

      // Trigger sensor disconnect
      await container
          .read(appActionsProvider)
          .triggerSensorDisconnectScenario(SeedData.tankPlantedId);

      final bundleDuringOutage = await container
          .read(tankBundleProvider(SeedData.tankPlantedId).future);
      expect(bundleDuringOutage!.healthScore.hasDeviceOutage, isTrue);
      final outage = bundleDuringOutage.healthScore.deviceOutages.first;
      expect(outage.aquariumId, SeedData.tankPlantedId);
      expect(outage.isAcknowledged, isFalse);

      // Acknowledge outage
      container
          .read(appActionsProvider)
          .acknowledgeDeviceOutage(outage.deviceId);
      final bundleAcked = await container
          .read(tankBundleProvider(SeedData.tankPlantedId).future);
      expect(
        bundleAcked!.healthScore.deviceOutages
            .firstWhere((o) => o.deviceId == outage.deviceId)
            .isAcknowledged,
        isTrue,
      );

      // Reconnect sensor -> outage disappears & data resumes
      final offlineSensor = bundleAcked.sensors.firstWhere(
        (s) => s.id == outage.deviceId,
      );
      await container.read(appActionsProvider).reconnectSensor(offlineSensor);
      final bundleRecovered = await container
          .read(tankBundleProvider(SeedData.tankPlantedId).future);
      expect(
        bundleRecovered!.healthScore.deviceOutages
            .any((o) => o.deviceId == outage.deviceId),
        isFalse,
      );
    });

    test('Marine Aquarium Polish (Story 1 Ernest): starter Rafa Morska 180L has priority monitoring & salinity tracking', () async {
      SharedPreferences.setMockInitialValues({});
      final db = AppDatabase.inMemory();
      final container = _createContainer(db);
      addTearDown(() async {
        container.dispose();
        await db.close();
      });

      final marineBundle = await container
          .read(tankBundleProvider(SeedData.tankMarineId).future);
      expect(marineBundle, isNotNull);
      expect(marineBundle!.aquarium.isMarine, isTrue);
      expect(marineBundle.aquarium.closerMonitoringEnabled, isTrue);
      expect(marineBundle.thresholds.salinityPpt, isNotNull);
      expect(marineBundle.latestWater?.salinityPpt, inInclusiveRange(33.0, 35.5));

      final evals = WaterSafetyAnalyzer.evaluateReading(
        aquarium: marineBundle.aquarium,
        latest: marineBundle.latestWater!,
        previous: marineBundle.previousWater,
        thresholds: marineBundle.thresholds,
      );
      expect(evals.any((e) => e.key == 'salinityPpt'), isTrue);
    });

    test('Grounded LLM Client (Stories 2 & 3): parses backend Gemini JSON and falls back cleanly offline', () async {
      final offlineClient = LlmAssistantClient(
        config: const AppBackendConfig(useProductionBackend: false),
      );
      final offlineSetup = await offlineClient.interpretSetup(
        userDescriptionPl: 'Planuję morskie 150 litrów z błazenkami.',
        catalog: catalog,
      );
      expect(offlineSetup.interpretation.inferredTankType, TankType.marine);
      expect(offlineSetup.providerUsed, contains('offline'));

      final marineTank = SeedData.buildStarterAquariums(now)
          .firstWhere((t) => t.id == SeedData.tankMarineId);
      final marineReadings = SeedData.buildStarterWaterReadings(now)
          .where((r) => r.aquariumId == SeedData.tankMarineId)
          .toList();
      final ctxReport = WaterSafetyAnalyzer.analyzeFreshnessAndContext(
        aquarium: marineTank,
        readings: marineReadings,
        inhabitants: const [],
        contextLogs: const [],
        now: now,
      );

      final offlineExplain = await offlineClient.explainWaterReading(
        aquarium: marineTank,
        recentReadings: marineReadings,
        speciesNamesPl: const ['Błazenek Ocellaris'],
        contextReport: ctxReport,
        recentContextLogsPl: const [],
      );
      expect(offlineExplain.summaryPl, contains('Rafa Morska 180L'));
      expect(offlineExplain.cautiousNextStepsPl, isNotEmpty);

      // Mocked backend HTTP returning Gemini 2.5 Flash structured JSON
      final mockHttp = http_testing.MockClient((req) async {
        const jsonHeaders = {'content-type': 'application/json; charset=utf-8'};
        if (req.url.path == '/api/v1/llm/setup-assistant') {
          return http.Response(
            jsonEncode({
              'inferredNamePl': 'Rafa Gemini 150L',
              'inferredVolumeLiters': 150.0,
              'volumeWasGuessed': false,
              'inferredTankType': 'marine',
              'inferredWaterSource': 'roRemineralized',
              'matchedSpeciesIds': ['blazenek_okoniowy'],
              'importantUnknownsPl': ['Brak informacji o odpieniaczu.'],
              'checksWithReasons': [
                {
                  'titlePl': 'Test zasolenia',
                  'whyItMattersPl': 'Chroni błazenki przed stresem.',
                  'isTankSpecific': true,
                }
              ],
              'furtherResearchNotesPl': ['Dojrzewanie skały rafowej.'],
              'honestDisclaimerPl': 'Lista nie gwarantuje sukcesu.',
              'providerUsed': 'LLM (gemini-2.5-flash)',
            }),
            200,
            headers: jsonHeaders,
          );
        }
        return http.Response(
          jsonEncode({
            'summaryPl': 'Zasolenie stabilne 34.4 ppt w Rafie Morskiej 180L.',
            'dataBasisUsedPl': ['34.4 ppt (sensor)'],
            'staleOrMissingContextPl': <String>[],
            'cautiousNextStepsPl': ['Kontroluj dolewkę RODI.'],
            'uncertaintyDisclaimerPl': 'Wsparcie decyzji, nie diagnoza.',
            'providerUsed': 'LLM (gemini-2.5-flash)',
          }),
          200,
          headers: jsonHeaders,
        );
      });

      final prodClient = LlmAssistantClient(
        config: const AppBackendConfig(
          useProductionBackend: true,
          backendBaseUrl: 'https://api.posejdon.test',
        ),
        httpClient: mockHttp,
      );
      final llmSetup = await prodClient.interpretSetup(
        userDescriptionPl: 'Chcę rafę 150L z błazenkami',
        catalog: catalog,
      );
      expect(llmSetup.providerUsed, 'LLM (gemini-2.5-flash)');
      expect(llmSetup.interpretation.inferredNamePl, 'Rafa Gemini 150L');

      final llmExplain = await prodClient.explainWaterReading(
        aquarium: marineTank,
        recentReadings: marineReadings,
        speciesNamesPl: const ['Błazenek Ocellaris'],
        contextReport: ctxReport,
        recentContextLogsPl: const [],
      );
      expect(llmExplain.providerUsed, 'LLM (gemini-2.5-flash)');
      expect(llmExplain.summaryPl, contains('34.4 ppt'));
    });
  });
}

import 'package:aquasense_ai/core/adapters/prototype/local_notification_service.dart';
import 'package:aquasense_ai/core/database/app_database.dart';
import 'package:aquasense_ai/core/database/seed_data.dart';
import 'package:aquasense_ai/core/domain/models.dart';
import 'package:aquasense_ai/core/state/app_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late AppDatabase db;
  late ProviderContainer container;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    db = AppDatabase.inMemory();
    container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        notificationServiceProvider.overrideWithValue(
          LocalNotificationService(testMode: true),
        ),
      ],
    );
    await container.read(appBootstrapProvider.future);
    await container.read(speciesCatalogProvider.future);
  });

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  test(
    'Demo Simulator triggers all 6 scenarios end-to-end and cleanly resets demo state',
    () async {
      final actions = container.read(appActionsProvider);
      const tankId = SeedData.tankPlantedId;

      // 1. Ammonia spike scenario -> lowers health score, creates 60L water-change plan & critical alert
      await actions.triggerAmmoniaSpikeScenario(tankId);
      final b1 = await container.read(tankBundleProvider(tankId).future);
      expect(b1, isNotNull);
      expect(b1!.latestWater!.nh3MgL, 1.2);
      expect(b1.healthScore.overallScore, lessThanOrEqualTo(48));
      expect(
        b1.recommendations.any((r) => r.suggestedWaterChangeLiters == 60.0),
        isTrue,
      );

      // 2. Ich video detection scenario -> creates disease event + treatment plan with shrimp safety warning
      await actions.triggerIchDetectionScenario(tankId);
      final b2 = await container.read(tankBundleProvider(tankId).future);
      expect(
        b2!.videoEvents
            .any((e) => e.eventType == VideoEventType.diseaseSuspected),
        isTrue,
      );
      final ichRec = b2.recommendations
          .firstWhere((r) => r.titlePl.contains('Ospa rybia'));
      expect(
        ichRec.safetyWarningsPl.any((w) => w.contains('krewetki')),
        isTrue,
      );

      // Verify disease recovery status progression (Aktywna -> W trakcie leczenia -> Wyleczona)
      final diseaseEv = b2.videoEvents
          .firstWhere((e) => e.eventType == VideoEventType.diseaseSuspected);
      final s1 = await actions.cycleDiseaseRecoveryStatus(diseaseEv);
      expect(s1, 'W trakcie leczenia');
      final b2After = await container.read(tankBundleProvider(tankId).future);
      final updatedEv =
          b2After!.videoEvents.firstWhere((e) => e.id == diseaseEv.id);
      final s2 = await actions.cycleDiseaseRecoveryStatus(updatedEv);
      expect(s2, 'Wyleczona');

      // 3. Auto-ID new species discovery -> exposes Razbora Klinowa prompt
      await actions.triggerAutoSpeciesDiscoveryScenario(tankId);
      final monState = container.read(liveMonitoringProvider);
      expect(monState.autoDiscoveryPrompt, isNotNull);
      expect(monState.autoDiscoveryPrompt!.speciesId, 'razbora_klinowa');
      expect(monState.autoDiscoveryPrompt!.detectedCount, 6);

      // 4. Surface gasping (hypoxia) scenario -> creates high surfaceTimePct & hypoxia Advisor plan
      await actions.triggerSurfaceGaspingScenario(tankId);
      final b4 = await container.read(tankBundleProvider(tankId).future);
      expect(b4!.latestBehavior!.surfaceTimePct, greaterThan(50));
      expect(
        b4.recommendations.any((r) => r.titlePl.contains('Przyducha')),
        isTrue,
      );

      // 5. Sensor disconnect scenario -> marks temp sensor offline & emits warning notification
      await actions.triggerSensorDisconnectScenario(tankId);
      final b5 = await container.read(tankBundleProvider(tankId).future);
      expect(
        b5!.sensors.any((s) => s.status == SensorStatus.offline),
        isTrue,
      );

      // 6. Reset demo data -> restores clean seeded state (4 tanks incl. marine reef, healthy planted tank)
      await actions.resetDemoData();
      final tanks = await container.read(aquariumsProvider.future);
      expect(tanks.length, 4);
      final b6 = await container.read(tankBundleProvider(tankId).future);
      expect(b6!.latestWater!.nh3MgL, 0.0);
      expect(b6.healthScore.overallScore, greaterThanOrEqualTo(85));
    },
  );

  test(
    'Multi-aquarium wizard creates tailored Sensor To-Do items and calibration clears sensor warning',
    () async {
      final actions = container.read(appActionsProvider);
      final now = DateTime.now();

      // Calibrate overdue pH probe on Tank 1
      await actions.calibrateSensor('sen_t1_ph');
      var tank1 =
          await container.read(tankBundleProvider(SeedData.tankPlantedId).future);
      final phSensor =
          tank1!.sensors.firstWhere((s) => s.id == 'sen_t1_ph');
      expect(phSensor.status, SensorStatus.online);
      final calTodo =
          tank1.sensorTodos.firstWhere((t) => t.id == 'todo_t1_1');
      expect(calTodo.isCompleted, isTrue);

      // Create a new marine reef tank via wizard action
      final marineTank = Aquarium(
        id: 'tank_reef_test',
        name: 'Rafa Koralowa 160L',
        tankType: TankType.marine,
        volumeLiters: 160,
        lengthCm: 80,
        widthCm: 45,
        heightCm: 45,
        setupDate: now,
        cyclingStatus: CyclingStatus.cycling,
        filterDescription: 'Sump + odpieniacz białek',
        heaterWattage: 200,
        co2Enabled: false,
        lightingHoursPerDay: 9,
        substrateType: 'Żywy piasek aragonitowy',
        plantDensity: PlantDensity.none,
        waterSource: WaterSource.roRemineralized,
        feedingSchedule: '1× dziennie mrożonki',
        cameraSourceMode: CameraSourceMode.simulated,
        is24x7MonitoringEnabled: true,
        createdAt: now,
      );

      await actions.createAquariumWithInitialTodos(marineTank);
      final reefBundle =
          await container.read(tankBundleProvider('tank_reef_test').future);
      expect(reefBundle, isNotNull);
      expect(reefBundle!.latestWater!.salinityPpt, 34.5);
      expect(
        reefBundle.sensorTodos.any((t) => t.titlePl.contains('zasolenia')),
        isTrue,
      );

      // Delete the created tank cleanly
      await actions.deleteAquarium('tank_reef_test');
      final tanksAfterDelete = await container.read(aquariumsProvider.future);
      expect(tanksAfterDelete.any((t) => t.id == 'tank_reef_test'), isFalse);
    },
  );
}

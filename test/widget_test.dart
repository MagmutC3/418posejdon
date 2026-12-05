import 'package:aquasense_ai/app.dart';
import 'package:aquasense_ai/core/adapters/prototype/local_notification_service.dart';
import 'package:aquasense_ai/core/adapters/remote_stubs/firebase_push_service.dart';
import 'package:aquasense_ai/core/database/app_database.dart';
import 'package:aquasense_ai/core/state/app_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpTransitions(WidgetTester tester, {int steps = 6}) async {
  for (int i = 0; i < steps; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  testWidgets(
    'AquaSense AI boots cleanly in Polish, renders Dashboard, switches aquariums, and navigates all 5 tabs without overflow',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      final testDb = AppDatabase.inMemory();
      addTearDown(testDb.close);

      // Compact mobile viewport (390x844) to verify zero RenderFlex overflow
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(testDb),
            notificationServiceProvider.overrideWithValue(
              LocalNotificationService(testMode: true),
            ),
            firebasePushServiceProvider.overrideWithValue(
              FirebasePushService(testMode: true),
            ),
          ],
          child: const AquaSenseApp(),
        ),
      );

      // Let Drift DB seed & initial Riverpod providers resolve
      await _pumpTransitions(tester, steps: 8);

      // Verify Polish UI navigation & default seeded aquarium
      expect(find.text('Pulpit'), findsOneWidget);
      expect(find.text('Wideo 24/7'), findsOneWidget);
      expect(find.text('Woda i Sensory'), findsOneWidget);
      expect(find.text('Obsada i Doradca'), findsOneWidget);
      expect(find.text('Akwaria'), findsOneWidget);
      expect(find.text('Akwarium Roślinne 120L'), findsOneWidget);
      expect(find.text('Indeks zdrowia zbiornika'), findsOneWidget);

      // Switch active aquarium via Top Bar Tank Switcher Pill
      await tester.tap(find.text('Akwarium Roślinne 120L'));
      await _pumpTransitions(tester);
      expect(find.text('Przełącz aktywne akwarium'), findsOneWidget);
      expect(find.text('Biotop Amazonka 240L'), findsOneWidget);

      await tester.tap(find.text('Biotop Amazonka 240L'));
      await _pumpTransitions(tester, steps: 8);

      // Confirm active tank switched cleanly to Biotop Amazonka 240L (with active NO3 alert card)
      expect(find.text('Biotop Amazonka 240L'), findsOneWidget);

      // Navigate to Wideo 24/7 tab and confirm simulated canvas fallback renders cleanly
      await tester.tap(find.text('Wideo 24/7'));
      await _pumpTransitions(tester);
      expect(find.text('Sterowanie monitoringiem 24/7'), findsOneWidget);

      // Navigate to Woda i Sensory tab
      await tester.tap(find.text('Woda i Sensory'));
      await _pumpTransitions(tester);
      expect(find.text('Dynamiczne progi dopasowane do obsady'), findsOneWidget);

      // Navigate to Obsada i Doradca tab
      await tester.tap(find.text('Obsada i Doradca'));
      await _pumpTransitions(tester);
      expect(find.text('Doradca AI'), findsOneWidget);

      // Navigate to Akwaria tab
      await tester.tap(find.text('Akwaria'));
      await _pumpTransitions(tester);
      expect(find.text('Wszystkie Twoje akwaria'), findsOneWidget);

      // Stop periodic monitoring timer before test teardown
      final element = tester.element(find.byType(AquaSenseApp));
      final container = ProviderScope.containerOf(element);
      container.read(liveMonitoringProvider.notifier).toggleMonitoring();
      await tester.pump();
    },
  );
}

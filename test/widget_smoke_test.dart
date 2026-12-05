import 'dart:async';

import 'package:aquasense_ai/app.dart';
import 'package:aquasense_ai/core/database/app_database.dart';
import 'package:aquasense_ai/core/database/seed/demo_seed.dart';
import 'package:aquasense_ai/core/di/providers.dart';
import 'package:aquasense_ai/core/router/app_router.dart';
import 'package:aquasense_ai/core/domain/enums.dart';
import 'package:aquasense_ai/core/ports/notification_service.dart';
import 'package:aquasense_ai/features/video_monitoring/application/monitoring.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeNotificationService implements NotificationService {
  final shown = <String>[];
  final _taps = StreamController<String>.broadcast();

  @override
  Future<void> init() async {}

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> show({required int id, required String title, required String body, required Severity tier, String? deepLink}) async =>
      shown.add(title);

  @override
  Stream<String> get onTap => _taps.stream;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  setUpAll(() async {
    await initializeDateFormatting('pl');
  });

  Future<(ProviderContainer, AppDatabase, FakeNotificationService)> boot(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1179, 2556);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase(NativeDatabase.memory());
    final notifications = FakeNotificationService();
    final container = ProviderContainer(overrides: [
      databaseProvider.overrideWithValue(db),
      sharedPrefsProvider.overrideWithValue(prefs),
      notificationServiceProvider.overrideWithValue(notifications),
      monitoringAutoStartProvider.overrideWithValue(false),
    ]);
    await tester.runAsync(() => container.read(demoSeederProvider).seedIfEmpty());
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const AquaSenseApp()));
    await settle(tester);
    return (container, db, notifications);
  }

  Future<void> teardown(WidgetTester tester, ProviderContainer c, AppDatabase db) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 100));
    c.dispose();
    // Let drift's stream-cancellation timers fire; the in-memory DB is dropped.
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('boots in Polish, shows dashboard and switches aquariums', (tester) async {
    final (c, db, _) = await boot(tester);

    expect(find.text('Pulpit'), findsWidgets);
    expect(find.text('Wideo 24/7'), findsWidgets);
    expect(find.text('Woda i Sensory'), findsOneWidget);
    expect(find.text('Obsada i Doradca'), findsOneWidget);
    expect(find.text('Akwaria'), findsOneWidget);
    expect(find.text('Akwarium Roślinne 120L'), findsWidgets);
    expect(find.text('Kondycja zbiornika'), findsOneWidget);
    expect(find.byKey(const Key('health_score_value')), findsOneWidget);
    expect(c.read(selectedAquariumProvider)?.id, DemoIds.planted);

    await tester.tap(find.byKey(const Key('tank_switcher')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('tank_row_${DemoIds.amazon}')));
    await settle(tester);

    expect(c.read(selectedAquariumProvider)?.id, DemoIds.amazon);
    expect(find.text('Biotop Amazonka 240L'), findsWidgets);
    expect(find.byKey(const Key('see_action_plan')), findsOneWidget);

    await teardown(tester, c, db);
  });

  testWidgets('detail screens render: action plan, alerts, settings, backend, wizard', (tester) async {
    final (c, db, _) = await boot(tester);
    void noErrors(String where) {
      final ex = tester.takeException();
      expect(ex, isNull, reason: '$where: ${ex is FlutterError ? ex.toStringDeep() : ex}');
    }

    c.read(selectedAquariumIdProvider.notifier).select(DemoIds.amazon);
    await settle(tester);
    await tester.tap(find.byKey(const Key('see_action_plan')));
    await settle(tester);
    expect(find.text('Dlaczego AI to sugeruje?'), findsOneWidget);
    expect(find.text('Plan działania'), findsWidgets);
    noErrors('action plan');

    for (final route in ['/powiadomienia', '/ustawienia', '/ustawienia/backend', '/akwaria/nowe', '/obsada?seg=1', '/woda?seg=2']) {
      c.read(routerProvider).go(route);
      await settle(tester);
      noErrors(route);
    }
    c.read(routerProvider).go('/powiadomienia');
    await settle(tester);
    expect(find.text('Powiadomienia'), findsWidgets);

    await teardown(tester, c, db);
  });

  testWidgets('every tab renders without exceptions', (tester) async {
    final (c, db, _) = await boot(tester);

    for (final tab in ['Wideo 24/7', 'Woda i Sensory', 'Obsada i Doradca', 'Akwaria', 'Pulpit']) {
      await tester.tap(find.text(tab).last);
      await settle(tester);
      final ex = tester.takeException();
      expect(ex, isNull, reason: 'tab $tab: ${ex is FlutterError ? ex.toStringDeep() : ex}');
    }

    await tester.tap(find.text('Woda i Sensory').last);
    await settle(tester);
    await tester.tap(find.text('Sensory').last);
    await settle(tester);
    expect(find.text('Kalibruj teraz'), findsWidgets);
    await tester.tap(find.text('To-Do sensorów').last);
    await settle(tester);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Obsada i Doradca').last);
    await settle(tester);
    await tester.tap(find.text('Obsada').last);
    await settle(tester);
    expect(find.byKey(const Key('bioload_value')), findsOneWidget);
    await tester.tap(find.text('Dziennik').last);
    await settle(tester);
    expect(find.text('Profil zbiornika'), findsOneWidget);

    await teardown(tester, c, db);
  });

  testWidgets('demo NH3 spike raises a critical alert and push', (tester) async {
    final (c, db, notifications) = await boot(tester);

    await tester.tap(find.byKey(const Key('demo_button')));
    await settle(tester);
    expect(find.text('Tryb Demo i Symulacja'), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('demo_ammonia')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('demo_ammonia')));
    await settle(tester);

    final alerts = await tester.runAsync(() => db.alertDao.getAll());
    expect(
      alerts!.any((a) => a.aquariumId == DemoIds.planted && a.tier == Severity.critical && a.sourceModule == AlertSource.water),
      isTrue,
    );
    expect(notifications.shown, isNotEmpty);

    await teardown(tester, c, db);
  });
}

/// Pumps frames for a while without waiting for repeating animations to end.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

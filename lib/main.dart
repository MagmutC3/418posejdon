import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/adapters/prototype/local_notification_service.dart';
import 'core/database/app_database.dart';
import 'core/di/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pl');

  final dir = await getApplicationDocumentsDirectory();
  final db = AppDatabase(NativeDatabase.createInBackground(File(p.join(dir.path, 'aquasense.sqlite'))));
  final prefs = await SharedPreferences.getInstance();
  final notifications = LocalNotificationService();
  await notifications.init();

  final container = ProviderContainer(
    overrides: [
      databaseProvider.overrideWithValue(db),
      sharedPrefsProvider.overrideWithValue(prefs),
      notificationServiceProvider.overrideWithValue(notifications),
    ],
  );

  // First launch: seed 3 realistic demo aquariums.
  await container.read(demoSeederProvider).seedIfEmpty();
  // Start simulated live telemetry (Phase 2: MQTT via DI swap).
  try {
    await container.read(telemetryRepositoryProvider).start();
  } catch (_) {
    // Backend mode without broker: telemetry stays off.
  }
  // Ask for notification permission (Android 13+/iOS).
  notifications.requestPermission();

  runApp(UncontrolledProviderScope(container: container, child: const AquaSenseApp()));
}

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../domain/enums.dart';
import '../../ports/notification_service.dart';

/// Real OS notifications via flutter_local_notifications, with Android
/// channels per alert tier.
class LocalNotificationService implements NotificationService {
  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  final StreamController<String> _taps = StreamController<String>.broadcast();
  bool _ready = false;

  static const _channels = {
    Severity.critical: AndroidNotificationChannel(
      'aquasense_critical',
      'Alarmy krytyczne',
      description: 'Natychmiastowe zagrożenia dla ryb (amoniak, temperatura, choroby, zalanie).',
      importance: Importance.max,
    ),
    Severity.warning: AndroidNotificationChannel(
      'aquasense_warning',
      'Ostrzeżenia',
      description: 'Sytuacje wymagające uwagi (azotany, ocieranie się, kalibracja).',
      importance: Importance.high,
    ),
    Severity.info: AndroidNotificationChannel(
      'aquasense_info',
      'Informacje',
      description: 'Nowe gatunki na wideo, przypomnienia i raporty 24/7.',
      importance: Importance.defaultImportance,
    ),
  };

  @override
  Stream<String> get onTap => _taps.stream;

  @override
  Future<void> init() async {
    if (_ready) return;
    try {
      const settings = InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      );
      await _plugin.initialize(
        settings: settings,
        onDidReceiveNotificationResponse: (r) {
          final p = r.payload;
          if (p != null && p.isNotEmpty) _taps.add(p);
        },
      );
      final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      for (final c in _channels.values) {
        await android?.createNotificationChannel(c);
      }
      final launch = await _plugin.getNotificationAppLaunchDetails();
      final payload = launch?.notificationResponse?.payload;
      if (launch?.didNotificationLaunchApp == true && payload != null) {
        scheduleMicrotask(() => _taps.add(payload));
      }
      _ready = true;
    } catch (e) {
      debugPrint('Notifications unavailable: $e');
    }
  }

  @override
  Future<bool> requestPermission() async {
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      if (android != null) return await android.requestNotificationsPermission() ?? false;
      final ios = _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
      if (ios != null) return await ios.requestPermissions(alert: true, badge: true, sound: true) ?? false;
    } catch (e) {
      debugPrint('Notification permission error: $e');
    }
    return false;
  }

  @override
  Future<void> show({
    required int id,
    required String title,
    required String body,
    required Severity tier,
    String? deepLink,
  }) async {
    if (!_ready) await init();
    if (!_ready) return;
    final channel = _channels[tier]!;
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        channel.id,
        channel.name,
        channelDescription: channel.description,
        importance: channel.importance,
        priority: tier == Severity.critical ? Priority.max : Priority.high,
        styleInformation: BigTextStyleInformation(body),
        category: tier == Severity.critical ? AndroidNotificationCategory.alarm : AndroidNotificationCategory.status,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentSound: true,
        presentBanner: true,
        interruptionLevel: tier == Severity.critical ? InterruptionLevel.timeSensitive : InterruptionLevel.active,
      ),
    );
    try {
      await _plugin.show(id: id, title: title, body: body, notificationDetails: details, payload: deepLink);
    } catch (e) {
      debugPrint('Notification show error: $e');
    }
  }
}

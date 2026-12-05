import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../domain/models.dart';
import '../../ports/notification_service.dart';

/// Phase 1 NotificationService wrapping flutter_local_notifications (v23)
/// with Android Critical / Warning / Info channels, iOS permissions, Quiet Hours enforcement,
/// and graceful no-op fallback in widget tests or unsupported platforms.
class LocalNotificationService implements NotificationService {
  LocalNotificationService({this.testMode = false});

  final bool testMode;
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  static const _criticalChannelId = 'aquasense_critical';
  static const _warningChannelId = 'aquasense_warning';
  static const _infoChannelId = 'aquasense_info';

  @override
  Future<void> initialize({
    void Function(String? deepLinkRoute)? onTapNotification,
  }) async {
    if (_initialized || testMode) {
      _initialized = true;
      return;
    }

    try {
      const androidSettings = AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      );
      const darwinSettings = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      const linuxSettings = LinuxInitializationSettings(
        defaultActionName: 'Otwórz AquaSense AI',
      );

      const settings = InitializationSettings(
        android: androidSettings,
        iOS: darwinSettings,
        macOS: darwinSettings,
        linux: linuxSettings,
      );

      await _plugin.initialize(
        settings: settings,
        onDidReceiveNotificationResponse: (response) {
          onTapNotification?.call(response.payload);
        },
      );

      // Register Android channels
      final androidImpl = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (androidImpl != null) {
        await androidImpl.createNotificationChannel(
          const AndroidNotificationChannel(
            _criticalChannelId,
            'Alarmy krytyczne akwarium',
            description:
                'Natychmiastowe alarmy: skok amoniaku, choroby na wideo, przyducha, wyciek.',
            importance: Importance.max,
          ),
        );
        await androidImpl.createNotificationChannel(
          const AndroidNotificationChannel(
            _warningChannelId,
            'Ostrzeżenia akwarium',
            description: 'Podwyższone azotany, anomalie zachowania, kalibracja sond.',
            importance: Importance.high,
          ),
        );
        await androidImpl.createNotificationChannel(
          const AndroidNotificationChannel(
            _infoChannelId,
            'Informacje i raporty 24/7',
            description: 'Rozpoznanie nowego gatunku na wideo oraz podsumowania dobowe.',
            importance: Importance.defaultImportance,
          ),
        );
      }

      _initialized = true;
    } catch (e) {
      debugPrint('LocalNotificationService init skipped: $e');
    }
  }

  @override
  Future<bool> requestPermissions() async {
    if (testMode) return true;
    try {
      final androidImpl = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (androidImpl != null) {
        return await androidImpl.requestNotificationsPermission() ?? true;
      }
      final iosImpl = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      if (iosImpl != null) {
        return await iosImpl.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            true;
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  bool _isInQuietHours(NotificationPreferences prefs) {
    if (!prefs.quietHoursEnabled) return false;
    final hour = DateTime.now().hour;
    if (prefs.quietStartHour > prefs.quietEndHour) {
      return hour >= prefs.quietStartHour || hour < prefs.quietEndHour;
    }
    return hour >= prefs.quietStartHour && hour < prefs.quietEndHour;
  }

  @override
  Future<void> dispatchAlert({
    required AlertNotification alert,
    required NotificationPreferences preferences,
  }) async {
    if (alert.tier == AlertTier.critical && !preferences.criticalEnabled) {
      return;
    }
    if (alert.tier == AlertTier.warning && !preferences.warningEnabled) return;
    if (alert.tier == AlertTier.info && !preferences.infoEnabled) return;

    if (_isInQuietHours(preferences)) {
      final bypass =
          alert.tier == AlertTier.critical && preferences.allowCriticalInQuietHours;
      if (!bypass) return;
    }

    if (testMode) return;
    if (!_initialized) {
      await initialize();
    }

    try {
      final (channelId, channelName, importance, priority) = switch (alert.tier) {
        AlertTier.critical => (
            _criticalChannelId,
            'Alarmy krytyczne akwarium',
            Importance.max,
            Priority.max,
          ),
        AlertTier.warning => (
            _warningChannelId,
            'Ostrzeżenia akwarium',
            Importance.high,
            Priority.high,
          ),
        AlertTier.info => (
            _infoChannelId,
            'Informacje i raporty 24/7',
            Importance.defaultImportance,
            Priority.defaultPriority,
          ),
      };

      final details = NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          channelName,
          importance: importance,
          priority: priority,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
          interruptionLevel: alert.tier == AlertTier.critical
              ? InterruptionLevel.timeSensitive
              : InterruptionLevel.active,
        ),
      );

      await _plugin.show(
        id: alert.id.hashCode & 0x7fffffff,
        title: alert.titlePl,
        body: alert.messagePl,
        notificationDetails: details,
        payload: alert.deepLinkRoute,
      );
    } catch (e) {
      debugPrint('LocalNotificationService dispatch skipped: $e');
    }
  }
}

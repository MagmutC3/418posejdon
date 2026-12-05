import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models.dart';

const _uuid = Uuid();

enum FirebasePushStatus {
  uninitialized,
  ready,
  notConfigured,
  permissionDenied,
  error,
}

/// Top-level background FCM handler required by Firebase Messaging on Android & iOS.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp();
    }
  } catch (e) {
    debugPrint('Firebase background init skipped: $e');
  }
}

/// Native Firebase Core + Firebase Messaging SDK service for Android & iOS.
/// Gracefully reports [FirebasePushStatus.notConfigured] if `google-services.json`
/// or `GoogleService-Info.plist` is not yet added to the native project.
class FirebasePushService {
  FirebasePushService({this.testMode = false});

  final bool testMode;

  FirebasePushStatus _status = FirebasePushStatus.uninitialized;
  String? _fcmToken;
  String? _lastError;
  StreamSubscription<String>? _tokenSub;
  StreamSubscription<RemoteMessage>? _foregroundSub;
  StreamSubscription<RemoteMessage>? _openedSub;

  FirebasePushStatus get status => _status;
  String? get fcmToken => _fcmToken;
  String? get lastError => _lastError;

  Future<FirebasePushStatus> initialize({
    void Function(String token)? onTokenReceived,
    void Function(AlertNotification alert)? onForegroundAlert,
    void Function(String deepLinkRoute, String? aquariumId)? onOpenDeepLink,
  }) async {
    if (testMode ||
        kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      _status = FirebasePushStatus.notConfigured;
      return _status;
    }

    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp();
      }
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

      final messaging = FirebaseMessaging.instance;
      final perm = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        criticalAlert: true,
      );

      if (perm.authorizationStatus == AuthorizationStatus.denied) {
        _status = FirebasePushStatus.permissionDenied;
        return _status;
      }

      await messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

      await _tokenSub?.cancel();
      _tokenSub = messaging.onRegistered.listen((newToken) {
        if (newToken.isNotEmpty) {
          _fcmToken = newToken;
          onTokenReceived?.call(newToken);
        }
      });

      await messaging.register();

      await _foregroundSub?.cancel();
      _foregroundSub = FirebaseMessaging.onMessage.listen((msg) {
        final alert = parseRemoteMessageToAlert(msg);
        onForegroundAlert?.call(alert);
      });

      await _openedSub?.cancel();
      _openedSub = FirebaseMessaging.onMessageOpenedApp.listen((msg) {
        final route = msg.data['deepLinkRoute'] as String?;
        final tankId = msg.data['aquariumId'] as String?;
        if (route != null && route.isNotEmpty) {
          onOpenDeepLink?.call(route, tankId);
        }
      });

      final initialMsg = await messaging.getInitialMessage();
      if (initialMsg != null) {
        final route = initialMsg.data['deepLinkRoute'] as String?;
        final tankId = initialMsg.data['aquariumId'] as String?;
        if (route != null && route.isNotEmpty) {
          onOpenDeepLink?.call(route, tankId);
        }
      }

      _status = FirebasePushStatus.ready;
      _lastError = null;
      return _status;
    } catch (e) {
      _lastError = e.toString();
      _status = FirebasePushStatus.notConfigured;
      debugPrint('FirebasePushService init fallback (missing native config): $e');
      return _status;
    }
  }

  /// Registers with Firebase Messaging SDK and awaits the native FCM/FID token.
  Future<String?> fetchNativeToken() async {
    if (testMode) return null;
    if (_status != FirebasePushStatus.ready) {
      await initialize();
    }
    if (_status != FirebasePushStatus.ready) return null;
    if (_fcmToken != null && _fcmToken!.isNotEmpty) return _fcmToken;
    try {
      final messaging = FirebaseMessaging.instance;
      final tokenFuture = messaging.onRegistered.first.timeout(
        const Duration(seconds: 5),
      );
      await messaging.register();
      final token = await tokenFuture;
      _fcmToken = token;
      return token;
    } catch (e) {
      _lastError = e.toString();
      return _fcmToken;
    }
  }

  /// Converts an incoming Google FCM HTTP v1 [RemoteMessage] into an [AlertNotification].
  static AlertNotification parseRemoteMessageToAlert(RemoteMessage message) {
    return parseRawFcmDataToAlert(
      title: message.notification?.title ??
          message.data['title']?.toString() ??
          'Alert AquaSense AI (FCM)',
      body: message.notification?.body ??
          message.data['body']?.toString() ??
          'Otrzymano zdalne powiadomienie z serwera 24/7.',
      data: message.data,
    );
  }

  /// Pure helper for deterministic unit testing of Google FCM v1 payload mapping.
  static AlertNotification parseRawFcmDataToAlert({
    required String title,
    required String body,
    required Map<String, dynamic> data,
  }) {
    final severityRaw = data['severity']?.toString() ?? 'info';
    final tier = switch (severityRaw) {
      'critical' => AlertTier.critical,
      'warning' => AlertTier.warning,
      _ => AlertTier.info,
    };
    final route = data['deepLinkRoute']?.toString() ?? '/dashboard';
    final aquariumId = data['aquariumId']?.toString() ?? 'tank_planted_120';
    final eventId = data['eventId']?.toString();

    return AlertNotification(
      id: (eventId != null && eventId.isNotEmpty)
          ? 'fcm_$eventId'
          : 'fcm_${_uuid.v4()}',
      aquariumId: aquariumId,
      createdAt: DateTime.now(),
      tier: tier,
      sourceModule: route == '/advisor'
          ? AlertSourceModule.videoDisease
          : AlertSourceModule.video24x7,
      titlePl: title,
      messagePl: body,
      deepLinkRoute: route,
    );
  }

  Future<void> dispose() async {
    await _tokenSub?.cancel();
    await _foregroundSub?.cancel();
    await _openedSub?.cancel();
  }
}

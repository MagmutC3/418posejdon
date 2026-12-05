import '../domain/enums.dart';

/// Port: OS-level push notifications.
///
/// Phase 1: `LocalNotificationService` (flutter_local_notifications).
/// Phase 2: FCM/APNs push from the backend, same payload (deep-link route).
abstract interface class NotificationService {
  Future<void> init();
  Future<bool> requestPermission();

  Future<void> show({
    required int id,
    required String title,
    required String body,
    required Severity tier,
    String? deepLink,
  });

  /// Emits deep-link routes when the user taps a notification.
  Stream<String> get onTap;
}

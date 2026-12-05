import '../domain/models.dart';

/// Abstract port for local/push notifications (Phase 1 flutter_local_notifications vs Phase 2 FCM).
abstract interface class NotificationService {
  Future<void> initialize({
    void Function(String? deepLinkRoute)? onTapNotification,
  });

  Future<bool> requestPermissions();

  Future<void> dispatchAlert({
    required AlertNotification alert,
    required NotificationPreferences preferences,
  });
}

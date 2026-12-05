import '../database/app_database.dart';
import '../domain/entities.dart';
import '../domain/enums.dart';
import '../ports/notification_service.dart';
import 'app_settings.dart';

/// Creates in-app alerts (with de-duplication) and mirrors them as OS push
/// notifications according to the user's preferences and quiet hours.
class AlertService {
  AlertService({
    required this.db,
    required this.notifications,
    required this.settings,
    required this.now,
    required this.newId,
  });

  final AppDatabase db;
  final NotificationService notifications;
  final AppSettings Function() settings;
  final DateTime Function() now;
  final String Function() newId;

  /// Encodes aquarium + route into a push payload: `<aquariumId>|<route>`.
  static String payload(String aquariumId, String? route) => '$aquariumId|${route ?? '/pulpit'}';

  static (String, String) parsePayload(String payload) {
    final i = payload.indexOf('|');
    if (i < 0) return ('', payload);
    return (payload.substring(0, i), payload.substring(i + 1));
  }

  Future<AlertNotification?> raise({
    required String aquariumId,
    required Severity tier,
    required AlertSource source,
    required String titlePl,
    required String messagePl,
    String? route,
    String? dedupKey,
    Duration dedupWindow = const Duration(hours: 6),
    bool push = true,
  }) async {
    final t = now();
    if (dedupKey != null) {
      final existing = await db.alertDao.findRecentByKey(dedupKey, t.subtract(dedupWindow));
      if (existing != null) return null;
    }
    final alert = AlertNotification(
      id: newId(),
      aquariumId: aquariumId,
      createdAt: t,
      tier: tier,
      sourceModule: source,
      titlePl: titlePl,
      messagePl: messagePl,
      deepLinkRoute: route,
      isRead: false,
      isAcknowledged: false,
      dedupKey: dedupKey,
    );
    await db.alertDao.upsert(alert);
    if (push && settings().allowsPush(tier, source, t)) {
      final tank = await db.aquariumDao.getById(aquariumId);
      await notifications.show(
        id: alert.id.hashCode & 0x7fffffff,
        title: tank == null ? titlePl : '${tank.name}: $titlePl',
        body: messagePl,
        tier: tier,
        deepLink: payload(aquariumId, route),
      );
    }
    return alert;
  }

  Future<void> markRead(AlertNotification a) => db.alertDao.upsert(a.copyWith(isRead: true));

  Future<void> acknowledge(AlertNotification a, {bool value = true}) =>
      db.alertDao.upsert(a.copyWith(isRead: true, isAcknowledged: value));

  Future<void> snooze(AlertNotification a, Duration d) =>
      db.alertDao.upsert(a.copyWith(isRead: true, snoozedUntil: now().add(d)));

  Future<void> markAllRead() => db.alertDao.markAllRead();

  Future<void> sendTest() => notifications.show(
        id: 1,
        title: 'AquaSense AI – powiadomienie testowe',
        body: 'Powiadomienia działają poprawnie. Alarmy krytyczne pojawią się w ten sam sposób.',
        tier: Severity.info,
        deepLink: payload('', '/powiadomienia'),
      );
}

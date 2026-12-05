import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/router/app_router.dart';
import '../../../core/router/deep_link.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';

/// Notification center: filter by severity / tank, read, acknowledge, snooze.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  Severity? _severity;
  String? _tankId;

  @override
  Widget build(BuildContext context) {
    final alerts = ref.watch(alertsProvider).value ?? const <AlertNotification>[];
    final tanks = ref.watch(aquariumsProvider).value ?? const <Aquarium>[];
    final tankNames = {for (final t in tanks) t.id: t.name};
    final now = ref.watch(clockProvider)();
    final list = alerts
        .where((a) => _severity == null || a.tier == _severity)
        .where((a) => _tankId == null || a.aquariumId == _tankId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final service = ref.read(alertServiceProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(S.notifications),
        actions: [
          IconButton(
            key: const Key('mark_all_read'),
            tooltip: S.markAllRead,
            onPressed: () => service.markAllRead(),
            icon: const Icon(Icons.done_all),
          ),
          IconButton(
            tooltip: S.settings,
            onPressed: () => context.push(Routes.settings),
            icon: const Icon(Icons.tune),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              children: [
                ChoiceChip(label: const Text(S.filterAll), selected: _severity == null, onSelected: (_) => setState(() => _severity = null)),
                for (final s in Severity.values.reversed) ...[
                  const SizedBox(width: 6),
                  ChoiceChip(
                    key: Key('filter_${s.name}'),
                    avatar: StatusDot(context.status.forSeverity(s), size: 8),
                    label: Text(s.pl),
                    selected: _severity == s,
                    onSelected: (_) => setState(() => _severity = _severity == s ? null : s),
                  ),
                ],
                const SizedBox(width: 12),
                DropdownButton<String?>(
                  value: _tankId,
                  underline: const SizedBox.shrink(),
                  hint: const Text(S.allTanks),
                  items: [
                    const DropdownMenuItem<String?>(value: null, child: Text(S.allTanks)),
                    for (final t in tanks) DropdownMenuItem<String?>(value: t.id, child: Text(t.name)),
                  ],
                  onChanged: (v) => setState(() => _tankId = v),
                ),
              ],
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? const EmptyState(icon: Icons.notifications_none, message: S.noAlerts)
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: list.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, i) => _AlertTile(alert: list[i], tankName: tankNames[list[i].aquariumId], now: now),
                  ),
          ),
        ],
      ),
    );
  }
}

class _AlertTile extends ConsumerWidget {
  const _AlertTile({required this.alert, required this.tankName, required this.now});
  final AlertNotification alert;
  final String? tankName;
  final DateTime now;

  IconData get _icon => switch (alert.sourceModule) {
        AlertSource.videoDisease => Icons.coronavirus_outlined,
        AlertSource.videoSpecies => Icons.set_meal_outlined,
        AlertSource.behavior => Icons.directions_run,
        AlertSource.water => Icons.water_drop_outlined,
        AlertSource.sensor => Icons.sensors,
        AlertSource.video247 => Icons.videocam_outlined,
        AlertSource.maintenance => Icons.build_outlined,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = alert;
    final color = context.status.forSeverity(a.tier);
    final service = ref.read(alertServiceProvider);
    final snoozed = a.snoozedUntil != null && a.snoozedUntil!.isAfter(now);
    return Opacity(
      opacity: a.isAcknowledged || snoozed ? 0.6 : 1,
      child: GlassCard(
        key: Key('alert_${a.id}'),
        padding: const EdgeInsets.fromLTRB(12, 12, 4, 8),
        borderColor: a.isRead ? null : color.withValues(alpha: 0.7),
        onTap: () {
          service.markRead(a);
          final route = a.deepLinkRoute;
          if (route != null && route.isNotEmpty) openDeepLink(ref, a.aquariumId, route);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              CircleAvatar(radius: 17, backgroundColor: color.withValues(alpha: 0.15), child: Icon(_icon, size: 18, color: color)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    if (!a.isRead) ...[StatusDot(context.colors.primary, size: 7), const SizedBox(width: 5)],
                    Expanded(
                      child: Text(a.titlePl,
                          style: context.text.titleSmall?.copyWith(fontWeight: a.isRead ? FontWeight.w500 : FontWeight.w800)),
                    ),
                  ]),
                  const SizedBox(height: 2),
                  Text(a.messagePl, style: context.text.bodySmall, maxLines: 3, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  Wrap(spacing: 6, runSpacing: 4, children: [
                    StatusBadge(label: a.tier.pl, color: color, dense: true),
                    if (tankName != null) StatusBadge(label: tankName!, color: context.colors.secondary, dense: true),
                    StatusBadge(label: S.ago(a.createdAt, now), color: context.colors.onSurfaceVariant, icon: Icons.schedule, dense: true),
                    if (a.isAcknowledged)
                      StatusBadge(label: S.acknowledged, color: context.status.healthy, icon: Icons.check, dense: true),
                    if (snoozed)
                      StatusBadge(
                        label: '${S.snoozedUntil} ${S.time(a.snoozedUntil!)}',
                        color: context.colors.onSurfaceVariant,
                        icon: Icons.snooze,
                        dense: true,
                      ),
                  ]),
                ]),
              ),
              PopupMenuButton<String>(
                key: Key('alert_menu_${a.id}'),
                onSelected: (v) {
                  switch (v) {
                    case 'ack':
                      service.acknowledge(a, value: !a.isAcknowledged);
                    case 'read':
                      service.markRead(a);
                    case '2h':
                      service.snooze(a, const Duration(hours: 2));
                      showSnack(context, S.snoozed);
                    case '24h':
                      service.snooze(a, const Duration(hours: 24));
                      showSnack(context, S.snoozed);
                  }
                },
                itemBuilder: (_) => [
                  PopupMenuItem(value: 'ack', child: Text(a.isAcknowledged ? S.unacknowledge : S.acknowledge)),
                  if (!a.isRead) const PopupMenuItem(value: 'read', child: Text(S.markRead)),
                  const PopupMenuItem(value: '2h', child: Text(S.snooze2h)),
                  const PopupMenuItem(value: '24h', child: Text(S.snooze24h)),
                ],
              ),
            ]),
          ],
        ),
      ),
    );
  }
}

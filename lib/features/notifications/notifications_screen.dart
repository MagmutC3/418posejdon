import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/domain/models.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

/// Feature 11: Multi-Tier Notification Center with severity & tank filters,
/// snooze/acknowledge, Quiet Hours settings, and test push notification trigger.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  AlertTier? _tierFilter;
  bool _onlyActiveTank = false;

  @override
  Widget build(BuildContext context) {
    final alertsAsync = ref.watch(allNotificationsProvider);
    final tanks = ref.watch(aquariumsProvider).asData?.value ?? const [];
    final activeTank = ref.watch(activeAquariumProvider);
    final prefs = ref.watch(notificationPrefsProvider);
    final tankById = {for (final t in tanks) t.id: t};

    return PosejdonBackdrop(
      tankType: activeTank?.tankType,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Centrum powiadomień'),
          actions: [
            IconButton(
              tooltip: 'Wyślij testowe powiadomienie',
              icon: const Icon(Icons.notifications_active_outlined),
              onPressed: () async {
                await ref.read(appActionsProvider).sendTestNotification();
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Wysłano testowe powiadomienie lokalne.'),
                  ),
                );
              },
            ),
          ],
        ),
        body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Preferences & Quiet Hours Card
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.tune_rounded,
                        size: 18, color: AppColors.primaryTeal),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Ustawienia alertów i Cisza nocna',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () async {
                        await ref.read(appActionsProvider).sendTestNotification();
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Testowe powiadomienie wysłane.'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.send_rounded, size: 15),
                      label: const Text('Testuj'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    FilterChip(
                      label: const Text('Krytyczne'),
                      selected: prefs.criticalEnabled,
                      onSelected: (v) => ref
                          .read(notificationPrefsProvider.notifier)
                          .update(prefs.copyWith(criticalEnabled: v)),
                    ),
                    FilterChip(
                      label: const Text('Ostrzeżenia'),
                      selected: prefs.warningEnabled,
                      onSelected: (v) => ref
                          .read(notificationPrefsProvider.notifier)
                          .update(prefs.copyWith(warningEnabled: v)),
                    ),
                    FilterChip(
                      label: const Text('Informacje'),
                      selected: prefs.infoEnabled,
                      onSelected: (v) => ref
                          .read(notificationPrefsProvider.notifier)
                          .update(prefs.copyWith(infoEnabled: v)),
                    ),
                  ],
                ),
                const Divider(height: 20),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    'Cisza nocna (${prefs.quietStartHour}:00 – ${prefs.quietEndHour}:00)',
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    'Wycisza powiadomienia ostrzegawcze i informacyjne w nocy',
                    style: TextStyle(fontSize: 12),
                  ),
                  value: prefs.quietHoursEnabled,
                  onChanged: (v) => ref
                      .read(notificationPrefsProvider.notifier)
                      .update(prefs.copyWith(quietHoursEnabled: v)),
                ),
                if (prefs.quietHoursEnabled)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: const Text(
                      'Zawsze przepuszczaj alarmy krytyczne (NH₃, obserwacje zdrowotne, przyducha)',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: prefs.allowCriticalInQuietHours,
                    onChanged: (v) => ref
                        .read(notificationPrefsProvider.notifier)
                        .update(
                          prefs.copyWith(allowCriticalInQuietHours: v ?? true),
                        ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Filter row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('Wszystkie'),
                  selected: _tierFilter == null,
                  onSelected: (_) => setState(() => _tierFilter = null),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Krytyczne'),
                  selected: _tierFilter == AlertTier.critical,
                  onSelected: (_) =>
                      setState(() => _tierFilter = AlertTier.critical),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Ostrzeżenia'),
                  selected: _tierFilter == AlertTier.warning,
                  onSelected: (_) =>
                      setState(() => _tierFilter = AlertTier.warning),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Informacje'),
                  selected: _tierFilter == AlertTier.info,
                  onSelected: (_) =>
                      setState(() => _tierFilter = AlertTier.info),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Tylko aktywne akwarium'),
                  selected: _onlyActiveTank,
                  onSelected: (v) => setState(() => _onlyActiveTank = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          alertsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Błąd wczytywania alertów: $e'),
            data: (alerts) {
              final filtered = alerts.where((a) {
                if (_tierFilter != null && a.tier != _tierFilter) return false;
                if (_onlyActiveTank &&
                    activeTank != null &&
                    a.aquariumId != activeTank.id) {
                  return false;
                }
                return true;
              }).toList();

              if (filtered.isEmpty) {
                return const GlassCard(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('Brak powiadomień spełniających wybrane filtry.'),
                    ),
                  ),
                );
              }

              return Column(
                children: filtered.map((alert) {
                  final color = tierColor(alert.tier);
                  final tank = tankById[alert.aquariumId];
                  final tankName = tank?.name ?? 'Akwarium';
                  final isPriorityTank = tank?.closerMonitoringEnabled ?? false;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: GlassCard(
                      borderColor: alert.isRead
                          ? null
                          : color.withValues(alpha: 0.65),
                      onTap: () async {
                        await ref
                            .read(appActionsProvider)
                            .markNotificationRead(alert);
                        ref
                            .read(selectedAquariumIdProvider.notifier)
                            .select(alert.aquariumId);
                        if (context.mounted) {
                          context.go(alert.deepLinkRoute);
                        }
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              StatusBadge(
                                label: AppStrings.alertTierLabel(alert.tier),
                                color: color,
                              ),
                              if (isPriorityTank)
                                const StatusBadge(
                                  label: 'Priorytet',
                                  color: AppColors.warning,
                                  icon: Icons.star_rounded,
                                ),
                              Text(
                                '$tankName • ${formatTimeAgoPl(alert.createdAt)}',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            alert.titlePl,
                            style: TextStyle(
                              fontWeight: alert.isRead
                                  ? FontWeight.w600
                                  : FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            alert.messagePl,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              if (!alert.isAcknowledged)
                                OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  onPressed: () => ref
                                      .read(appActionsProvider)
                                      .acknowledgeNotification(alert),
                                  icon: const Icon(Icons.check_rounded, size: 15),
                                  label: const Text('Potwierdź'),
                                )
                              else
                                const StatusBadge(
                                  label: 'Potwierdzony',
                                  color: AppColors.healthy,
                                ),
                              if (!alert.isSnoozed) ...[
                                OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  onPressed: () => ref
                                      .read(appActionsProvider)
                                      .snoozeNotification(
                                        alert,
                                        const Duration(hours: 2),
                                      ),
                                  icon: const Icon(Icons.snooze_rounded, size: 15),
                                  label: const Text('Wycisz 2h'),
                                ),
                                OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  onPressed: () => ref
                                      .read(appActionsProvider)
                                      .snoozeNotification(
                                        alert,
                                        const Duration(hours: 24),
                                      ),
                                  child: const Text('24h'),
                                ),
                              ] else
                                const StatusBadge(
                                  label: 'Wyciszony',
                                  color: AppColors.secondaryCyan,
                                ),
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  visualDensity: VisualDensity.compact,
                                  foregroundColor: AppColors.critical,
                                ),
                                onPressed: () => ref
                                    .read(appActionsProvider)
                                    .dismissNotification(alert),
                                icon: const Icon(Icons.close_rounded, size: 15),
                                label: const Text('Odrzuć'),
                              ),
                              FilledButton.tonalIcon(
                                style: FilledButton.styleFrom(
                                  visualDensity: VisualDensity.compact,
                                ),
                                onPressed: () async {
                                  await ref
                                      .read(appActionsProvider)
                                      .markNotificationRead(alert);
                                  ref
                                      .read(selectedAquariumIdProvider.notifier)
                                      .select(alert.aquariumId);
                                  if (context.mounted) {
                                    context.go(alert.deepLinkRoute);
                                  }
                                },
                                icon: const Icon(Icons.open_in_new_rounded,
                                    size: 14),
                                label: const Text('Dowody / szczegóły'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
      ),
    );
  }
}

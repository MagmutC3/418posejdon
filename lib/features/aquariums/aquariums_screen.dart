import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/domain/models.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';
import 'tank_wizard_screen.dart';

/// Feature 8: Multi-Aquarium All-Tanks Overview, Tank CRUD, Theme Toggle & Phase 2 Settings.
class AquariumsScreen extends ConsumerWidget {
  const AquariumsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tanksAsync = ref.watch(aquariumsProvider);
    final selectedId = ref.watch(selectedAquariumIdProvider);
    final themeMode = ref.watch(themeModeProvider);
    final backendCfg = ref.watch(backendConfigProvider);
    final allAlerts =
        ref.watch(allNotificationsProvider).asData?.value ?? const [];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        SectionHeader(
          title: 'Wszystkie Twoje akwaria',
          trailing: FilledButton.icon(
            style: FilledButton.styleFrom(visualDensity: VisualDensity.compact),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const TankWizardScreen(),
                ),
              );
            },
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('Dodaj akwarium'),
          ),
        ),
        const SizedBox(height: 10),

        // Story 2 (Maya): Beginner Setup Assistant Entry Card
        GlassCard(
          borderColor: AppColors.secondaryCyan.withValues(alpha: 0.65),
          onTap: () => context.push('/aquariums/assistant'),
          child: Row(
            children: [
              const Icon(
                Icons.school_rounded,
                color: AppColors.secondaryCyan,
                size: 26,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Asystent startowy',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Opisz plan — sprawdzimy braki i zgodność gatunków.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
        const SizedBox(height: 12),

        tanksAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text('Błąd wczytywania zbiorników: $e'),
          data: (tanks) {
            return Column(
              children: tanks.map((tank) {
                final isSelected = tank.id == selectedId;
                final unreadForTank = allAlerts
                    .where(
                      (a) =>
                          a.aquariumId == tank.id && !a.isRead && !a.isSnoozed,
                    )
                    .length;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _TankOverviewCard(
                    tank: tank,
                    isSelected: isSelected,
                    unreadAlerts: unreadForTank,
                    canDelete: tanks.length > 1,
                  ),
                );
              }).toList(),
            );
          },
        ),
        const SizedBox(height: 16),
        const SectionHeader(title: 'Ustawienia aplikacji i Etap 2'),
        const SizedBox(height: 8),
        GlassCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              SwitchListTile.adaptive(
                secondary: Icon(
                  themeMode == ThemeMode.dark
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                  color: AppColors.primaryTeal,
                ),
                title: const Text('Motyw Deep-Ocean Dark'),
                subtitle: Text(
                  themeMode == ThemeMode.dark
                      ? 'Aktywny ciemny motyw oceaniczny'
                      : 'Aktywny jasny motyw Aqua Light',
                ),
                value: themeMode == ThemeMode.dark,
                onChanged: (_) => ref.read(themeModeProvider.notifier).toggle(),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.science_rounded,
                    color: AppColors.secondaryCyan),
                title: const Text(AppStrings.demoTitle),
                subtitle: const Text(
                  'Wywołaj skok NH₃, ospę rybią na wideo, Auto-ID lub przyduchę',
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.push('/demo'),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.cloud_sync_rounded,
                    color: AppColors.primaryTeal),
                title: const Text('Połączenie z backendem (Etap 2)'),
                subtitle: Text(
                  backendCfg.useProductionBackend
                      ? 'Aktywny: Backend produkcyjny (${backendCfg.backendBaseUrl})'
                      : 'Aktywny: Prototyp lokalny (SQLite + Symulacja AI)',
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.push('/settings/backend'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TankOverviewCard extends ConsumerWidget {
  const _TankOverviewCard({
    required this.tank,
    required this.isSelected,
    required this.unreadAlerts,
    required this.canDelete,
  });

  final Aquarium tank;
  final bool isSelected;
  final int unreadAlerts;
  final bool canDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bundleAsync = ref.watch(tankBundleProvider(tank.id));
    final bundle = bundleAsync.asData?.value;
    final score = bundle?.healthScore;
    final latestWater = bundle?.latestWater;
    final waterCtx = bundle?.waterContextReport;
    final missedReminders = bundle?.missedRemindersCount ?? 0;
    final outageCount = score?.deviceOutages.length ?? 0;

    return GlassCard(
      borderColor: isSelected
          ? AppColors.primaryTeal
          : (outageCount > 0
              ? AppColors.critical.withValues(alpha: 0.6)
              : null),
      onTap: () {
        ref.read(selectedAquariumIdProvider.notifier).select(tank.id);
        ref.read(liveMonitoringProvider.notifier).runOnDemandFrameScan();
        context.go('/dashboard');
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (score != null)
                ArcScoreGauge(
                  value: score.overallScore.toDouble(),
                  maxValue: 100,
                  color: severityColor(score.severity),
                  centerLabel: '${score.overallScore}',
                  subLabel: 'pkt',
                  size: 62,
                )
              else
                const SizedBox(width: 62, height: 62),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            tank.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        if (isSelected)
                          const StatusBadge(
                            label: 'Aktywne',
                            color: AppColors.primaryTeal,
                          ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${AppStrings.tankTypeLabel(tank.tankType)} • ${tank.volumeLiters.round()} L'
                      '${score != null ? ' • ${score.statusPl}' : ''}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (tank.closerMonitoringEnabled)
                          const StatusBadge(
                            label: 'Priorytet',
                            color: AppColors.warning,
                            icon: Icons.star_rounded,
                          ),
                        if (latestWater != null)
                          StatusBadge(
                            label:
                                '${latestWater.tempC.toStringAsFixed(1)}°C • pH ${latestWater.ph.toStringAsFixed(1)}',
                            color: waterCtx?.isStale == true
                                ? AppColors.warning
                                : AppColors.secondaryCyan,
                          )
                        else
                          const StatusBadge(
                            label: 'Brak pomiarów',
                            color: AppColors.warning,
                          ),
                        if (tank.is24x7MonitoringEnabled)
                          const StatusBadge(
                            label: 'Kamera 24/7',
                            color: AppColors.primaryTeal,
                            pulsing: true,
                          )
                        else
                          const StatusBadge(
                            label: 'Bez kamery 24/7',
                            color: AppColors.warning,
                          ),
                        if (outageCount > 0)
                          StatusBadge(
                            label: 'Przerwy urządzeń: $outageCount',
                            color: AppColors.critical,
                            icon: Icons.wifi_off_rounded,
                          ),
                        if (unreadAlerts > 0)
                          StatusBadge(
                            label: 'Alerty: $unreadAlerts',
                            color: AppColors.critical,
                          ),
                        if (missedReminders > 0)
                          StatusBadge(
                            label: 'Zaległe zadania: $missedReminders',
                            color: AppColors.warning,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (waterCtx != null ||
              (score != null &&
                  (score.isDataIncompleteOrUnmonitored ||
                      score.hasDeviceOutage))) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                if (waterCtx != null)
                  StatusBadge(
                    icon: Icons.science_outlined,
                    label: waterCtx.ageLabelPl == null
                        ? 'Brak pomiarów'
                        : 'Pomiar ${waterCtx.ageLabelPl}',
                    color: waterCtx.isStale
                        ? AppColors.warning
                        : AppColors.secondaryCyan,
                  ),
                if (score != null &&
                    (score.isDataIncompleteOrUnmonitored ||
                        score.hasDeviceOutage))
                  Tooltip(
                    message:
                        '${score.monitoringSummaryPl} — brak alertów nie oznacza braku problemów.',
                    triggerMode: TooltipTriggerMode.tap,
                    child: StatusBadge(
                      icon: Icons.visibility_off_outlined,
                      label: 'Brak alertów ≠ brak problemów',
                      color: score.hasDeviceOutage
                          ? AppColors.critical
                          : AppColors.warning,
                    ),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 8),
          Row(
            children: [
              IconButton(
                tooltip: tank.closerMonitoringEnabled
                    ? 'Priorytet włączony'
                    : 'Oznacz jako priorytet',
                onPressed: () => ref
                    .read(appActionsProvider)
                    .toggleCloserMonitoring(tank),
                icon: Icon(
                  tank.closerMonitoringEnabled
                      ? Icons.star_rounded
                      : Icons.star_border_rounded,
                  color: tank.closerMonitoringEnabled
                      ? AppColors.warning
                      : null,
                ),
              ),
              IconButton(
                tooltip: 'Opieka',
                onPressed: () {
                  ref.read(selectedAquariumIdProvider.notifier).select(tank.id);
                  context.go('/water?tab=care');
                },
                icon: const Icon(Icons.event_repeat_rounded),
              ),
              IconButton(
                tooltip: AppStrings.edit,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => TankWizardScreen(existingAquarium: tank),
                    ),
                  );
                },
                icon: const Icon(Icons.edit_outlined),
              ),
              if (canDelete)
                IconButton(
                  tooltip: AppStrings.delete,
                  color: AppColors.critical,
                  onPressed: () => _confirmDelete(context, ref),
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
              const SizedBox(width: 4),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FittedBox(
                    child: FilledButton.tonalIcon(
                      onPressed: () {
                        ref.read(selectedAquariumIdProvider.notifier).select(tank.id);
                        ref
                            .read(liveMonitoringProvider.notifier)
                            .runOnDemandFrameScan();
                        context.go('/dashboard');
                      },
                      icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                      label: const Text('Przełącz'),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Usunąć akwarium?'),
        content: Text(
          'Czy na pewno usunąć "${tank.name}" wraz z jego historią pomiarów i zdarzeń?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.critical),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text(AppStrings.delete),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(appActionsProvider).deleteAquarium(tank.id);
    }
  }
}

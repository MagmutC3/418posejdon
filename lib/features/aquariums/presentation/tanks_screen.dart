import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../application/tank_actions.dart';

/// "Akwaria" tab: All-Tanks overview for rapid triage + settings entry.
class TanksScreen extends ConsumerWidget {
  const TanksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tanks = ref.watch(aquariumsProvider).value ?? const <Aquarium>[];
    final selected = ref.watch(selectedAquariumProvider)?.id;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        SectionHeader(
          '${S.allTanks} (${tanks.length})',
          icon: Icons.grid_view,
          trailing: FilledButton.tonalIcon(
            key: const Key('add_tank_button'),
            onPressed: () => context.push(Routes.newTank),
            icon: const Icon(Icons.add),
            label: const Text(S.addTank),
          ),
        ),
        if (tanks.isEmpty)
          EmptyState(
            icon: Icons.water,
            message: S.noTanks,
            action: FilledButton(onPressed: () => context.push(Routes.newTank), child: const Text(S.addFirstTank)),
          ),
        LayoutBuilder(
          builder: (context, c) {
            final cols = c.maxWidth > 700 ? 3 : (c.maxWidth > 420 ? 2 : 1);
            final w = (c.maxWidth - (cols - 1) * 12) / cols;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final a in tanks) SizedBox(width: w, child: TankOverviewCard(aquarium: a, selected: a.id == selected)),
              ],
            );
          },
        ),
        const SizedBox(height: 20),
        GlassCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: const Text(S.settings),
                subtitle: const Text(S.settingsSubtitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(Routes.settings),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.cloud_outlined),
                title: const Text(S.backendTitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(Routes.backend),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.science_outlined),
                title: const Text(S.demoMode),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(Routes.demo),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class TankOverviewCard extends ConsumerWidget {
  const TankOverviewCard({super.key, required this.aquarium, required this.selected});
  final Aquarium aquarium;
  final bool selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final score = ref.watch(healthScoreProvider(aquarium.id));
    final latest = ref.watch(latestReadingProvider(aquarium.id)).value;
    final alerts = ref.watch(activeAlertsForTankProvider(aquarium.id));
    final critical = alerts.where((a) => a.tier == Severity.critical).length;
    final sensors = ref.watch(sensorsProvider(aquarium.id)).value ?? const <SensorDevice>[];
    final camera = sensors.where((s) => s.sensorType == SensorType.ipCamera).firstOrNull;
    final cameraOn = aquarium.is24x7MonitoringEnabled && (camera == null || camera.status != SensorStatus.offline);
    final color = score == null ? context.status.unknown : context.status.forScore(score.total);

    return GlassCard(
      key: Key('tank_card_${aquarium.id}'),
      borderColor: selected ? context.colors.primary : null,
      onTap: () {
        ref.read(selectedAquariumIdProvider.notifier).select(aquarium.id);
        context.go(Routes.dashboard);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ArcGauge(
                value: (score?.total ?? 0) / 100,
                color: color,
                size: 62,
                stroke: 7,
                center: Text('${score?.total ?? '–'}', style: context.text.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(aquarium.name, style: context.text.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 2),
                    Text('${aquarium.tankType.pl} • ${aquarium.volumeLiters.round()} l',
                        style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (selected) StatusBadge(label: S.activeTank, color: context.colors.primary, dense: true),
                        if (alerts.isEmpty)
                          StatusBadge(label: S.alertsCount(0), color: context.status.healthy, dense: true)
                        else
                          StatusBadge(
                            label: S.alertsCount(alerts.length),
                            color: critical > 0 ? AquaColors.critical : AquaColors.warning,
                            icon: Icons.notifications_active_outlined,
                            dense: true,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (v) async {
                  switch (v) {
                    case 'switch':
                      ref.read(selectedAquariumIdProvider.notifier).select(aquarium.id);
                    case 'edit':
                      context.push(Routes.editTank(aquarium.id));
                    case 'delete':
                      final ok = await confirmDialog(context,
                          title: S.deleteTank, message: S.deleteTankConfirm, confirmLabel: S.delete, destructive: true);
                      if (ok) await ref.read(tankActionsProvider).deleteTank(aquarium.id);
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'switch', child: Text(S.switchTo)),
                  PopupMenuItem(value: 'edit', child: Text(S.edit)),
                  PopupMenuItem(value: 'delete', child: Text(S.delete)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: KpiTile(label: WaterParam.temp.short, value: WaterParam.temp.formatWithUnit(latest?.tempC), icon: Icons.thermostat)),
              Expanded(child: KpiTile(label: WaterParam.ph.short, value: WaterParam.ph.format(latest?.ph), icon: Icons.science_outlined)),
              Expanded(
                child: KpiTile(
                  label: S.camera,
                  value: cameraOn ? S.cameraOn : S.cameraOff,
                  icon: cameraOn ? Icons.videocam : Icons.videocam_off,
                  color: cameraOn ? context.status.aiActive : context.status.unknown,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

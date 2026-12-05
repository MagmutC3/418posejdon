import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../core/domain/health_score_engine.dart';
import '../../core/domain/models.dart';
import '../../core/domain/water_analyzer.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';
import '../video_monitoring/widgets/aquarium_hud_painter.dart';
import '../video_monitoring/widgets/simulated_tank_canvas.dart';
import '../video_monitoring/fish_names.dart';
import '../video_monitoring/widgets/smooth_detections.dart';

const _uuid = Uuid();

/// Feature 6: Unified Aquarium Command Center Dashboard ("Pulpit").
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(liveMonitoringProvider.notifier).ensureRunning();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bundleAsync = ref.watch(activeTankBundleProvider);
    final monitoring = ref.watch(liveMonitoringProvider);

    return bundleAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Błąd wczytywania pulpitu: $e')),
      data: (bundle) {
        if (bundle == null) {
          return const Center(
            child: Text('Dodaj pierwsze akwarium, aby rozpocząć monitoring.'),
          );
        }

        final score = bundle.healthScore;
        final scoreColor = severityColor(score.severity);
        final openRecs = bundle.recommendations
            .where((r) => r.status != RecommendationStatus.resolved)
            .toList();
        final topRec = openRecs.isNotEmpty ? openRecs.first : null;
        final evals = bundle.latestWater == null
            ? const <ParameterEvaluation>[]
            : WaterSafetyAnalyzer.evaluateReading(
                aquarium: bundle.aquarium,
                latest: bundle.latestWater!,
                previous: bundle.previousWater,
                thresholds: bundle.thresholds,
              );
        final keyEvals = evals
            .where(
              (e) =>
                  (bundle.aquarium.isMarine
                          ? const {
                              'tempC',
                              'ph',
                              'salinityPpt',
                              'nh3MgL',
                              'no2MgL',
                              'no3MgL',
                            }
                          : const {
                              'tempC',
                              'ph',
                              'nh3MgL',
                              'no2MgL',
                              'no3MgL',
                              'tdsPpm',
                            })
                      .contains(e.key),
            )
            .toList();

        final latestBeh = bundle.latestBehavior;
        final moodLabel = latestBeh == null
            ? 'Brak danych'
            : (latestBeh.surfaceTimePct > 25
                  ? 'Przyducha / silny stres!'
                  : (latestBeh.anomalyScore > 35
                        ? 'Podwyższony stres'
                        : 'Spokojne i aktywne'));

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            // 0. Always-visible Monitoring & Connectivity Status Banner (Stories 1, 5, 6)
            if (score.hasDeviceOutage ||
                score.isDataIncompleteOrUnmonitored) ...[
              _OutageBanner(score: score),
              const SizedBox(height: 12),
            ],

            // 1. Tank Health Score Card
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 1,
                  ),
                  bottom: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  ArcScoreGauge(
                    value: score.overallScore.toDouble(),
                    maxValue: 100,
                    color: scoreColor,
                    centerLabel: '${score.overallScore}',
                    subLabel: '/ 100',
                    size: 128,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.tankHealthScore,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            StatusBadge(
                              label: score.statusPl,
                              color: scoreColor,
                            ),
                            if (bundle.aquarium.closerMonitoringEnabled)
                              const StatusBadge(
                                label: 'Priorytet',
                                color: AppColors.warning,
                                icon: Icons.star_rounded,
                              ),
                          ],
                        ),
                        // The outage banner above already explains gaps.
                        if (!(score.hasDeviceOutage ||
                            score.isDataIncompleteOrUnmonitored)) ...[
                          const SizedBox(height: 6),
                          Text(
                            score.monitoringSummaryPl,
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          children: [
                            _MiniPill(
                              label: AppStrings.scoreWater,
                              value: '${score.waterScore}',
                            ),
                            _MiniPill(
                              label: AppStrings.scoreBehavior,
                              value: '${score.behaviorScore}',
                            ),
                            _MiniPill(
                              label: AppStrings.scoreVideo,
                              value: '${score.videoHealthScore}',
                            ),
                            _MiniPill(
                              label: AppStrings.scoreSensors,
                              value: '${score.sensorScore}',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // 2. Top Priority Alert / Advisor Card (if any open recommendation)
            if (topRec != null) ...[
              RuleAction(
                onTap: () => context.go('/advisor'),
                accentColor: severityColor(topRec.severity),
                padding: const EdgeInsets.fromLTRB(14, 14, 12, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          size: 18,
                          color: severityColor(topRec.severity),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            AppStrings.activeAlerts,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: severityColor(topRec.severity),
                              fontSize: 12,
                            ),
                          ),
                        ),
                        StatusBadge(
                          label: AppStrings.severityLabel(topRec.severity),
                          color: severityColor(topRec.severity),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      topRec.titlePl,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      topRec.rootCauseExplanationPl,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (topRec.suggestedWaterChangeLiters != null)
                          StatusBadge(
                            label:
                                'Podmiana: ${topRec.suggestedWaterChangeLiters!.toStringAsFixed(0)} L',
                            color: AppColors.secondaryCyan,
                            icon: Icons.water_drop_outlined,
                          ),
                        FilledButton.tonal(
                          style: FilledButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                          ),
                          onPressed: () => context.go('/advisor'),
                          child: const Text(AppStrings.seeActionPlan),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],

            // 3. Live 24/7 Video Preview Tile
            Semantics(
              button: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => context.go('/video'),
                child: Column(
                  children: [
                    SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          SmoothDetectionsBuilder(
                            detections: monitoring.status.latestDetections,
                            builder: (context, frame) => Stack(
                              fit: StackFit.expand,
                              children: [
                                SimulatedTankCanvas(
                                  tankType: bundle.aquarium.tankType,
                                  detections: frame.detections,
                                  poses: frame.poses,
                                ),
                                CustomPaint(
                                  painter: AquariumHudPainter(
                                    detections: frame.detections,
                                    fishNames: fishNamesForFrame(
                                      frame.detections,
                                      bundle.inhabitants,
                                    ),
                                    showSpecies: true,
                                    showDiseases: true,
                                    showBehavior: true,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            top: 10,
                            left: 10,
                            child: StatusBadge(
                              label: monitoring.status.isRunning
                                  ? 'Monitoring 24/7: Aktywny'
                                  : 'Monitoring 24/7: Wstrzymany',
                              color: monitoring.status.isRunning
                                  ? AppColors.primaryTeal
                                  : AppColors.warning,
                              pulsing: monitoring.status.isRunning,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Śledzone obiekty: ${monitoring.status.latestDetections.length}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  monitoring.status.lastCheckAt == null
                                      ? 'Analiza w toku...'
                                      : 'Ostatnia kontrola AI: ${formatTimeAgoPl(monitoring.status.lastCheckAt!)}',
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ],
                            ),
                          ),
                          FilledButton.tonal(
                            style: FilledButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                            ),
                            onPressed: () => context.go('/video'),
                            child: const Text(AppStrings.expandVideo),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),

            // 4. Fish & Behavioral Summary Strip
            RuleAction(
              onTap: () => context.go('/advisor'),
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: Row(
                children: [
                  const Icon(
                    Icons.pets_rounded,
                    color: AppColors.secondaryCyan,
                    size: 28,
                  ),
                  const SizedBox(width: 16),
                  Text(
                    '${bundle.stockingReport.totalAnimals}',
                    style: Theme.of(context).textTheme.headlineMedium
                        ?.copyWith(fontSize: 30, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'OBSADA  /  ${bundle.stockingReport.speciesCount} GATUNKÓW  /  '
                          'OBCIĄŻENIE ${bundle.stockingReport.bioloadPct.toStringAsFixed(0)}%',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Zachowanie: $moodLabel',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // 5. Key Water Parameters Grid
            SectionHeader(
              title: AppStrings.keyWaterParams,
              trailing: TextButton(
                onPressed: () => context.go('/water'),
                child: const Text('Wykresy'),
              ),
            ),
            const SizedBox(height: 6),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: keyEvals.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.65,
              ),
              itemBuilder: (ctx, idx) {
                final item = keyEvals[idx];
                final dotColor = switch (item.status) {
                  ParameterStatus.optimal => AppColors.healthy,
                  ParameterStatus.warning => AppColors.warning,
                  ParameterStatus.critical => AppColors.critical,
                };
                final trendChar = switch (item.trend) {
                  TrendDirection.up => '↑',
                  TrendDirection.down => '↓',
                  TrendDirection.stable => '→',
                };

                return Semantics(
                  button: true,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => context.go('/water'),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(12, 14, 12, 12),
                      decoration: BoxDecoration(
                        color: Theme.of(ctx).brightness == Brightness.dark
                            ? AppColors.darkSurface
                            : AppColors.lightSurface,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: dotColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  item.labelPl,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: Theme.of(ctx).textTheme.labelSmall,
                                ),
                              ),
                              Text(
                                trendChar,
                                style: TextStyle(
                                  color: dotColor,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '${item.value.toStringAsFixed(item.key == 'nh3MgL' || item.key == 'no2MgL' ? 2 : 1)} ${item.unit}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 20,
                            ),
                          ),
                          Text(
                            'Norma: ${item.safeRangeLabelPl}',
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(ctx).textTheme.labelSmall
                                ?.copyWith(fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),

            // 6. Quick Actions Row
            const SectionHeader(title: AppStrings.quickActions),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ActionChip(
                  avatar: const Icon(
                    Icons.science_outlined,
                    size: 16,
                    color: AppColors.primaryTeal,
                  ),
                  label: const Text(AppStrings.qaAddReading),
                  onPressed: () => context.go('/water'),
                ),
                ActionChip(
                  avatar: const Icon(
                    Icons.water_drop_outlined,
                    size: 16,
                    color: AppColors.secondaryCyan,
                  ),
                  label: const Text(AppStrings.qaLogWaterChange),
                  onPressed: () => _quickLogWaterChange(context, bundle),
                ),
                ActionChip(
                  avatar: const Icon(
                    Icons.camera_alt_outlined,
                    size: 16,
                    color: AppColors.primaryTeal,
                  ),
                  label: const Text(AppStrings.qaScanFish),
                  onPressed: () => context.go('/video'),
                ),
                ActionChip(
                  avatar: const Icon(
                    Icons.event_repeat_rounded,
                    size: 16,
                    color: AppColors.secondaryCyan,
                  ),
                  label: Text(
                    bundle.missedRemindersCount > 0
                        ? 'Opieka (${bundle.missedRemindersCount} zaległe)'
                        : 'Harmonogram opieki',
                  ),
                  onPressed: () => context.go('/water?tab=care'),
                ),
                ActionChip(
                  avatar: const Icon(
                    Icons.checklist_rounded,
                    size: 16,
                    color: AppColors.warning,
                  ),
                  label: Text(
                    '${AppStrings.qaSensorTodo} (${bundle.sensorTodos.where((t) => !t.isCompleted).length})',
                  ),
                  onPressed: () => context.go('/water?tab=todo'),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Future<void> _quickLogWaterChange(
    BuildContext context,
    TankBundle bundle,
  ) async {
    double pct = 30;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final liters = (bundle.aquarium.volumeLiters * pct / 100);
          return AlertDialog(
            title: const Text('Zaloguj podmianę wody'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${pct.round()}% = ${liters.toStringAsFixed(0)} L (${bundle.aquarium.name})',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Slider(
                  value: pct,
                  min: 10,
                  max: 60,
                  divisions: 10,
                  label: '${pct.round()}%',
                  onChanged: (v) => setModalState(() => pct = v),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text(AppStrings.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: const Text(AppStrings.save),
              ),
            ],
          );
        },
      ),
    );

    if (confirmed != true) return;
    final liters = (bundle.aquarium.volumeLiters * pct / 100).round();
    await ref
        .read(appActionsProvider)
        .addContextLog(
          UserContextLog(
            id: 'ctx_${_uuid.v4()}',
            aquariumId: bundle.aquarium.id,
            timestamp: DateTime.now(),
            category: ContextCategory.waterChange,
            titlePl: 'Podmiana wody ${pct.round()}% ($liters L)',
            detailsPl: 'Zarejestrowano szybką podmianę wody z poziomu Pulpitu.',
          ),
        );
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Zapisano podmianę wody ${pct.round()}% ($liters L) w dzienniku.',
          ),
        ),
      );
    }
  }
}

class _MiniPill extends StatelessWidget {
  const _MiniPill({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Text(
      '$label  $value',
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}

/// Compact device-outage banner: one row per device instead of sentences.
class _OutageBanner extends ConsumerWidget {
  const _OutageBanner({required this.score});

  final TankHealthScore score;

  static IconData _deviceIcon(String name) {
    final n = name.toLowerCase();
    if (n.contains('temp')) return Icons.thermostat_rounded;
    if (n.contains('ph')) return Icons.science_outlined;
    if (n.contains('tds') || n.contains('ec')) return Icons.bolt_rounded;
    if (n.contains('kamer') || n.contains('wideo')) {
      return Icons.videocam_outlined;
    }
    if (n.contains('wyciek')) return Icons.water_damage_outlined;
    return Icons.sensors_rounded;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = score.hasDeviceOutage
        ? AppColors.critical
        : AppColors.warning;
    final pending = score.deviceOutages
        .where((o) => !o.isAcknowledged)
        .toList();
    final text = Theme.of(context).textTheme;
    return GlassCard(
      borderColor: color.withValues(alpha: 0.75),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                score.hasDeviceOutage
                    ? Icons.wifi_off_rounded
                    : Icons.info_outline_rounded,
                size: 20,
                color: color,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  score.hasDeviceOutage
                      ? 'Przerwa w monitoringu'
                      : 'Niepełne dane',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: color,
                  ),
                ),
              ),
              if (score.deviceOutages.isNotEmpty)
                StatusBadge(
                  label: '${score.deviceOutages.length} urz.',
                  color: color,
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Brak danych ≠ zdrowy zbiornik. To problem łączności, nie awaria akwarium.',
            style: text.labelSmall,
          ),
          if (score.deviceOutages.isNotEmpty) ...[
            const SizedBox(height: 8),
            for (final o in score.deviceOutages)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color:
                            (o.isAcknowledged ? AppColors.secondaryCyan : color)
                                .withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _deviceIcon(o.deviceNamePl),
                        size: 16,
                        color: o.isAcknowledged
                            ? AppColors.secondaryCyan
                            : color,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Tooltip(
                        message: o.reasonPl,
                        triggerMode: TooltipTriggerMode.tap,
                        child: Text(
                          o.deviceNamePl,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      Icons.schedule_rounded,
                      size: 12,
                      color: text.labelSmall?.color,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      formatTimeAgoPl(o.lastReceivedAt).replaceAll(' temu', ''),
                      style: text.labelSmall,
                    ),
                    const SizedBox(width: 2),
                    if (o.isAcknowledged)
                      const Padding(
                        padding: EdgeInsets.all(8),
                        child: Icon(
                          Icons.check_circle_rounded,
                          size: 20,
                          color: AppColors.secondaryCyan,
                        ),
                      )
                    else
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        tooltip: 'Potwierdź przerwę',
                        onPressed: () => ref
                            .read(appActionsProvider)
                            .acknowledgeDeviceOutage(o.deviceId),
                        icon: const Icon(
                          Icons.check_circle_outline_rounded,
                          size: 20,
                        ),
                      ),
                  ],
                ),
              ),
          ],
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                  ),
                  onPressed: () => context.go('/water?tab=sensors'),
                  icon: const Icon(Icons.sensors_rounded, size: 16),
                  label: const Text('Urządzenia'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                  ),
                  onPressed: pending.isEmpty
                      ? () => context.go('/water')
                      : () {
                          for (final o in pending) {
                            ref
                                .read(appActionsProvider)
                                .acknowledgeDeviceOutage(o.deviceId);
                          }
                        },
                  icon: Icon(
                    pending.isEmpty
                        ? Icons.science_outlined
                        : Icons.done_all_rounded,
                    size: 16,
                  ),
                  label: Text(pending.isEmpty ? 'Pomiar ręczny' : 'Potwierdź'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

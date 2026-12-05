import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../core/domain/models.dart';
import '../../core/domain/water_analyzer.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';
import '../video_monitoring/widgets/aquarium_hud_painter.dart';
import '../video_monitoring/widgets/simulated_tank_canvas.dart';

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
              (e) => (bundle.aquarium.isMarine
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

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 280),
          child: ListView(
            key: ValueKey(bundle.aquarium.id),
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
            children: [
              // 0. Always-visible Monitoring & Connectivity Status Banner (Stories 1, 5, 6)
              if (score.hasDeviceOutage ||
                  score.isDataIncompleteOrUnmonitored) ...[
                GlassCard(
                  borderColor: score.hasDeviceOutage
                      ? AppColors.critical.withValues(alpha: 0.75)
                      : AppColors.warning.withValues(alpha: 0.75),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            score.hasDeviceOutage
                                ? Icons.wifi_off_rounded
                                : Icons.info_outline_rounded,
                            size: 18,
                            color: score.hasDeviceOutage
                                ? AppColors.critical
                                : AppColors.warning,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              score.hasDeviceOutage
                                  ? 'Przerwa w monitoringu urządzeń (problem łączności ≠ awaria akwarium)'
                                  : 'Niepełne lub nieaktualne dane monitoringu',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                                color: score.hasDeviceOutage
                                    ? AppColors.critical
                                    : AppColors.warning,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Brak bieżących danych nie oznacza, że zbiornik jest zdrowy ani stale monitorowany.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      if (score.deviceOutages.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        ...score.deviceOutages.map(
                          (o) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  '• ${o.deviceNamePl}: ${o.reasonPl} (ostatni sygnał: ${formatTimeAgoPl(o.lastReceivedAt)})',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                if (!o.isAcknowledged)
                                  OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    onPressed: () => ref
                                        .read(appActionsProvider)
                                        .acknowledgeDeviceOutage(o.deviceId),
                                    child: const Text('Potwierdź przerwę'),
                                  )
                                else
                                  const StatusBadge(
                                    label: 'Potwierdzono',
                                    color: AppColors.secondaryCyan,
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          FilledButton.tonalIcon(
                            style: FilledButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                            ),
                            onPressed: () => context.go('/water?tab=sensors'),
                            icon: const Icon(Icons.sensors_rounded, size: 15),
                            label: const Text('Sprawdź urządzenia'),
                          ),
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                            ),
                            onPressed: () => context.go('/water'),
                            icon: const Icon(Icons.science_outlined, size: 15),
                            label: const Text('Dodaj pomiar ręczny'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
              ],

              // 1. Hero Combined Live-Tank Preview + Health Score Summary Card (Reference Screen 3 Composition)
              GlassCard(
                padding: EdgeInsets.zero,
                radius: 26,
                borderColor: scoreColor.withValues(alpha: 0.32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Rounded Live 24/7 Aquarium Canvas with Frosted Glass HUD
                    InkWell(
                      onTap: () => context.go('/video'),
                      child: SizedBox(
                        height: 156,
                        width: double.infinity,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            SimulatedTankCanvas(
                              tankType: bundle.aquarium.tankType,
                              detections: monitoring.status.latestDetections,
                            ),
                            CustomPaint(
                              painter: AquariumHudPainter(
                                detections: monitoring.status.latestDetections,
                                showSpecies: true,
                                showDiseases: true,
                                showBehavior: true,
                              ),
                            ),
                            // Subtle bottom gradient vignette for crisp legibility
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 0,
                              height: 54,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.48),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 10,
                              left: 10,
                              right: 10,
                              child: Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                alignment: WrapAlignment.spaceBetween,
                                children: [
                                  StatusBadge(
                                    label: monitoring.status.isRunning
                                        ? 'Monitoring 24/7: Aktywny'
                                        : 'Monitoring 24/7: Wstrzymany',
                                    color: monitoring.status.isRunning
                                        ? AppColors.primaryTeal
                                        : AppColors.warning,
                                    pulsing: monitoring.status.isRunning,
                                    frostedDark: true,
                                  ),
                                  if (bundle.aquarium.closerMonitoringEnabled)
                                    const StatusBadge(
                                      label: 'Priorytet',
                                      color: AppColors.warning,
                                      icon: Icons.star_rounded,
                                      frostedDark: true,
                                    ),
                                ],
                              ),
                            ),
                            Positioned(
                              left: 12,
                              right: 12,
                              bottom: 10,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Śledzone obiekty: ${monitoring.status.latestDetections.length}'
                                      '${monitoring.status.lastCheckAt == null ? '' : ' • ${formatTimeAgoPl(monitoring.status.lastCheckAt!)}'}',
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: 0.22),
                                      borderRadius: BorderRadius.circular(18),
                                      border: Border.all(
                                        color:
                                            Colors.white.withValues(alpha: 0.35),
                                      ),
                                    ),
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.fullscreen_rounded,
                                          size: 14,
                                          color: Colors.white,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          AppStrings.expandVideo,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Crisp Floating White Health Summary Section
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              ArcScoreGauge(
                                value: score.overallScore.toDouble(),
                                maxValue: 100,
                                color: scoreColor,
                                centerLabel: '${score.overallScore}',
                                subLabel: '/ 100',
                                size: 94,
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppStrings.tankHealthScore,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                          ),
                                    ),
                                    const SizedBox(height: 5),
                                    StatusBadge(
                                      label: score.statusPl,
                                      color: scoreColor,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      score.monitoringSummaryPl,
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          // Clean 4-column tabular stat strip (Reference Screen 3 rhythm)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest
                                  .withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                _HeroMetricCol(
                                  label: AppStrings.scoreWater,
                                  value: '${score.waterScore}',
                                ),
                                _HeroMetricCol(
                                  label: AppStrings.scoreBehavior,
                                  value: '${score.behaviorScore}',
                                  showDivider: true,
                                ),
                                _HeroMetricCol(
                                  label: AppStrings.scoreVideo,
                                  value: '${score.videoHealthScore}',
                                  showDivider: true,
                                ),
                                _HeroMetricCol(
                                  label: AppStrings.scoreSensors,
                                  value: '${score.sensorScore}',
                                  showDivider: true,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 2. Circular Illustrated Quick Actions Strip (Reference Screen 2 "Browse by activity")
              const SectionHeader(title: AppStrings.quickActions),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _QuickCircleAction(
                      label: 'Pomiar',
                      icon: Icons.science_rounded,
                      colors: const [Color(0xFF38BDF8), AppColors.oceanBlue],
                      onTap: () => context.go('/water'),
                    ),
                    _QuickCircleAction(
                      label: 'Podmiana',
                      icon: Icons.water_drop_rounded,
                      colors: const [Color(0xFF2DD4BF), AppColors.primaryTealDark],
                      onTap: () => _quickLogWaterChange(context, bundle),
                    ),
                    _QuickCircleAction(
                      label: 'Wideo AI',
                      icon: Icons.videocam_rounded,
                      colors: const [Color(0xFF818CF8), AppColors.reefIndigo],
                      onTap: () => context.go('/video'),
                    ),
                    _QuickCircleAction(
                      label: 'Opieka',
                      icon: Icons.event_repeat_rounded,
                      colors: const [Color(0xFFFB923C), Color(0xFFEA580C)],
                      badgeCount: bundle.missedRemindersCount,
                      onTap: () => context.go('/water?tab=care'),
                    ),
                    _QuickCircleAction(
                      label: 'To-Do',
                      icon: Icons.checklist_rounded,
                      colors: const [Color(0xFF34D399), Color(0xFF059669)],
                      badgeCount: bundle.sensorTodos
                          .where((t) => !t.isCompleted)
                          .length,
                      onTap: () => context.go('/water?tab=todo'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 3. Top Priority Alert / Advisor Card (if any open recommendation)
              if (topRec != null) ...[
                GlassCard(
                  borderColor:
                      severityColor(topRec.severity).withValues(alpha: 0.65),
                  onTap: () => context.go('/advisor'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: severityColor(topRec.severity)
                                  .withValues(alpha: 0.14),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.auto_awesome_rounded,
                              size: 16,
                              color: severityColor(topRec.severity),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              AppStrings.activeAlerts,
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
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
                      const SizedBox(height: 10),
                      Text(
                        topRec.titlePl,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 14.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        topRec.rootCauseExplanationPl,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (topRec.suggestedWaterChangeLiters != null)
                            StatusBadge(
                              label:
                                  'Podmiana: ${topRec.suggestedWaterChangeLiters!.toStringAsFixed(0)} L',
                              color: AppColors.oceanBlue,
                              icon: Icons.water_drop_outlined,
                            ),
                          FilledButton.icon(
                            style: FilledButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                            ),
                            onPressed: () => context.go('/advisor'),
                            icon: const Icon(
                              Icons.arrow_forward_rounded,
                              size: 15,
                            ),
                            label: const Text(AppStrings.seeActionPlan),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
              ],

              // 4. Fish & Behavioral Summary Strip
              GlassCard(
                onTap: () => context.go('/advisor'),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.oceanBlue.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.set_meal_rounded,
                        color: AppColors.oceanBlue,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Obsada: ${bundle.stockingReport.totalAnimals} szt. (${bundle.stockingReport.speciesCount} gat.) • Bioload ${bundle.stockingReport.bioloadPct.toStringAsFixed(0)}%',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                              fontFeatures: AppTextStyles.tabular,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Nastrój behawioralny: $moodLabel',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 5. Key Water Parameters Grid with SafeZoneRangeBar
              SectionHeader(
                title: AppStrings.keyWaterParams,
                trailing: TextButton(
                  onPressed: () => context.go('/water'),
                  child: const Text('Wykresy'),
                ),
              ),
              const SizedBox(height: 8),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: keyEvals.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.62,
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
                  return GlassCard(
                    padding: const EdgeInsets.fromLTRB(12, 11, 12, 10),
                    radius: 20,
                    borderColor: item.status == ParameterStatus.optimal
                        ? null
                        : dotColor.withValues(alpha: 0.65),
                    onTap: () => context.go('/water'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.labelPl,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(ctx)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                            Text(
                              trendChar,
                              style: TextStyle(
                                color: dotColor,
                                fontWeight: FontWeight.w900,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '${item.value.toStringAsFixed(item.key == 'nh3MgL' || item.key == 'no2MgL' ? 2 : 1)} ${item.unit}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 17.5,
                            letterSpacing: -0.4,
                            fontFeatures: AppTextStyles.tabular,
                          ),
                        ),
                        SafeZoneRangeBar(
                          normalizedPosition:
                              estimateRangeBarPosition(item.value, item.key),
                          statusColor: dotColor,
                        ),
                        Text(
                          'Norma: ${item.safeRangeLabelPl}',
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(ctx).textTheme.labelSmall?.copyWith(
                                fontSize: 9.5,
                              ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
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
    await ref.read(appActionsProvider).addContextLog(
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
          content: Text('Zapisano podmianę wody ${pct.round()}% ($liters L) w dzienniku.'),
        ),
      );
    }
  }
}

class _HeroMetricCol extends StatelessWidget {
  const _HeroMetricCol({
    required this.label,
    required this.value,
    this.showDivider = false,
  });

  final String label;
  final String value;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: showDivider
            ? BoxDecoration(
                border: Border(
                  left: BorderSide(
                    color: Theme.of(context).dividerColor.withValues(alpha: 0.7),
                    width: 1,
                  ),
                ),
              )
            : null,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                fontFeatures: AppTextStyles.tabular,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickCircleAction extends StatelessWidget {
  const _QuickCircleAction({
    required this.label,
    required this.icon,
    required this.colors,
    required this.onTap,
    this.badgeCount = 0,
  });

  final String label;
  final IconData icon;
  final List<Color> colors;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: SizedBox(
          width: 64,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Badge(
                isLabelVisible: badgeCount > 0,
                label: Text('$badgeCount'),
                backgroundColor: AppColors.critical,
                child: Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: colors,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: colors.last.withValues(alpha: 0.30),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Icon(icon, color: Colors.white, size: 24),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

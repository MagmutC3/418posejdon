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
import '../../context_journal/presentation/journal_sheets.dart';
import '../../video_monitoring/application/monitoring.dart';
import '../../video_monitoring/domain/behavior_deviation_detector.dart';
import '../../video_monitoring/presentation/aquarium_viewport.dart';
import '../../video_monitoring/presentation/detection_sheets.dart';
import '../../video_monitoring/presentation/video_screen.dart';
import '../../water_parameters/domain/water_safety_analyzer.dart';
import '../../water_parameters/presentation/reading_sheets.dart';

/// "Pulpit": unified command center for the selected aquarium.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = ref.watch(selectedAquariumProvider);
    if (a == null) {
      return EmptyState(
        icon: Icons.water,
        message: S.noTanks,
        action: FilledButton(onPressed: () => context.push(Routes.newTank), child: const Text(S.addFirstTank)),
      );
    }
    return ListView(
      key: const Key('dashboard_list'),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        _HealthCard(aquarium: a),
        const SizedBox(height: 12),
        _LiveTile(aquarium: a),
        const SizedBox(height: 12),
        DiscoveryBanners(aquariumId: a.id),
        _AlertsCard(aquarium: a),
        const SectionHeader(S.keyParameters, icon: Icons.water_drop_outlined),
        _ParamsGrid(aquarium: a),
        const SectionHeader(S.fishSummary, icon: Icons.set_meal_outlined),
        _FishStrip(aquarium: a),
        const SectionHeader(S.quickActions, icon: Icons.bolt),
        _QuickActions(aquarium: a),
      ],
    );
  }
}

class _HealthCard extends ConsumerWidget {
  const _HealthCard({required this.aquarium});
  final Aquarium aquarium;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final h = ref.watch(healthScoreProvider(aquarium.id));
    final color = h == null ? context.status.unknown : context.status.forScore(h.total);
    Widget pill(String label, int? v) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: context.status.surface2,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: context.status.border),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            StatusDot(v == null ? context.status.unknown : context.status.forScore(v), size: 7),
            const SizedBox(width: 6),
            Flexible(child: Text(label, style: context.text.labelSmall, overflow: TextOverflow.ellipsis)),
            const SizedBox(width: 4),
            Text('${v ?? '–'}', style: context.text.labelMedium?.copyWith(fontWeight: FontWeight.w800)),
          ]),
        );
    return GlassCard(
      child: Row(
        children: [
          ArcGauge(
            value: (h?.total ?? 0) / 100,
            color: color,
            size: 118,
            center: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('${h?.total ?? '–'}',
                  key: const Key('health_score_value'),
                  style: context.text.displaySmall?.copyWith(fontWeight: FontWeight.w800, color: color)),
              Text('/100', style: context.text.labelSmall),
            ]),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(S.healthScore, style: context.text.titleMedium),
                const SizedBox(height: 4),
                if (h != null) StatusBadge.severity(h.severity, label: h.severity.statusPl, dense: true),
                const SizedBox(height: 10),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  pill(S.healthWater, h?.water),
                  pill(S.healthBehavior, h?.behavior),
                  pill(S.healthVideo, h?.video),
                  pill(S.healthSensors, h?.sensors),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LiveTile extends ConsumerWidget {
  const _LiveTile({required this.aquarium});
  final Aquarium aquarium;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final m = ref.watch(monitoringProvider);
    final scene = ref.watch(simulatedSceneProvider(aquarium.id));
    return GlassCard(
      padding: const EdgeInsets.all(10),
      onTap: () => context.go(Routes.video),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 8,
            child: AquariumViewport(
              aquariumId: aquarium.id,
              compact: true,
              overlays: [
                Positioned(
                  left: 8,
                  top: 8,
                  child: PulsingAiBadge(active: m.running, label: m.running ? S.monitoringActive : S.monitoringPaused),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: KpiTile(label: S.trackedFish, value: '${scene.fish.length}', icon: Icons.set_meal)),
              Expanded(
                child: KpiTile(
                  label: S.lastAiCheck,
                  value: m.lastAnalysisAt == null ? '—' : S.time(m.lastAnalysisAt!),
                  icon: Icons.auto_awesome,
                ),
              ),
              TextButton.icon(
                onPressed: () => context.go(Routes.video),
                icon: const Icon(Icons.open_in_full, size: 18),
                label: const Text(S.openVideo),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AlertsCard extends ConsumerWidget {
  const _AlertsCard({required this.aquarium});
  final Aquarium aquarium;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alerts = ref.watch(activeAlertsForTankProvider(aquarium.id));
    final recs = (ref.watch(recommendationsProvider(aquarium.id)).value ?? const <AdvisorRecommendation>[])
        .where((r) => r.status != RecommendationStatus.resolved)
        .toList()
      ..sort((a, b) => b.severity.index.compareTo(a.severity.index));
    final top = recs.firstOrNull;
    if (alerts.isEmpty && top == null) {
      return GlassCard(
        child: Row(children: [
          Icon(Icons.verified, color: context.status.healthy),
          const SizedBox(width: 10),
          const Expanded(child: Text(S.noActiveAlerts)),
        ]),
      );
    }
    final worst = [...alerts.map((a) => a.tier), ?top?.severity].fold(Severity.info, (s, x) => x.index > s.index ? x : s);
    final color = context.status.forSeverity(worst);
    return GlassCard(
      borderColor: color.withValues(alpha: 0.7),
      color: color.withValues(alpha: 0.06),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(worst == Severity.critical ? Icons.error : Icons.warning_amber_rounded, color: color),
            const SizedBox(width: 8),
            Expanded(child: Text(S.activeAlerts, style: context.text.titleMedium)),
            StatusBadge.severity(worst, label: worst.statusPl, dense: true),
          ]),
          if (top != null) ...[
            const SizedBox(height: 12),
            Text(S.topPriority, style: context.text.labelMedium?.copyWith(color: context.colors.onSurfaceVariant)),
            const SizedBox(height: 2),
            Text(top.titlePl, style: context.text.titleSmall),
            if (top.suggestedWaterChangeLiters != null)
              Text('${S.waterChange}: ${S.waterChangeCalc(top.suggestedWaterChangePct!, top.suggestedWaterChangeLiters!)}',
                  style: context.text.bodySmall),
            const SizedBox(height: 8),
            FilledButton.icon(
              key: const Key('see_action_plan'),
              onPressed: () => context.push(Routes.recommendation(top.id)),
              icon: const Icon(Icons.checklist),
              label: const Text(S.seeActionPlan),
            ),
          ],
          if (alerts.isNotEmpty) ...[
            const SizedBox(height: 10),
            for (final al in alerts.take(3))
              InkWell(
                onTap: () {
                  ref.read(alertServiceProvider).markRead(al);
                  openDeepLink(ref, al.aquariumId, al.deepLinkRoute);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(children: [
                    StatusDot(context.status.forSeverity(al.tier), size: 8),
                    const SizedBox(width: 8),
                    Expanded(child: Text(al.titlePl, maxLines: 1, overflow: TextOverflow.ellipsis)),
                    const Icon(Icons.chevron_right, size: 18),
                  ]),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _ParamsGrid extends ConsumerWidget {
  const _ParamsGrid({required this.aquarium});
  final Aquarium aquarium;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final latest = ref.watch(latestReadingProvider(aquarium.id)).value;
    final history = ref.watch(readingsProvider((aquarium.id, 1))).value ?? const <WaterReading>[];
    final thresholds = ref.watch(thresholdsProvider(aquarium.id));
    if (thresholds == null) return const SizedBox.shrink();
    final params = aquarium.isMarine
        ? const [WaterParam.temp, WaterParam.ph, WaterParam.nh3, WaterParam.no2, WaterParam.no3, WaterParam.salinity]
        : const [WaterParam.temp, WaterParam.ph, WaterParam.nh3, WaterParam.no2, WaterParam.no3, WaterParam.tds];
    return LayoutBuilder(builder: (context, c) {
      final w = (c.maxWidth - 16) / 3;
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final p in params)
            SizedBox(
              width: w,
              child: _ParamCard(
                param: p,
                value: latest?.valueOf(p),
                status: WaterSafetyAnalyzer.evaluate(p, latest?.valueOf(p), thresholds[p], marine: aquarium.isMarine),
                trend: WaterSafetyAnalyzer.trend(history.map((r) => r.valueOf(p)).whereType<double>().toList(), rangeSpan: thresholds[p].span),
                onTap: () => context.go(Routes.waterSeg(0)),
              ),
            ),
        ],
      );
    });
  }
}

class _ParamCard extends StatelessWidget {
  const _ParamCard({required this.param, required this.value, required this.status, required this.trend, this.onTap});
  final WaterParam param;
  final double? value;
  final ParamStatus status;
  final Trend trend;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = context.status.forStatus(status);
    return GlassCard(
      padding: const EdgeInsets.all(10),
      onTap: onTap,
      borderColor: status == ParamStatus.critical || status == ParamStatus.warning ? color.withValues(alpha: 0.7) : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            StatusDot(color, size: 7),
            const SizedBox(width: 5),
            Expanded(child: Text(param.short, style: context.text.labelMedium, overflow: TextOverflow.ellipsis)),
            TrendArrow(trend, color: color),
          ]),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(param.format(value), style: context.text.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          ),
          Text(param.unit.isEmpty ? ' ' : param.unit, style: context.text.labelSmall?.copyWith(color: context.colors.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _FishStrip extends ConsumerWidget {
  const _FishStrip({required this.aquarium});
  final Aquarium aquarium;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stock = ref.watch(stockProvider(aquarium.id));
    final fish = stock.where((e) => e.species.category == SpeciesCategory.fish).fold<int>(0, (s, e) => s + e.quantity);
    final assessment = BehaviorDeviationDetector.assess(ref.watch(latestBehaviorProvider(aquarium.id)));
    final (moodLabel, moodColor) = switch (assessment.mood) {
      BehaviorMood.calm => (S.moodCalm, context.status.healthy),
      BehaviorMood.active => (S.moodActive, context.colors.secondary),
      BehaviorMood.stressed => (S.moodStressed, context.status.warning),
    };
    return GlassCard(
      onTap: () => context.go('${Routes.video}?seg=1'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: KpiTile(label: S.fishCount, value: '$fish', icon: Icons.set_meal)),
              Expanded(child: KpiTile(label: S.speciesCount, value: '${stock.length}', icon: Icons.category_outlined)),
              Expanded(child: KpiTile(label: S.mood, value: moodLabel, icon: Icons.mood, color: moodColor)),
            ],
          ),
          const SizedBox(height: 10),
          BehaviorPanelChips(aquariumId: aquarium.id),
        ],
      ),
    );
  }
}

/// Compact behavior status chips (shared with the behavior tab).
class BehaviorPanelChips extends ConsumerWidget {
  const BehaviorPanelChips({super.key, required this.aquariumId});
  final String aquariumId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = BehaviorDeviationDetector.assess(ref.watch(latestBehaviorProvider(aquariumId)));
    final labels = {
      BehaviorSignal.activity: S.behActivity,
      BehaviorSignal.surfaceGasping: S.behGasping,
      BehaviorSignal.flashing: S.behFlashing,
      BehaviorSignal.aggression: S.behAggression,
    };
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final e in labels.entries)
          if (a.statuses[e.key] != null)
            StatusBadge(
              label: '${e.value}: ${a.statuses[e.key] == ParamStatus.ok ? (e.key == BehaviorSignal.activity ? S.behNormal : S.behNone) : S.behElevated}',
              color: context.status.forStatus(a.statuses[e.key]!),
              dense: true,
            ),
      ],
    );
  }
}

class _QuickActions extends ConsumerWidget {
  const _QuickActions({required this.aquarium});
  final Aquarium aquarium;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Widget action(Key key, IconData icon, String label, VoidCallback onTap) => Expanded(
          child: GlassCard(
            key: key,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
            onTap: onTap,
            child: Column(children: [
              Icon(icon, color: context.colors.primary),
              const SizedBox(height: 6),
              Text(label, textAlign: TextAlign.center, maxLines: 2, style: context.text.labelSmall),
            ]),
          ),
        );
    return Row(
      children: [
        action(const Key('qa_reading'), Icons.add_chart, S.qaAddReading, () => showManualReadingSheet(context, aquarium)),
        const SizedBox(width: 8),
        action(const Key('qa_water_change'), Icons.water, S.qaWaterChange, () => showWaterChangeSheet(context, aquarium)),
        const SizedBox(width: 8),
        action(const Key('qa_scan'), Icons.document_scanner_outlined, S.qaScanFish, () async {
          final dets = await ref.read(monitoringProvider.notifier).analyzeNow();
          if (context.mounted) await showScanResults(context, aquarium.id, dets);
        }),
        const SizedBox(width: 8),
        action(const Key('qa_todo'), Icons.checklist, S.qaSensorTodo, () => context.go(Routes.waterSeg(2))),
      ],
    );
  }
}

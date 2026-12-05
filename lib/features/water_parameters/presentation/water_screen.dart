import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../sensors/presentation/sensors_view.dart';
import '../../sensors/presentation/todo_view.dart';
import '../domain/threshold_calculator.dart';
import '../domain/water_safety_analyzer.dart';
import 'reading_sheets.dart';

/// "Woda i Sensory": parameters with species-aware safe zones, sensors, to-dos.
class WaterScreen extends ConsumerStatefulWidget {
  const WaterScreen({super.key, this.segment});
  final int? segment;

  @override
  ConsumerState<WaterScreen> createState() => _WaterScreenState();
}

class _WaterScreenState extends ConsumerState<WaterScreen> {
  int _seg = 0;

  @override
  void initState() {
    super.initState();
    _seg = (widget.segment ?? 0).clamp(0, 2);
  }

  @override
  void didUpdateWidget(covariant WaterScreen old) {
    super.didUpdateWidget(old);
    if (widget.segment != null && widget.segment != old.segment) _seg = widget.segment!.clamp(0, 2);
  }

  @override
  Widget build(BuildContext context) {
    final a = ref.watch(selectedAquariumProvider);
    if (a == null) return const EmptyState(icon: Icons.water_drop_outlined, message: S.noTanks);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<int>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: 0, label: Text(S.segParams), icon: Icon(Icons.water_drop_outlined)),
                ButtonSegment(value: 1, label: Text(S.segSensors), icon: Icon(Icons.sensors)),
                ButtonSegment(value: 2, label: Text(S.segTodo), icon: Icon(Icons.checklist)),
              ],
              selected: {_seg},
              onSelectionChanged: (s) => setState(() => _seg = s.first),
            ),
          ),
        ),
        Expanded(
          child: switch (_seg) {
            0 => _ParamsView(aquarium: a),
            1 => SensorsView(aquarium: a),
            _ => TodoView(aquarium: a),
          },
        ),
      ],
    );
  }
}

class _ParamsView extends ConsumerStatefulWidget {
  const _ParamsView({required this.aquarium});
  final Aquarium aquarium;

  @override
  ConsumerState<_ParamsView> createState() => _ParamsViewState();
}

class _ParamsViewState extends ConsumerState<_ParamsView> {
  WaterParam _param = WaterParam.no3;
  int _days = 1;

  @override
  Widget build(BuildContext context) {
    final a = widget.aquarium;
    final thresholds = ref.watch(thresholdsProvider(a.id));
    final latest = ref.watch(latestReadingProvider(a.id)).value;
    final history = ref.watch(readingsProvider((a.id, _days))).value ?? const <WaterReading>[];
    final trendHistory = ref.watch(readingsProvider((a.id, 1))).value ?? const <WaterReading>[];
    if (thresholds == null) return const Center(child: CircularProgressIndicator());
    final visible = ThresholdCalculator.visibleParams(a);
    if (!visible.contains(_param)) _param = visible.first;
    final evals = WaterSafetyAnalyzer.evaluateAll(aquarium: a, latest: latest, history: trendHistory, thresholds: thresholds);
    final sel = evals.firstWhere((e) => e.param == _param);
    final color = context.status.forStatus(sel.status);
    final derived = thresholds.speciesDerived.contains(_param);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        // Parameter selector chips with live values.
        SizedBox(
          height: 64,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: evals.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final e = evals[i];
              final selected = e.param == _param;
              final c = context.status.forStatus(e.status);
              final highlightCo2 = e.param == WaterParam.co2 && a.co2Enabled;
              return InkWell(
                key: Key('param_chip_${e.param.name}'),
                borderRadius: BorderRadius.circular(14),
                onTap: () => setState(() => _param = e.param),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected ? c.withValues(alpha: 0.16) : context.status.surface2,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: selected ? c : (highlightCo2 ? context.colors.secondary : context.status.border),
                      width: selected || highlightCo2 ? 1.6 : 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(mainAxisSize: MainAxisSize.min, children: [
                        StatusDot(c, size: 7),
                        const SizedBox(width: 5),
                        Text(e.param.short, style: context.text.labelMedium),
                      ]),
                      const SizedBox(height: 2),
                      Text(e.param.formatWithUnit(e.value),
                          style: context.text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(child: Text(_param.pl, style: context.text.titleMedium)),
                StatusBadge(label: sel.status.pl, color: color, dense: true),
              ]),
              const SizedBox(height: 4),
              Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(_param.format(sel.value),
                    style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w800, color: color)),
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Text(_param.unit, style: context.text.labelMedium),
                ),
                const SizedBox(width: 8),
                Padding(padding: const EdgeInsets.only(bottom: 5), child: TrendArrow(sel.trend, color: color)),
              ]),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: SegmentedButton<int>(
                  showSelectedIcon: false,
                  style: const ButtonStyle(visualDensity: VisualDensity.compact),
                  segments: const [
                    ButtonSegment(value: 1, label: Text(S.range24h)),
                    ButtonSegment(value: 7, label: Text(S.range7d)),
                    ButtonSegment(value: 30, label: Text(S.range30d)),
                  ],
                  selected: {_days},
                  onSelectionChanged: (s) => setState(() => _days = s.first),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 200,
                child: _ParamChart(param: _param, readings: history, range: sel.range, days: _days),
              ),
              const SizedBox(height: 10),
              Row(children: [
                Container(width: 14, height: 10, color: context.status.healthy.withValues(alpha: 0.25)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text('${S.safeZone}: ${_rangeLabel(_param, sel.range)}', style: context.text.bodySmall),
                ),
              ]),
              const SizedBox(height: 4),
              Row(children: [
                Icon(derived ? Icons.auto_awesome : Icons.tune, size: 14, color: context.colors.primary),
                const SizedBox(width: 6),
                Expanded(child: Text(derived ? S.speciesAware : S.defaultRange, style: context.text.bodySmall)),
              ]),
              if (_param == WaterParam.co2 && a.co2Enabled)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: StatusBadge(label: S.co2Highlighted, color: context.colors.secondary, icon: Icons.bubble_chart, dense: true),
                ),
            ],
          ),
        ),
        if (thresholds.conflicts.isNotEmpty) ...[
          const SectionHeader(S.conflictsTitle, icon: Icons.compare_arrows),
          GlassCard(
            borderColor: context.status.warning.withValues(alpha: 0.7),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final c in thresholds.conflicts)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Icon(Icons.warning_amber_rounded, size: 18, color: context.status.warning),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          S.paramConflict(
                            c.param.pl,
                            c.lowSpecies.polishName,
                            c.param.formatWithUnit(c.lowSpeciesMax),
                            c.highSpecies.polishName,
                            c.param.formatWithUnit(c.highSpeciesMin),
                          ),
                          style: context.text.bodySmall,
                        ),
                      ),
                    ]),
                  ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 16),
        Row(children: [
          Expanded(
            child: FilledButton.icon(
              key: const Key('add_manual_reading'),
              onPressed: () => showManualReadingSheet(context, a),
              icon: const Icon(Icons.add_chart),
              label: const Text(S.addManualReading),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: OutlinedButton.icon(
              key: const Key('scan_strip'),
              onPressed: () => showTestStripSheet(context, a),
              icon: const Icon(Icons.document_scanner_outlined),
              label: const Text(S.scanTestStrip),
            ),
          ),
        ]),
        if (latest != null) ...[
          const SizedBox(height: 10),
          Text(
            '${S.lastReading}: ${S.dateTime(latest.recordedAt)} • ${latest.source.pl}',
            style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }

  static String _rangeLabel(WaterParam p, ParamRange r) {
    if (r.min <= 0 || !r.min.isFinite) return '≤ ${p.formatWithUnit(r.max)}';
    if (!r.max.isFinite) return '≥ ${p.formatWithUnit(r.min)}';
    return '${p.format(r.min)} – ${p.formatWithUnit(r.max)}';
  }
}

class _ParamChart extends StatelessWidget {
  const _ParamChart({required this.param, required this.readings, required this.range, required this.days});
  final WaterParam param;
  final List<WaterReading> readings;
  final ParamRange range;
  final int days;

  @override
  Widget build(BuildContext context) {
    final pts = [
      for (final r in readings)
        if (r.valueOf(param) != null) (r.recordedAt, r.valueOf(param)!),
    ];
    if (pts.length < 2) return const Center(child: Text(S.noData));
    pts.sort((a, b) => a.$1.compareTo(b.$1));
    final now = pts.last.$1;
    double x(DateTime t) => -now.difference(t).inMinutes / 60.0;
    final values = pts.map((p) => p.$2).toList();
    final lo = range.min.isFinite ? range.min : values.reduce(math.min);
    final hi = range.max.isFinite ? range.max : values.reduce(math.max);
    var minY = math.min(values.reduce(math.min), lo);
    var maxY = math.max(values.reduce(math.max), hi);
    final pad = math.max((maxY - minY) * 0.12, param.decimals >= 2 ? 0.01 : 0.2);
    minY = math.max(0, minY - pad);
    maxY = maxY + pad;
    final hours = days * 24.0;
    final minX = math.max(-hours, x(pts.first.$1));
    final primary = context.colors.primary;
    final healthy = context.status.healthy;
    final xInterval = days == 1 ? 6.0 : (days == 7 ? 24.0 : 24.0 * 7);
    return LineChart(
      LineChartData(
        minX: minX,
        maxX: 0,
        minY: minY,
        maxY: maxY,
        rangeAnnotations: RangeAnnotations(
          horizontalRangeAnnotations: [
            HorizontalRangeAnnotation(
              y1: math.max(minY, lo),
              y2: math.min(maxY, hi),
              color: healthy.withValues(alpha: 0.14),
            ),
          ],
        ),
        extraLinesData: ExtraLinesData(horizontalLines: [
          if (range.max.isFinite && range.max <= maxY)
            HorizontalLine(y: range.max, color: healthy.withValues(alpha: 0.6), strokeWidth: 1, dashArray: [4, 4]),
          if (range.min.isFinite && range.min > 0 && range.min >= minY)
            HorizontalLine(y: range.min, color: healthy.withValues(alpha: 0.6), strokeWidth: 1, dashArray: [4, 4]),
        ]),
        gridData: FlGridData(
          drawVerticalLine: false,
          getDrawingHorizontalLine: (_) => FlLine(color: context.status.border, strokeWidth: 0.5),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              getTitlesWidget: (v, meta) => (v == meta.min || v == meta.max)
                  ? const SizedBox.shrink()
                  : Text(param.format(v), style: context.text.labelSmall),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 22,
              interval: xInterval,
              getTitlesWidget: (v, meta) {
                if (v == meta.min && v != 0) return const SizedBox.shrink();
                final label = v == 0 ? S.now : (days == 1 ? '${v.toInt()} h' : '${(v / 24).round()} d');
                return Text(label, style: context.text.labelSmall);
              },
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (spots) => [
              for (final s in spots)
                LineTooltipItem(param.formatWithUnit(s.y), TextStyle(color: context.colors.onSurface, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: [for (final p in pts) FlSpot(x(p.$1), p.$2)],
            isCurved: true,
            preventCurveOverShooting: true,
            color: primary,
            barWidth: 2.4,
            dotData: FlDotData(show: pts.length < 30),
            belowBarData: BarAreaData(show: true, color: primary.withValues(alpha: 0.08)),
          ),
        ],
      ),
    );
  }
}

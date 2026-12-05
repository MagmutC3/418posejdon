import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../../core/adapters/remote_stubs/llm_assistant_client.dart';
import '../../core/domain/models.dart';
import '../../core/domain/water_analyzer.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';
import '../care_reminders/care_reminders_panel.dart';
import '../sensors/sensor_todo_panel.dart';
import '../sensors/sensors_panel.dart';

const _uuid = Uuid();

enum WaterSensorsSegment { water, care, sensors, todo }

enum _TimeRange { h24, d7, d30 }

/// Tab 3 ("Woda i Sensory"): Segmented container for Water Parameters Analysis (Feature 4 + Story 3),
/// Routine Care Reminders (Story 4), Live Sensors Telemetry (Feature 9A + Story 6),
/// and Interactive Sensor To-Do Checklist (Feature 9B).
class WaterParametersScreen extends ConsumerStatefulWidget {
  const WaterParametersScreen({super.key, this.initialSegment});

  final String? initialSegment;

  @override
  ConsumerState<WaterParametersScreen> createState() =>
      _WaterParametersScreenState();
}

class _WaterParametersScreenState extends ConsumerState<WaterParametersScreen> {
  late WaterSensorsSegment _segment;
  String _selectedChartParam = 'no3MgL';
  _TimeRange _timeRange = _TimeRange.d7;
  bool _isExplainingWater = false;
  String? _explainedTankId;
  WaterExplanationResult? _waterExplanation;

  @override
  void initState() {
    super.initState();
    _segment = _parseSegment(widget.initialSegment);
  }

  @override
  void didUpdateWidget(covariant WaterParametersScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialSegment != oldWidget.initialSegment &&
        widget.initialSegment != null) {
      setState(() => _segment = _parseSegment(widget.initialSegment));
    }
  }

  WaterSensorsSegment _parseSegment(String? raw) => switch (raw) {
        'care' => WaterSensorsSegment.care,
        'sensors' => WaterSensorsSegment.sensors,
        'todo' => WaterSensorsSegment.todo,
        _ => WaterSensorsSegment.water,
      };

  @override
  Widget build(BuildContext context) {
    final bundleAsync = ref.watch(activeTankBundleProvider);

    return bundleAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Błąd danych wody i sensorów: $e')),
      data: (bundle) {
        if (bundle == null) {
          return const Center(child: Text('Wybierz akwarium.'));
        }

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            SegmentedButton<WaterSensorsSegment>(
              showSelectedIcon: false,
              style: const ButtonStyle(
                visualDensity: VisualDensity.compact,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              segments: [
                const ButtonSegment(
                  value: WaterSensorsSegment.water,
                  label: Text('Woda', overflow: TextOverflow.ellipsis),
                ),
                ButtonSegment(
                  value: WaterSensorsSegment.care,
                  label: Text(
                    bundle.missedRemindersCount > 0
                        ? 'Opieka (${bundle.missedRemindersCount})'
                        : 'Opieka',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const ButtonSegment(
                  value: WaterSensorsSegment.sensors,
                  label: Text('Sensory', overflow: TextOverflow.ellipsis),
                ),
                const ButtonSegment(
                  value: WaterSensorsSegment.todo,
                  label: Text('To-Do', overflow: TextOverflow.ellipsis),
                ),
              ],
              selected: {_segment},
              onSelectionChanged: (s) => setState(() => _segment = s.first),
            ),
            const SizedBox(height: 14),
            switch (_segment) {
              WaterSensorsSegment.water => _buildWaterPanel(context, bundle),
              WaterSensorsSegment.care => CareRemindersPanel(bundle: bundle),
              WaterSensorsSegment.sensors => SensorsPanel(bundle: bundle),
              WaterSensorsSegment.todo => SensorTodoPanel(bundle: bundle),
            },
          ],
        );
      },
    );
  }

  Widget _buildWaterPanel(BuildContext context, TankBundle bundle) {
    final latest = bundle.latestWater;
    final ctxReport = bundle.waterContextReport;
    final evals = latest == null
        ? const <ParameterEvaluation>[]
        : WaterSafetyAnalyzer.evaluateReading(
            aquarium: bundle.aquarium,
            latest: latest,
            previous: bundle.previousWater,
            thresholds: bundle.thresholds,
          );

    final cutoff = switch (_timeRange) {
      _TimeRange.h24 => DateTime.now().subtract(const Duration(hours: 24)),
      _TimeRange.d7 => DateTime.now().subtract(const Duration(days: 7)),
      _TimeRange.d30 => DateTime.now().subtract(const Duration(days: 30)),
    };
    final filteredReadings = bundle.waterReadings
        .where((r) => r.recordedAt.isAfter(cutoff))
        .toList();
    final chartReadings =
        filteredReadings.isEmpty ? bundle.waterReadings : filteredReadings;
    final recentHistory = bundle.waterReadings.reversed.take(5).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Actions bar: manual measurement + test strip scan
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => _showManualMeasurementSheet(context, bundle),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Dodaj pomiar ręczny'),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: () => _runTestStripScanPrototype(context, bundle),
              icon: const Icon(Icons.document_scanner_outlined, size: 18),
              label: const Text('Skanuj pasek'),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Story 3 (Sam): Freshness, Provenance & Missing Context Card
        GlassCard(
          borderColor: ctxReport.isStale
              ? AppColors.warning.withValues(alpha: 0.75)
              : AppColors.healthy.withValues(alpha: 0.45),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Icon(
                    ctxReport.isStale
                        ? Icons.schedule_rounded
                        : Icons.verified_outlined,
                    size: 18,
                    color: ctxReport.isStale
                        ? AppColors.warning
                        : AppColors.healthy,
                  ),
                  const Text(
                    'Świeżość pomiarów',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                  ),
                  StatusBadge(
                    label: ctxReport.isStale ? 'Dane nieaktualne' : 'Aktualne',
                    color: ctxReport.isStale
                        ? AppColors.warning
                        : AppColors.healthy,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (ctxReport.ageLabelPl != null)
                Row(
                  children: [
                    _FactTile(
                      icon: Icons.schedule_rounded,
                      value: ctxReport.ageLabelPl!,
                      label: 'pomiar',
                      color: ctxReport.isStale ? AppColors.warning : AppColors.healthy,
                    ),
                    const SizedBox(width: 6),
                    _FactTile(
                      icon: Icons.sensors_rounded,
                      value: ctxReport.sourceLabelPl ?? '—',
                      label: 'źródło',
                    ),
                    const SizedBox(width: 6),
                    _FactTile(
                      icon: Icons.timeline_rounded,
                      value: '${ctxReport.readingsCount}',
                      label: 'pomiarów',
                    ),
                    const SizedBox(width: 6),
                    _FactTile(
                      icon: Icons.set_meal_outlined,
                      value: '${ctxReport.speciesCount}',
                      label: 'gatunków',
                    ),
                  ],
                )
              else
                Text(
                  ctxReport.freshnessLabelPl,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                ),
              if (ctxReport.missingContextPl.isNotEmpty) ...[
                const SizedBox(height: 10),
                ...ctxReport.missingContextPl.map(
                  (m) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 1),
                          child: Icon(Icons.error_outline_rounded, size: 14, color: AppColors.warning),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            m,
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.warning),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 8),
              Tooltip(
                message: ctxReport.cautionNotePl,
                triggerMode: TooltipTriggerMode.tap,
                showDuration: const Duration(seconds: 6),
                child: Row(
                  children: [
                    Icon(Icons.replay_rounded, size: 14, color: Theme.of(context).textTheme.labelSmall?.color),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Niepokojący wynik? Najpierw powtórz pomiar.',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ),
                    Icon(Icons.info_outline_rounded, size: 14, color: Theme.of(context).textTheme.labelSmall?.color),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: _isExplainingWater
                        ? null
                        : () => _explainWaterWithLlm(bundle),
                    icon: _isExplainingWater
                        ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.auto_awesome_rounded, size: 15),
                    label: Text(
                      _isExplainingWater
                          ? 'Analizuję kontekst...'
                          : 'Wyjaśnij odczyt (AI / Gemini)',
                    ),
                  ),
                ],
              ),
              if (_waterExplanation != null &&
                  _explainedTankId == bundle.aquarium.id) ...[
                const Divider(height: 20),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Icon(
                      Icons.psychology_alt_rounded,
                      size: 16,
                      color: AppColors.secondaryCyan,
                    ),
                    const Text(
                      'Interpretacja w kontekście zbiornika',
                      style:
                          TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
                    ),
                    StatusBadge(
                      label: _waterExplanation!.providerUsed,
                      color: AppColors.secondaryCyan,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  _waterExplanation!.summaryPl,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (_waterExplanation!.cautiousNextStepsPl.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  const Text(
                    'Ostrożne kroki weryfikacji:',
                    style:
                        TextStyle(fontWeight: FontWeight.w700, fontSize: 11.5),
                  ),
                  ..._waterExplanation!.cautiousNextStepsPl.map(
                    (step) => Text(
                      '• $step',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                Text(
                  _waterExplanation!.uncertaintyDisclaimerPl,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Dynamic Species-Aware Threshold Notice / Conflicts
        GlassCard(
          borderColor: bundle.thresholds.speciesConflictsPl.isNotEmpty
              ? AppColors.warning.withValues(alpha: 0.7)
              : AppColors.primaryTeal.withValues(alpha: 0.4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    bundle.thresholds.speciesConflictsPl.isNotEmpty
                        ? Icons.warning_amber_rounded
                        : Icons.tune_rounded,
                    size: 18,
                    color: bundle.thresholds.speciesConflictsPl.isNotEmpty
                        ? AppColors.warning
                        : AppColors.primaryTeal,
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Progi dla Twojej obsady',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  StatusBadge(
                    icon: Icons.thermostat_rounded,
                    label: '${bundle.thresholds.tempC.min.toStringAsFixed(1)}–${bundle.thresholds.tempC.max.toStringAsFixed(1)} °C',
                    color: AppColors.secondaryCyan,
                  ),
                  StatusBadge(
                    icon: Icons.science_outlined,
                    label: 'pH ${bundle.thresholds.ph.min.toStringAsFixed(1)}–${bundle.thresholds.ph.max.toStringAsFixed(1)}',
                    color: AppColors.primaryTeal,
                  ),
                  if (bundle.aquarium.isMarine && bundle.thresholds.salinityPpt != null)
                    StatusBadge(
                      icon: Icons.grain_rounded,
                      label: '${bundle.thresholds.salinityPpt!.min.toStringAsFixed(1)}–${bundle.thresholds.salinityPpt!.max.toStringAsFixed(1)} ppt',
                      color: AppColors.secondaryCyan,
                    )
                  else
                    StatusBadge(
                      icon: Icons.diamond_outlined,
                      label: 'GH ${bundle.thresholds.ghDgh.min.toStringAsFixed(0)}–${bundle.thresholds.ghDgh.max.toStringAsFixed(0)}',
                      color: AppColors.secondaryCyan,
                    ),
                  StatusBadge(
                    icon: Icons.eco_outlined,
                    label: 'NO₃⁻ < ${bundle.thresholds.warningNo3MgL.toStringAsFixed(0)}',
                    color: AppColors.healthy,
                  ),
                ],
              ),
              if (bundle.thresholds.speciesConflictsPl.isNotEmpty) ...[
                const SizedBox(height: 6),
                ...bundle.thresholds.speciesConflictsPl.map(
                  (c) => Text(
                    '⚠ $c',
                    style: const TextStyle(
                      color: AppColors.warning,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Interactive fl_chart Trend Graph with safe-zone band
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Trend parametru w czasie',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  SegmentedButton<_TimeRange>(
                    showSelectedIcon: false,
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    segments: const [
                      ButtonSegment(value: _TimeRange.h24, label: Text('24h')),
                      ButtonSegment(value: _TimeRange.d7, label: Text('7 dni')),
                      ButtonSegment(value: _TimeRange.d30, label: Text('30 dni')),
                    ],
                    selected: {_timeRange},
                    onSelectionChanged: (s) =>
                        setState(() => _timeRange = s.first),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    if (bundle.aquarium.isMarine)
                      _paramChip('salinityPpt', 'Zasolenie (ppt)'),
                    _paramChip('no3MgL', 'NO₃⁻'),
                    _paramChip('tempC', 'Temp (°C)'),
                    _paramChip('ph', 'pH'),
                    _paramChip('nh3MgL', 'NH₃'),
                    _paramChip('no2MgL', 'NO₂⁻'),
                    _paramChip('tdsPpm', 'TDS'),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 185,
                child: _buildChart(context, chartReadings, bundle.thresholds),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Full Parameters Breakdown
        const SectionHeader(title: 'Wszystkie monitorowane parametry'),
        const SizedBox(height: 8),
        ...evals.map((e) {
          final color = switch (e.status) {
            ParameterStatus.optimal => AppColors.healthy,
            ParameterStatus.warning => AppColors.warning,
            ParameterStatus.critical => AppColors.critical,
          };
          final trendIcon = switch (e.trend) {
            TrendDirection.up => Icons.north_east_rounded,
            TrendDirection.down => Icons.south_east_rounded,
            TrendDirection.stable => Icons.east_rounded,
          };
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              borderColor: e.status == ParameterStatus.optimal
                  ? null
                  : color.withValues(alpha: 0.65),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          e.labelPl,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          'Bezpieczny zakres: ${e.safeRangeLabelPl}',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  Icon(trendIcon, size: 16, color: color),
                  const SizedBox(width: 6),
                  Text(
                    '${e.value.toStringAsFixed(e.key == 'nh3MgL' || e.key == 'no2MgL' ? 2 : 1)} ${e.unit}',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),

        // Story 3 (Sam): Editable Measurement History
        if (recentHistory.isNotEmpty) ...[
          const SizedBox(height: 14),
          const SectionHeader(title: 'Ostatnie pomiary (Edytuj / Popraw)'),
          const SizedBox(height: 8),
          ...recentHistory.map((r) {
            final srcLabel = switch (r.source) {
              ReadingSource.manual => 'Ręczny',
              ReadingSource.sensor => 'Sensor',
              ReadingSource.testStrip => 'Pasek',
            };
            final stamp =
                '${r.recordedAt.day.toString().padLeft(2, '0')}.${r.recordedAt.month.toString().padLeft(2, '0')} '
                '${r.recordedAt.hour.toString().padLeft(2, '0')}:${r.recordedAt.minute.toString().padLeft(2, '0')}';
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$stamp • $srcLabel (${formatTimeAgoPl(r.recordedAt)})',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Temp ${r.tempC.toStringAsFixed(1)}°C • pH ${r.ph.toStringAsFixed(1)} • '
                            '${bundle.aquarium.isMarine ? 'Zasolenie ${r.salinityPpt.toStringAsFixed(1)} ppt • ' : ''}'
                            'NH₃ ${r.nh3MgL.toStringAsFixed(2)} • NO₂⁻ ${r.no2MgL.toStringAsFixed(2)} • '
                            'NO₃⁻ ${r.no3MgL.toStringAsFixed(0)} mg/L',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Popraw pomiar',
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.edit_outlined, size: 18),
                      onPressed: () => _showManualMeasurementSheet(
                        context,
                        bundle,
                        existing: r,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Usuń pomiar',
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        size: 18,
                        color: AppColors.critical,
                      ),
                      onPressed: () async {
                        await ref
                            .read(appActionsProvider)
                            .deleteWaterReading(r.id);
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Usunięto wpis pomiaru wody.'),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ],
    );
  }

  Widget _paramChip(String key, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: ChoiceChip(
        visualDensity: VisualDensity.compact,
        label: Text(label),
        selected: _selectedChartParam == key,
        onSelected: (_) => setState(() => _selectedChartParam = key),
      ),
    );
  }

  Future<void> _explainWaterWithLlm(TankBundle bundle) async {
    setState(() => _isExplainingWater = true);
    try {
      final speciesMap = ref.read(speciesMapProvider);
      final speciesNames = bundle.inhabitants
          .map((i) => speciesMap[i.speciesId]?.polishName)
          .whereType<String>()
          .toList();
      final recentLogs = bundle.contextLogs
          .take(5)
          .map((l) => '${l.titlePl}: ${l.detailsPl}')
          .toList();

      final result =
          await ref.read(llmAssistantClientProvider).explainWaterReading(
                aquarium: bundle.aquarium,
                recentReadings: bundle.waterReadings,
                speciesNamesPl: speciesNames,
                contextReport: bundle.waterContextReport,
                recentContextLogsPl: recentLogs,
              );
      if (!mounted) return;
      setState(() {
        _explainedTankId = bundle.aquarium.id;
        _waterExplanation = result;
      });
    } finally {
      if (mounted) setState(() => _isExplainingWater = false);
    }
  }

  Widget _buildChart(
    BuildContext context,
    List<WaterReading> readings,
    DynamicWaterThresholds thresholds,
  ) {
    if (readings.isEmpty) {
      return const Center(child: Text('Brak odczytów do wyświetlenia.'));
    }

    double extract(WaterReading r) => switch (_selectedChartParam) {
          'tempC' => r.tempC,
          'ph' => r.ph,
          'nh3MgL' => r.nh3MgL,
          'no2MgL' => r.no2MgL,
          'tdsPpm' => r.tdsPpm,
          'salinityPpt' => r.salinityPpt,
          _ => r.no3MgL,
        };

    final spots = <FlSpot>[];
    double minV = double.infinity;
    double maxV = double.negativeInfinity;
    for (int i = 0; i < readings.length; i++) {
      final v = extract(readings[i]);
      spots.add(FlSpot(i.toDouble(), v));
      if (v < minV) minV = v;
      if (v > maxV) maxV = v;
    }

    final (safeMin, safeMax) = switch (_selectedChartParam) {
      'tempC' => (thresholds.tempC.min, thresholds.tempC.max),
      'ph' => (thresholds.ph.min, thresholds.ph.max),
      'nh3MgL' => (0.0, 0.02),
      'no2MgL' => (0.0, 0.05),
      'tdsPpm' => (120.0, 380.0),
      'salinityPpt' => (
          thresholds.salinityPpt?.min ?? 33.0,
          thresholds.salinityPpt?.max ?? 35.5,
        ),
      _ => (0.0, thresholds.warningNo3MgL),
    };

    final chartMinY =
        ((minV < safeMin ? minV : safeMin) - 1).clamp(0.0, double.infinity);
    final chartMaxY = (maxV > safeMax ? maxV : safeMax) + (maxV > 50 ? 25 : 2);

    return LineChart(
      LineChartData(
        minY: chartMinY,
        maxY: chartMaxY,
        rangeAnnotations: RangeAnnotations(
          horizontalRangeAnnotations: [
            HorizontalRangeAnnotation(
              y1: safeMin,
              y2: safeMax,
              color: AppColors.healthy.withValues(alpha: 0.12),
            ),
          ],
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (_) => FlLine(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.4),
            strokeWidth: 1,
          ),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 38,
              getTitlesWidget: (v, _) => Text(
                v.toStringAsFixed(v < 10 ? 1 : 0),
                style: const TextStyle(fontSize: 10),
              ),
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: AppColors.primaryTeal,
            barWidth: 3,
            dotData: FlDotData(show: spots.length <= 16),
            belowBarData: BarAreaData(
              show: true,
              color: AppColors.primaryTeal.withValues(alpha: 0.14),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showManualMeasurementSheet(
    BuildContext context,
    TankBundle bundle, {
    WaterReading? existing,
  }) async {
    final base = existing ?? bundle.latestWater;
    var selectedDateTime = existing?.recordedAt ?? DateTime.now();

    final tempCtrl = TextEditingController(
      text: (base?.tempC ?? 24.5).toStringAsFixed(1),
    );
    final phCtrl = TextEditingController(
      text: (base?.ph ?? 7.0).toStringAsFixed(1),
    );
    final nh3Ctrl = TextEditingController(
      text: (base?.nh3MgL ?? 0.0).toStringAsFixed(2),
    );
    final no2Ctrl = TextEditingController(
      text: (base?.no2MgL ?? 0.0).toStringAsFixed(2),
    );
    final no3Ctrl = TextEditingController(
      text: (base?.no3MgL ?? 15.0).toStringAsFixed(0),
    );
    final ghCtrl = TextEditingController(
      text: (base?.ghDgh ?? 7.0).toStringAsFixed(0),
    );
    final khCtrl = TextEditingController(
      text: (base?.khDkh ?? 4.0).toStringAsFixed(0),
    );
    final tdsCtrl = TextEditingController(
      text: (base?.tdsPpm ?? 220.0).toStringAsFixed(0),
    );
    final salinityCtrl = TextEditingController(
      text: (base?.salinityPpt ?? (bundle.aquarium.isMarine ? 34.5 : 0.0))
          .toStringAsFixed(1),
    );

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final stamp =
              '${selectedDateTime.day.toString().padLeft(2, '0')}.${selectedDateTime.month.toString().padLeft(2, '0')}.${selectedDateTime.year} '
              '${selectedDateTime.hour.toString().padLeft(2, '0')}:${selectedDateTime.minute.toString().padLeft(2, '0')}';
          return Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              4,
              16,
              MediaQuery.of(ctx).viewInsets.bottom + 20,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    existing != null
                        ? 'Popraw zapisany pomiar wody'
                        : 'Dodaj pomiar ręczny (z jednostkami i czasem)',
                    style: Theme.of(ctx)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Icon(Icons.access_time_rounded,
                          size: 16, color: AppColors.primaryTeal),
                      Text(
                        'Czas pomiaru: $stamp',
                        style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      TextButton(
                        onPressed: () async {
                          final pickedDate = await showDatePicker(
                            context: ctx,
                            initialDate: selectedDateTime,
                            firstDate:
                                DateTime.now().subtract(const Duration(days: 365)),
                            lastDate: DateTime.now(),
                          );
                          if (pickedDate == null || !ctx.mounted) return;
                          final pickedTime = await showTimePicker(
                            context: ctx,
                            initialTime: TimeOfDay.fromDateTime(selectedDateTime),
                          );
                          if (pickedTime == null) return;
                          setModalState(() {
                            selectedDateTime = DateTime(
                              pickedDate.year,
                              pickedDate.month,
                              pickedDate.day,
                              pickedTime.hour,
                              pickedTime.minute,
                            );
                          });
                        },
                        child: const Text('Zmień datę/godzinę'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: tempCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration:
                              const InputDecoration(labelText: 'Temp (°C)'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: phCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration: const InputDecoration(labelText: 'pH'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: nh3Ctrl,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration: const InputDecoration(
                              labelText: 'NH₃/NH₄⁺ (mg/L)'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: no2Ctrl,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration:
                              const InputDecoration(labelText: 'NO₂⁻ (mg/L)'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: no3Ctrl,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration:
                              const InputDecoration(labelText: 'NO₃⁻ (mg/L)'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: tdsCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration:
                              const InputDecoration(labelText: 'TDS (ppm)'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: ghCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration:
                              const InputDecoration(labelText: 'GH (°dGH)'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: khCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration:
                              const InputDecoration(labelText: 'KH (°dKH)'),
                        ),
                      ),
                    ],
                  ),
                  if (bundle.aquarium.isMarine) ...[
                    const SizedBox(height: 10),
                    TextField(
                      controller: salinityCtrl,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Zasolenie (ppt, rafa: 33.0–35.5 ppt)',
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => Navigator.of(ctx).pop(true),
                      icon: const Icon(Icons.save_rounded),
                      label: Text(
                        existing != null
                            ? 'Zapisz poprawkę pomiaru'
                            : 'Zapisz pomiar i przeanalizuj',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    if (saved != true) return;
    double parse(TextEditingController c, double fallback) =>
        double.tryParse(c.text.replaceAll(',', '.')) ?? fallback;

    final reading = WaterReading(
      id: existing?.id ?? 'wr_${_uuid.v4()}',
      aquariumId: bundle.aquarium.id,
      recordedAt: selectedDateTime,
      source: existing?.source ?? ReadingSource.manual,
      tempC: parse(tempCtrl, base?.tempC ?? 24.5),
      ph: parse(phCtrl, base?.ph ?? 7.0),
      nh3MgL: parse(nh3Ctrl, 0.0),
      no2MgL: parse(no2Ctrl, 0.0),
      no3MgL: parse(no3Ctrl, base?.no3MgL ?? 15.0),
      ghDgh: parse(ghCtrl, base?.ghDgh ?? 7.0),
      khDkh: parse(khCtrl, base?.khDkh ?? 4.0),
      tdsPpm: parse(tdsCtrl, base?.tdsPpm ?? 220.0),
      salinityPpt: bundle.aquarium.isMarine
          ? parse(salinityCtrl, base?.salinityPpt ?? 34.5)
          : (base?.salinityPpt ?? 0.0),
      dissolvedO2MgL: base?.dissolvedO2MgL ?? 7.5,
      co2Ppm: base?.co2Ppm ?? 15.0,
    );

    if (existing != null) {
      await ref.read(appActionsProvider).updateWaterReading(reading);
    } else {
      await ref.read(appActionsProvider).addWaterReading(reading);
    }
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            existing != null
                ? 'Zaktualizowano zapisany pomiar wody.'
                : 'Zapisano nowy pomiar wody i zaktualizowano analizę.',
          ),
        ),
      );
    }
  }

  Future<void> _runTestStripScanPrototype(
    BuildContext context,
    TankBundle bundle,
  ) async {
    try {
      await ImagePicker().pickImage(source: ImageSource.gallery);
    } catch (_) {
      // Prototype scan works even without gallery image
    }
    if (!context.mounted) return;
    final base = bundle.latestWater;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Odczyt paska testowego (AI Prototyp)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Rozpoznano pola kolorystyczne z wzornika 6-w-1:',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            _colorSwatchRow('pH', '6.9', const Color(0xFF4ADE80)),
            _colorSwatchRow('NO₂⁻', '0.00 mg/L', const Color(0xFFE2E8F0)),
            _colorSwatchRow('NO₃⁻', '18.0 mg/L', const Color(0xFFFBCFE8)),
            _colorSwatchRow('GH', '7 °dGH', const Color(0xFFA78BFA)),
            _colorSwatchRow('KH', '4 °dKH', const Color(0xFF38BDF8)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Zapisz odczyt'),
          ),
        ],
      ),
    );

    if (accepted != true) return;
    await ref.read(appActionsProvider).addWaterReading(
          WaterReading(
            id: 'wr_strip_${_uuid.v4()}',
            aquariumId: bundle.aquarium.id,
            recordedAt: DateTime.now(),
            source: ReadingSource.testStrip,
            tempC: base?.tempC ?? 24.4,
            ph: 6.9,
            nh3MgL: 0.0,
            no2MgL: 0.0,
            no3MgL: 18.0,
            ghDgh: 7.0,
            khDkh: 4.0,
            tdsPpm: base?.tdsPpm ?? 225.0,
            dissolvedO2MgL: base?.dissolvedO2MgL ?? 7.6,
            co2Ppm: base?.co2Ppm ?? 18.0,
          ),
        );
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Zapisano pomiar ze skanera paska testowego.'),
        ),
      );
    }
  }

  Widget _colorSwatchRow(String label, String value, Color swatch) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: swatch,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.black26),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

/// Small icon + value + caption tile used instead of descriptive sentences.
class _FactTile extends StatelessWidget {
  const _FactTile({required this.icon, required this.value, required this.label, this.color});

  final IconData icon;
  final String value;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.secondaryCyan;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
          color: c.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 18, color: c),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
            ),
            Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 10)),
          ],
        ),
      ),
    );
  }
}

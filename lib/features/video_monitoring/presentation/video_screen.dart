import 'dart:async';

import 'package:fl_chart/fl_chart.dart';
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
import '../../aquariums/application/tank_actions.dart';
import '../application/monitoring.dart';
import '../domain/behavior_deviation_detector.dart';
import 'aquarium_painters.dart';
import 'aquarium_viewport.dart';
import 'detection_sheets.dart';

/// "Wideo 24/7": live viewport + AI HUD, monitoring controls, behavior & timeline.
class VideoScreen extends ConsumerStatefulWidget {
  const VideoScreen({super.key, this.tab});
  final int? tab;

  @override
  ConsumerState<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends ConsumerState<VideoScreen> {
  HudLayers _layers = const HudLayers();
  int _tab = 0;
  int? _highlight;

  @override
  void initState() {
    super.initState();
    _tab = (widget.tab ?? 0).clamp(0, 2);
  }

  @override
  void didUpdateWidget(covariant VideoScreen old) {
    super.didUpdateWidget(old);
    if (widget.tab != null && widget.tab != old.tab) _tab = widget.tab!.clamp(0, 2);
  }

  Future<void> _selectSource(Aquarium a, CameraSourceMode mode) async {
    if (mode == CameraSourceMode.localVideo) {
      final path = await ref.read(mediaPickerProvider).pickVideoPath();
      if (path != null) ref.read(localVideoPathProvider.notifier).set(a.id, path);
      if (path == null && mounted) showSnack(context, S.noVideoPicked);
    }
    await ref.read(tankActionsProvider).updateTank(a.copyWith(cameraSourceMode: mode));
  }

  Future<void> _snapshotScan(Aquarium a) async {
    final choice = await showModalBottomSheet<int>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(leading: const Icon(Icons.center_focus_strong), title: const Text(S.scanCurrentFrame), onTap: () => Navigator.pop(ctx, 0)),
            ListTile(leading: const Icon(Icons.photo_camera_outlined), title: const Text(S.scanFromCamera), onTap: () => Navigator.pop(ctx, 1)),
            ListTile(leading: const Icon(Icons.photo_library_outlined), title: const Text(S.scanFromGallery), onTap: () => Navigator.pop(ctx, 2)),
          ],
        ),
      ),
    );
    if (choice == null) return;
    final picker = ref.read(mediaPickerProvider);
    final bytes = switch (choice) {
      1 => await picker.pickImage(fromCamera: true),
      2 => await picker.pickImage(fromCamera: false),
      _ => null,
    };
    final dets = await ref.read(monitoringProvider.notifier).analyzeNow(imageBytes: bytes);
    if (!mounted) return;
    await showScanResults(context, a.id, dets);
  }

  @override
  Widget build(BuildContext context) {
    final a = ref.watch(selectedAquariumProvider);
    if (a == null) return const EmptyState(icon: Icons.videocam_off, message: S.noTanks);
    final monitoring = ref.watch(monitoringProvider);
    final engine = ref.watch(visionEngineProvider);
    final scene = ref.watch(simulatedSceneProvider(a.id));

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final m in CameraSourceMode.values)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    key: Key('source_${m.name}'),
                    avatar: Icon(switch (m) {
                      CameraSourceMode.simulated => Icons.auto_awesome,
                      CameraSourceMode.phoneCamera => Icons.phone_iphone,
                      CameraSourceMode.localVideo => Icons.movie_outlined,
                      CameraSourceMode.rtsp => Icons.router_outlined,
                    }, size: 16),
                    label: Text(m.pl),
                    selected: a.cameraSourceMode == m,
                    onSelected: (_) => _selectSource(a, m),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        AspectRatio(
          aspectRatio: 16 / 10,
          child: AquariumViewport(
            aquariumId: a.id,
            layers: _layers,
            highlightTrackId: _highlight,
            onDetectionTap: (d) {
              setState(() => _highlight = d.trackId);
              showDetectionSheet(context, a.id, d);
            },
            overlays: [
              Positioned(
                left: 10,
                top: 10,
                child: PulsingAiBadge(
                  active: monitoring.running,
                  label: monitoring.running ? S.monitoringActive : S.monitoringPaused,
                ),
              ),
              Positioned(
                left: 10,
                top: 42,
                child: _Pill(engine.isRemote ? S.remoteInference : S.simulatedInference, icon: Icons.memory),
              ),
              Positioned(
                left: 10,
                bottom: 10,
                child: _Pill('${S.trackedFish}: ${scene.fish.length}', icon: Icons.set_meal),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: [
            FilterChip(
              label: const Text(S.hudSpecies),
              selected: _layers.species,
              onSelected: (v) => setState(() => _layers = _layers.copyWith(species: v)),
            ),
            FilterChip(
              label: const Text(S.hudDiseases),
              selected: _layers.diseases,
              onSelected: (v) => setState(() => _layers = _layers.copyWith(diseases: v)),
            ),
            FilterChip(
              label: const Text(S.hudBehavior),
              selected: _layers.behavior,
              onSelected: (v) => setState(() => _layers = _layers.copyWith(behavior: v)),
            ),
            ActionChip(
              avatar: const Icon(Icons.document_scanner_outlined, size: 18),
              label: const Text(S.snapshotScan),
              onPressed: () => _snapshotScan(a),
            ),
          ],
        ),
        const SizedBox(height: 10),
        DiscoveryBanners(aquariumId: a.id),
        const MonitoringControlBar(),
        const SizedBox(height: 14),
        SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 0, label: Text(S.liveTab), icon: Icon(Icons.radar)),
            ButtonSegment(value: 1, label: Text(S.behaviorTab), icon: Icon(Icons.insights)),
            ButtonSegment(value: 2, label: Text(S.timelineTab), icon: Icon(Icons.timeline)),
          ],
          selected: {_tab},
          onSelectionChanged: (s) => setState(() => _tab = s.first),
        ),
        const SizedBox(height: 12),
        switch (_tab) {
          0 => _LiveDetections(aquariumId: a.id, onTap: (d) => showDetectionSheet(context, a.id, d)),
          1 => BehaviorPanel(aquariumId: a.id),
          _ => EventTimeline(aquariumId: a.id),
        },
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill(this.text, {this.icon});
  final String text;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(12)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[Icon(icon, size: 12, color: Colors.white70), const SizedBox(width: 4)],
            Text(text, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
          ],
        ),
      );
}

/// Start/pause, uptime, frames, sampling interval and the background-limit note.
class MonitoringControlBar extends ConsumerStatefulWidget {
  const MonitoringControlBar({super.key});

  @override
  ConsumerState<MonitoringControlBar> createState() => _MonitoringControlBarState();
}

class _MonitoringControlBarState extends ConsumerState<MonitoringControlBar> {
  Timer? _clock;
  bool _showNote = false;

  @override
  void initState() {
    super.initState();
    _clock = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && ref.read(monitoringProvider).running) setState(() {});
    });
  }

  @override
  void dispose() {
    _clock?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final m = ref.watch(monitoringProvider);
    final backend = ref.watch(dataModeProvider) == DataMode.backend && ref.watch(backendConfigProvider).isConfigured;
    final now = ref.watch(clockProvider)();
    final uptime = m.running && m.startedAt != null ? now.difference(m.startedAt!) : Duration.zero;
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(m.running ? S.sampling(m.intervalSec) : S.monitoringPaused,
              style: context.text.titleSmall?.copyWith(color: m.running ? context.status.aiActive : null)),
          const SizedBox(height: 6),
          StatusBadge(
            label: backend ? S.backendWorkerBadge : S.localModeBadge,
            color: backend ? context.colors.secondary : context.status.aiActive,
            icon: backend ? Icons.cloud_done_outlined : Icons.phone_android,
            dense: true,
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              key: const Key('monitoring_toggle'),
              onPressed: () => ref.read(monitoringProvider.notifier).toggle(),
              icon: Icon(m.running ? Icons.pause : Icons.play_arrow),
              label: Text(m.running ? S.pause247 : (m.frames == 0 ? S.start247 : S.resume247), overflow: TextOverflow.ellipsis),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: KpiTile(label: S.uptime, value: S.duration(uptime), icon: Icons.timer_outlined)),
              Expanded(child: KpiTile(label: S.framesAnalyzed, value: '${m.frames}', icon: Icons.photo_library_outlined)),
              Expanded(
                child: KpiTile(
                  label: S.lastAiCheck,
                  value: m.lastAnalysisAt == null ? '—' : S.time(m.lastAnalysisAt!),
                  icon: Icons.schedule,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(S.samplingInterval, style: context.text.labelMedium),
          const SizedBox(height: 6),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 1, label: Text('1s')),
              ButtonSegment(value: 2, label: Text('2s')),
              ButtonSegment(value: 5, label: Text('5s')),
              ButtonSegment(value: 10, label: Text('10s')),
            ],
            selected: {m.intervalSec},
            onSelectionChanged: (s) => ref.read(monitoringProvider.notifier).setInterval(s.first),
          ),
          if (m.errorPl != null) ...[
            const SizedBox(height: 8),
            Text(m.errorPl!, style: context.text.bodySmall?.copyWith(color: context.status.critical)),
          ],
          const SizedBox(height: 4),
          InkWell(
            onTap: () => setState(() => _showNote = !_showNote),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 16, color: context.colors.onSurfaceVariant),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      _showNote ? S.backgroundNote : '${S.backgroundNote.substring(0, 72)}…',
                      style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LiveDetections extends ConsumerWidget {
  const _LiveDetections({required this.aquariumId, required this.onTap});
  final String aquariumId;
  final void Function(VideoFrameDetection) onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final m = ref.watch(monitoringProvider);
    final dets = m.latestDetections;
    if (dets.isEmpty) {
      return EmptyState(
        icon: Icons.radar,
        message: m.running ? S.loading : '${S.monitoringPaused}. ${S.start247}.',
        action: m.running
            ? null
            : FilledButton(onPressed: () => ref.read(monitoringProvider.notifier).start(), child: const Text(S.start247)),
      );
    }
    final bySpecies = <String, List<VideoFrameDetection>>{};
    for (final d in dets) {
      (bySpecies[d.speciesId] ??= []).add(d);
    }
    final diseased = dets.where((d) => d.hasDisease).toList();
    final anomalies = dets.where((d) => d.behaviorTag.isAnomaly).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (diseased.isNotEmpty)
          for (final d in diseased)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                borderColor: context.status.critical,
                onTap: () => onTap(d),
                padding: const EdgeInsets.all(12),
                child: Row(children: [
                  Icon(Icons.coronavirus_outlined, color: context.status.critical),
                  const SizedBox(width: 10),
                  Expanded(child: Text('${d.diseaseFlag.pl} • ${(d.diseaseConfidence * 100).round()}% — ${d.speciesNamePl} #${d.trackId}',
                      style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
                  const Icon(Icons.chevron_right),
                ]),
              ),
            ),
        GlassCard(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [
              for (final e in bySpecies.entries)
                ListTile(
                  dense: true,
                  leading: CircleAvatar(radius: 8, backgroundColor: speciesColor(e.key)),
                  title: Text(e.value.first.speciesNamePl),
                  subtitle: Text(
                    '${e.value.length} ${S.pieces} • ${e.value.map((d) => d.behaviorTag.short).toSet().join(', ')}',
                  ),
                  trailing: ConfidenceChip(e.value.map((d) => d.speciesConfidence).reduce((a, b) => a + b) / e.value.length),
                  onTap: () => onTap(e.value.first),
                ),
            ],
          ),
        ),
        if (anomalies.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text('${S.hudBehavior}: ${anomalies.map((d) => '${d.behaviorTag.short} (#${d.trackId})').join(', ')}',
              style: context.text.bodySmall?.copyWith(color: context.status.warning)),
        ],
      ],
    );
  }
}

Future<void> showScanResults(BuildContext context, String aquariumId, List<VideoFrameDetection> dets) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        builder: (ctx, scroll) => ListView(
          controller: scroll,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          children: [
            Text(S.scanResults, style: ctx.text.titleLarge),
            const SizedBox(height: 10),
            if (dets.isEmpty) const EmptyState(icon: Icons.search_off, message: S.noData),
            for (final d in dets)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(d.hasDisease ? Icons.coronavirus_outlined : Icons.set_meal,
                    color: d.hasDisease ? ctx.status.critical : speciesColor(d.speciesId)),
                title: Text('${d.speciesNamePl} • ${(d.speciesConfidence * 100).round()}%'),
                subtitle: Text([
                  d.behaviorTag.pl,
                  if (d.hasDisease) '${d.diseaseFlag.pl} ${(d.diseaseConfidence * 100).round()}%',
                ].join(' • ')),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.pop(ctx);
                  showDetectionSheet(context, aquariumId, d);
                },
              ),
          ],
        ),
      ),
    );

/// Behavioral analysis: activity vs baseline chart, status chips, anomaly log.
class BehaviorPanel extends ConsumerWidget {
  const BehaviorPanel({super.key, required this.aquariumId, this.compact = false});
  final String aquariumId;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(behaviorHistoryProvider(aquariumId)).value ?? const <BehaviorSnapshot>[];
    final latest = history.isEmpty ? null : history.last;
    final a = BehaviorDeviationDetector.assess(latest);
    final now = ref.watch(clockProvider)();
    final day = history.where((s) => s.timestamp.isAfter(now.subtract(const Duration(hours: 24)))).toList();
    final events = (ref.watch(videoEventsProvider(aquariumId)).value ?? const <VideoEventLog>[])
        .where((e) => e.eventType == VideoEventType.behaviorAnomaly)
        .take(8)
        .toList();

    String label(BehaviorSignal s, ParamStatus st) {
      final name = switch (s) {
        BehaviorSignal.activity => 'Aktywność',
        BehaviorSignal.surfaceGasping => 'Przyducha',
        BehaviorSignal.flashing => 'Ocieranie się',
        BehaviorSignal.hiding => 'Apatia / ukrywanie',
        BehaviorSignal.aggression => 'Agresja',
        BehaviorSignal.schooling => 'Spójność ławicy',
      };
      final v = switch (st) {
        ParamStatus.ok => s == BehaviorSignal.surfaceGasping || s == BehaviorSignal.flashing ? 'Brak' : 'W normie',
        ParamStatus.warning => 'Podwyższone!',
        ParamStatus.critical => 'Alarm!',
        ParamStatus.unknown => '—',
      };
      return '$name: $v';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.activityVsBaseline, style: context.text.titleSmall),
              const SizedBox(height: 4),
              Text(
                latest == null
                    ? S.noData
                    : 'Teraz ${latest.activityIndex.round()} vs średnia ${latest.baselineActivityIndex.round()} '
                        '(${a.activityDeviationPct >= 0 ? '+' : ''}${a.activityDeviationPct.round()}%)',
                style: context.text.bodySmall,
              ),
              const SizedBox(height: 12),
              SizedBox(height: 160, child: _ActivityChart(points: day, now: now)),
              const SizedBox(height: 8),
              Row(children: [
                _Legend(color: context.colors.primary, label: S.activity),
                const SizedBox(width: 14),
                _Legend(color: context.colors.onSurfaceVariant, label: S.baseline, dashed: true),
              ]),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final e in a.statuses.entries)
              StatusBadge(label: label(e.key, e.value), color: context.status.forStatus(e.value), dense: true),
          ],
        ),
        if (!compact) ...[
          SectionHeader(S.anomalyLog, icon: Icons.warning_amber_rounded),
          if (events.isEmpty) const EmptyState(icon: Icons.check_circle_outline, message: S.noEvents),
          for (final e in events)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: EventTile(event: e),
            ),
        ],
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label, this.dashed = false});
  final Color color;
  final String label;
  final bool dashed;

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 14, height: 3, color: dashed ? color.withValues(alpha: 0.6) : color),
        const SizedBox(width: 6),
        Text(label, style: context.text.labelSmall),
      ]);
}

class _ActivityChart extends StatelessWidget {
  const _ActivityChart({required this.points, required this.now});
  final List<BehaviorSnapshot> points;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    if (points.length < 2) return const Center(child: Text(S.noData));
    double x(DateTime t) => -now.difference(t).inMinutes / 60.0;
    final primary = context.colors.primary;
    return LineChart(
      LineChartData(
        minY: 0,
        maxY: 100,
        minX: -24,
        maxX: 0,
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: 25,
          getDrawingHorizontalLine: (_) => FlLine(color: context.status.border, strokeWidth: 0.6),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              interval: 50,
              getTitlesWidget: (v, meta) => Text(v.toInt().toString(), style: context.text.labelSmall),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 6,
              reservedSize: 22,
              getTitlesWidget: (v, meta) => Text(v == 0 ? S.now : '${v.toInt()} h', style: context.text.labelSmall),
            ),
          ),
        ),
        lineTouchData: const LineTouchData(enabled: false),
        lineBarsData: [
          LineChartBarData(
            spots: [for (final p in points) FlSpot(x(p.timestamp), p.baselineActivityIndex)],
            isCurved: true,
            color: context.colors.onSurfaceVariant.withValues(alpha: 0.6),
            barWidth: 1.5,
            dashArray: [5, 4],
            dotData: const FlDotData(show: false),
          ),
          LineChartBarData(
            spots: [for (final p in points) FlSpot(x(p.timestamp), p.activityIndex.clamp(0, 100))],
            isCurved: true,
            color: primary,
            barWidth: 2.5,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(show: true, color: primary.withValues(alpha: 0.12)),
          ),
        ],
      ),
    );
  }
}

/// 24h event timeline with filter chips.
class EventTimeline extends ConsumerStatefulWidget {
  const EventTimeline({super.key, required this.aquariumId});
  final String aquariumId;

  @override
  ConsumerState<EventTimeline> createState() => _EventTimelineState();
}

class _EventTimelineState extends ConsumerState<EventTimeline> {
  VideoEventType? _filter;

  @override
  Widget build(BuildContext context) {
    final now = ref.watch(clockProvider)();
    final all = (ref.watch(videoEventsProvider(widget.aquariumId)).value ?? const <VideoEventLog>[])
        .where((e) => e.timestamp.isAfter(now.subtract(const Duration(hours: 72))))
        .toList();
    final list = _filter == null ? all : all.where((e) => e.eventType == _filter).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(S.eventTimeline, style: context.text.titleSmall),
        const SizedBox(height: 8),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: ChoiceChip(label: const Text(S.filterAll), selected: _filter == null, onSelected: (_) => setState(() => _filter = null)),
              ),
              for (final t in VideoEventType.values)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(label: Text(t.pl), selected: _filter == t, onSelected: (_) => setState(() => _filter = t)),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        if (list.isEmpty) const EmptyState(icon: Icons.timeline, message: S.noEvents),
        for (final e in list)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: EventTile(event: e),
          ),
      ],
    );
  }
}

class EventTile extends ConsumerWidget {
  const EventTile({super.key, required this.event});
  final VideoEventLog event;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(clockProvider)();
    final color = switch (event.severity) {
      Severity.critical => context.status.critical,
      Severity.warning => context.status.warning,
      Severity.info => context.colors.secondary,
    };
    final icon = switch (event.eventType) {
      VideoEventType.speciesDiscovered => Icons.auto_awesome,
      VideoEventType.diseaseSuspected => Icons.coronavirus_outlined,
      VideoEventType.behaviorAnomaly => Icons.warning_amber_rounded,
      VideoEventType.motionSpike => Icons.bolt,
      VideoEventType.monitoringHeartbeat => Icons.favorite_border,
    };
    return GlassCard(
      padding: const EdgeInsets.all(12),
      onTap: () => context.push(Routes.event(event.id)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.15), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.titlePl, style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(event.summaryPl, maxLines: 2, overflow: TextOverflow.ellipsis, style: context.text.bodySmall),
                const SizedBox(height: 6),
                Wrap(spacing: 6, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
                  Text('${S.time(event.timestamp)} • ${S.ago(event.timestamp, now)}', style: context.text.labelSmall),
                  ConfidenceChip(event.confidence),
                  if (event.diseaseStatus != null)
                    StatusBadge(
                      label: event.diseaseStatus!.pl,
                      color: event.diseaseStatus == DiseaseStatus.cured ? context.status.healthy : context.status.warning,
                      dense: true,
                    ),
                  if (!event.isReviewed) StatusBadge(label: 'Nowe', color: context.colors.secondary, dense: true),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:io';

import 'package:camera/camera.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

import '../../core/adapters/remote_stubs/websocket_monitoring_service.dart';
import '../../core/domain/models.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';
import 'widgets/aquarium_hud_painter.dart';
import 'widgets/disease_detail_sheet.dart';
import 'widgets/simulated_tank_canvas.dart';

enum _VideoSubView { detections, behavior, timeline }

/// Features 1, 2, 3, and 12: 24/7 Video Analysis, Species Auto-ID,
/// Disease Detection HUD, Behavioral Analysis & 24h Event Timeline.
class VideoMonitoringScreen extends ConsumerStatefulWidget {
  const VideoMonitoringScreen({super.key});

  @override
  ConsumerState<VideoMonitoringScreen> createState() =>
      _VideoMonitoringScreenState();
}

class _VideoMonitoringScreenState extends ConsumerState<VideoMonitoringScreen> {
  _VideoSubView _subView = _VideoSubView.detections;
  VideoEventType? _timelineFilter;
  CameraController? _cameraController;
  VideoPlayerController? _videoPlayerController;
  String? _cameraFallbackNotice;
  final ImagePicker _picker = ImagePicker();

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
  void dispose() {
    _videoPlayerController?.dispose();
    super.dispose();
  }

  Future<void> _selectSource(CameraSourceMode mode) async {
    setState(() => _cameraFallbackNotice = null);

    if (mode == CameraSourceMode.phoneCamera) {
      final adapter = ref.read(videoSourceAdapterProvider);
      final ctrl = await adapter.tryInitializeCamera();
      if (!mounted) return;
      if (ctrl == null) {
        setState(() {
          _cameraController = null;
          _cameraFallbackNotice =
              'Brak dostępu do kamery lub brak fizycznego aparatu (emulator/desktop). '
              'Uruchomiono płynny tryb symulacji AI z pełną nakładką detekcji.';
        });
        ref
            .read(liveMonitoringProvider.notifier)
            .setSourceMode(CameraSourceMode.simulated);
        return;
      }
      setState(() => _cameraController = ctrl);
      ref
          .read(liveMonitoringProvider.notifier)
          .setSourceMode(CameraSourceMode.phoneCamera);
    } else if (mode == CameraSourceMode.localVideo) {
      try {
        final picked = await _picker.pickVideo(source: ImageSource.gallery);
        if (!mounted) return;
        if (picked == null) {
          setState(() {
            _cameraFallbackNotice =
                'Nie wybrano pliku wideo — pozostawiono aktywny podgląd symulowany.';
          });
          return;
        }
        await _videoPlayerController?.dispose();
        final vp = VideoPlayerController.file(File(picked.path));
        await vp.initialize();
        await vp.setLooping(true);
        await vp.play();
        if (!mounted) return;
        setState(() => _videoPlayerController = vp);
        ref.read(liveMonitoringProvider.notifier).setSourceMode(
              CameraSourceMode.localVideo,
              localVideoPath: picked.path,
            );
      } catch (_) {
        if (!mounted) return;
        setState(() {
          _cameraFallbackNotice =
              'Nie udało się otworzyć pliku wideo na tym urządzeniu — aktywny jest podgląd symulowany AI.';
        });
      }
    } else if (mode == CameraSourceMode.rtsp) {
      ref
          .read(liveMonitoringProvider.notifier)
          .setSourceMode(CameraSourceMode.rtsp);
      setState(() {
        _cameraFallbackNotice =
            'Strumień RTSP podłączany jest przez Worker 24/7 (Etap 2). W trybie prototypu wyświetlany jest podgląd AI z nakładką.';
      });
    } else {
      await _videoPlayerController?.pause();
      ref
          .read(liveMonitoringProvider.notifier)
          .setSourceMode(CameraSourceMode.simulated);
    }
  }

  Future<void> _scanSingleSnapshot() async {
    try {
      await _picker.pickImage(source: ImageSource.gallery);
    } catch (_) {
      // Fallback cleanly on headless/desktop environments
    }
    await ref.read(liveMonitoringProvider.notifier).runOnDemandFrameScan();
    if (!mounted) return;
    final detCount =
        ref.read(liveMonitoringProvider).status.latestDetections.length;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Zakończono skanowanie klatki AI: zidentyfikowano $detCount obiektów (gatunki i stan zdrowia).',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bundleAsync = ref.watch(activeTankBundleProvider);
    final monitoring = ref.watch(liveMonitoringProvider);
    final detections = monitoring.status.latestDetections;

    return bundleAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Błąd wczytywania Wideo 24/7: $e')),
      data: (bundle) {
        if (bundle == null) {
          return const Center(child: Text('Wybierz akwarium.'));
        }

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            // Source selector chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: CameraSourceMode.values.map((mode) {
                  final selected = monitoring.selectedSource == mode;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(AppStrings.cameraSourceLabel(mode)),
                      selected: selected,
                      onSelected: (_) => _selectSource(mode),
                    ),
                  );
                }).toList(),
              ),
            ),
            if (_cameraFallbackNotice != null) ...[
              const SizedBox(height: 8),
              GlassCard(
                padding: const EdgeInsets.all(10),
                borderColor: AppColors.secondaryCyan.withValues(alpha: 0.55),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline_rounded,
                        size: 18, color: AppColors.secondaryCyan),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _cameraFallbackNotice!,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 10),

            // Live Video Viewport + Synchronized 60 FPS AI HUD Overlay
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.darkShadow
                        : AppColors.lightShadow,
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                    spreadRadius: -6,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: AspectRatio(
                  aspectRatio: 16 / 10,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _buildVideoFeedLayer(
                        context: context,
                        aquariumId: bundle.aquarium.id,
                        tankType: bundle.aquarium.tankType,
                        sourceMode: monitoring.selectedSource,
                        detections: detections,
                        monitoring: monitoring,
                      ),
                      if (_isHardwareOrVideoFeed(monitoring.selectedSource))
                        LayoutBuilder(
                          builder: (ctx, constraints) {
                            return GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTapDown: (details) => _handleViewportTap(
                                context: context,
                                aquariumId: bundle.aquarium.id,
                                localPos: details.localPosition,
                                viewportSize: constraints.biggest,
                                detections: detections,
                              ),
                              child: CustomPaint(
                                painter: AquariumHudPainter(
                                  detections: detections,
                                  showSpecies: monitoring.showSpeciesHud,
                                  showDiseases: monitoring.showDiseaseHud,
                                  showBehavior: monitoring.showBehaviorHud,
                                ),
                              ),
                            );
                          },
                        ),
                      // Top frosted viewfinder badges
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
                                  ? 'LIVE 60 FPS • AI 1 kl./${monitoring.status.samplingIntervalSeconds}s'
                                  : 'Wstrzymany',
                              color: monitoring.status.isRunning
                                  ? AppColors.primaryTeal
                                  : AppColors.warning,
                              pulsing: monitoring.status.isRunning,
                              frostedDark: true,
                            ),
                            StatusBadge(
                              label: 'Klatki AI: ${monitoring.status.framesAnalyzed}',
                              color: AppColors.secondaryCyan,
                              frostedDark: true,
                            ),
                          ],
                        ),
                      ),
                      // Bottom overlay quick snapshot pill
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Material(
                          color: const Color(0xBD071626),
                          shape: StadiumBorder(
                            side: BorderSide(
                              color: Colors.white.withValues(alpha: 0.26),
                            ),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: _scanSingleSnapshot,
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.camera_alt_outlined,
                                    size: 15,
                                    color: Colors.white,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    'Skanuj klatkę',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Auto-Discovery Banner (Feature 2)
            if (monitoring.autoDiscoveryPrompt != null &&
                monitoring.autoDiscoveryPrompt!.aquariumId ==
                    bundle.aquarium.id) ...[
              GlassCard(
                borderColor: AppColors.secondaryCyan,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.auto_awesome_rounded,
                            color: AppColors.secondaryCyan),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Wykryto nowy gatunek na wideo: '
                            '${monitoring.autoDiscoveryPrompt!.speciesNamePl} '
                            '(${monitoring.autoDiscoveryPrompt!.detectedCount} szt.)',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Pewność rozpoznania: ${(monitoring.autoDiscoveryPrompt!.confidence * 100).round()}%. '
                      'Dodanie natychmiast zaktualizuje progi parametrów wody i obciążenie biologiczne.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () async {
                              final p = monitoring.autoDiscoveryPrompt!;
                              await ref
                                  .read(appActionsProvider)
                                  .addOrUpdateInhabitant(
                                    aquariumId: p.aquariumId,
                                    speciesId: p.speciesId,
                                    quantity: p.detectedCount,
                                    source: DiscoverySource.videoAutoDetected,
                                    confidence: p.confidence,
                                  );
                              ref
                                  .read(liveMonitoringProvider.notifier)
                                  .dismissAutoDiscovery();
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Dodano ${p.speciesNamePl} (${p.detectedCount} szt.) do obsady akwarium!',
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.add_rounded, size: 18),
                            label: const Text('Dodaj do akwarium'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton(
                          onPressed: () => ref
                              .read(liveMonitoringProvider.notifier)
                              .dismissAutoDiscovery(),
                          child: const Text(AppStrings.ignore),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
            ],

            // HUD layer toggles + 24/7 Monitoring Controls
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Sterowanie monitoringiem 24/7',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ),
                      FilledButton.tonalIcon(
                        style: FilledButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                        ),
                        onPressed: () => ref
                            .read(liveMonitoringProvider.notifier)
                            .toggleMonitoring(),
                        icon: Icon(
                          monitoring.status.isRunning
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          size: 16,
                        ),
                        label: Text(
                          monitoring.status.isRunning ? 'Wstrzymaj' : 'Wznów',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      FilterChip(
                        label: const Text(AppStrings.hudSpecies),
                        selected: monitoring.showSpeciesHud,
                        onSelected: (v) => ref
                            .read(liveMonitoringProvider.notifier)
                            .setHudVisibility(species: v),
                      ),
                      FilterChip(
                        label: const Text(AppStrings.hudDiseases),
                        selected: monitoring.showDiseaseHud,
                        onSelected: (v) => ref
                            .read(liveMonitoringProvider.notifier)
                            .setHudVisibility(disease: v),
                      ),
                      FilterChip(
                        label: const Text(AppStrings.hudBehavior),
                        selected: monitoring.showBehaviorHud,
                        onSelected: (v) => ref
                            .read(liveMonitoringProvider.notifier)
                            .setHudVisibility(behavior: v),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Text(
                        'Interwał próbkowania:',
                        style: TextStyle(fontSize: 12),
                      ),
                      ...[1, 2, 5, 10].map((sec) {
                        final active =
                            monitoring.status.samplingIntervalSeconds == sec;
                        return ChoiceChip(
                          visualDensity: VisualDensity.compact,
                          label: Text('${sec}s'),
                          selected: active,
                          onSelected: (_) => ref
                              .read(liveMonitoringProvider.notifier)
                              .setSamplingInterval(sec),
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      StatusBadge(
                        label: monitoring.status.isRemoteBackendWorker
                            ? 'Worker 24/7 (Backend)'
                            : 'Tryb lokalny (Prototyp)',
                        color: monitoring.status.isRemoteBackendWorker
                            ? AppColors.healthy
                            : AppColors.secondaryCyan,
                      ),
                      if (monitoring.status.isRemoteBackendWorker)
                        StatusBadge(
                          label: switch (monitoring.wsConnectionState) {
                            WsConnectionState.connected => 'WebSocket: Połączony',
                            WsConnectionState.connecting => 'WebSocket: Łączenie...',
                            WsConnectionState.reconnecting =>
                              'WebSocket: Ponowne łączenie...',
                            WsConnectionState.disconnected =>
                              'WebSocket: Rozłączony',
                          },
                          color: switch (monitoring.wsConnectionState) {
                            WsConnectionState.connected => AppColors.healthy,
                            WsConnectionState.connecting ||
                            WsConnectionState.reconnecting =>
                              AppColors.warning,
                            WsConnectionState.disconnected => AppColors.critical,
                          },
                          pulsing: monitoring.wsConnectionState ==
                              WsConnectionState.connected,
                        ),
                      Text(
                        'Czas pracy: ${monitoring.status.uptime.inMinutes} min',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    monitoring.status.isRemoteBackendWorker
                        ? AppStrings.monitoringBackendNote
                        : AppStrings.monitoringPrototypeNote,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 11.5,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Segmented sub-navigation
            SegmentedButton<_VideoSubView>(
              segments: const [
                ButtonSegment(
                  value: _VideoSubView.detections,
                  label: Text('Detekcje'),
                  icon: Icon(Icons.radar_rounded, size: 16),
                ),
                ButtonSegment(
                  value: _VideoSubView.behavior,
                  label: Text('Zachowanie'),
                  icon: Icon(Icons.show_chart_rounded, size: 16),
                ),
                ButtonSegment(
                  value: _VideoSubView.timeline,
                  label: Text('Oś 24h'),
                  icon: Icon(Icons.history_rounded, size: 16),
                ),
              ],
              selected: {_subView},
              onSelectionChanged: (s) => setState(() => _subView = s.first),
            ),
            const SizedBox(height: 12),

            switch (_subView) {
              _VideoSubView.detections => _buildDetectionsList(
                  context,
                  bundle.aquarium.id,
                  detections,
                ),
              _VideoSubView.behavior => _buildBehaviorPanel(context, bundle),
              _VideoSubView.timeline => _buildTimeline(context, bundle),
            },
          ],
        );
      },
    );
  }

  bool _isHardwareOrVideoFeed(CameraSourceMode sourceMode) {
    if (sourceMode == CameraSourceMode.phoneCamera &&
        _cameraController != null &&
        _cameraController!.value.isInitialized) {
      return true;
    }
    if (sourceMode == CameraSourceMode.localVideo &&
        _videoPlayerController != null &&
        _videoPlayerController!.value.isInitialized) {
      return true;
    }
    return false;
  }

  Widget _buildVideoFeedLayer({
    required BuildContext context,
    required String aquariumId,
    required TankType tankType,
    required CameraSourceMode sourceMode,
    required List<VideoFrameDetection> detections,
    required LiveMonitoringState monitoring,
  }) {
    if (sourceMode == CameraSourceMode.phoneCamera &&
        _cameraController != null &&
        _cameraController!.value.isInitialized) {
      return CameraPreview(_cameraController!);
    }
    if (sourceMode == CameraSourceMode.localVideo &&
        _videoPlayerController != null &&
        _videoPlayerController!.value.isInitialized) {
      return FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: _videoPlayerController!.value.size.width,
          height: _videoPlayerController!.value.size.height,
          child: VideoPlayer(_videoPlayerController!),
        ),
      );
    }
    return SimulatedTankCanvas(
      tankType: tankType,
      detections: detections,
      showHud: true,
      showSpecies: monitoring.showSpeciesHud,
      showDiseases: monitoring.showDiseaseHud,
      showBehavior: monitoring.showBehaviorHud,
      showCameraChrome: true,
      onTapDetection: (d) {
        if (d.hasDisease) {
          showDiseaseDetailSheet(
            context: context,
            ref: ref,
            aquariumId: aquariumId,
            detection: d,
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${d.speciesNamePl} (${(d.speciesConfidence * 100).round()}%) • '
                'Zachowanie: ${AppStrings.behaviorTagLabel(d.behaviorTag)}',
              ),
            ),
          );
        }
      },
    );
  }

  Widget _buildDetectionsList(
    BuildContext context,
    String aquariumId,
    List<VideoFrameDetection> detections,
  ) {
    if (detections.isEmpty) {
      return const GlassCard(
        child: Text(
          'Oczekiwanie na pierwszą klatkę analizy wideo AI...',
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Śledzone ryby na bieżącej klatce (${detections.length})',
        ),
        const SizedBox(height: 8),
        ...detections.map((d) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GlassCard(
              borderColor:
                  d.hasDisease ? AppColors.critical.withValues(alpha: 0.7) : null,
              onTap: d.hasDisease
                  ? () => showDiseaseDetailSheet(
                        context: context,
                        ref: ref,
                        aquariumId: aquariumId,
                        detection: d,
                      )
                  : null,
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: (d.hasDisease
                            ? AppColors.critical
                            : AppColors.primaryTeal)
                        .withValues(alpha: 0.18),
                    child: Icon(
                      d.hasDisease
                          ? Icons.biotech_rounded
                          : Icons.visibility_rounded,
                      color: d.hasDisease
                          ? AppColors.critical
                          : AppColors.primaryTeal,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${d.speciesNamePl} (${d.trackId})',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Pewność gatunku: ${(d.speciesConfidence * 100).round()}% • '
                          '${AppStrings.behaviorTagLabel(d.behaviorTag)}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        if (d.hasDisease) ...[
                          const SizedBox(height: 6),
                          StatusBadge(
                            label:
                                '${AppStrings.diseaseFlagLabel(d.diseaseFlag)} • ${(d.diseaseConfidence * 100).round()}% — Kliknij po kartę kliniczną',
                            color: AppColors.critical,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (d.hasDisease)
                    const Icon(Icons.chevron_right_rounded,
                        color: AppColors.critical),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildBehaviorPanel(BuildContext context, TankBundle bundle) {
    final snaps = bundle.behaviors;
    final latest = bundle.latestBehavior;

    if (snaps.isEmpty || latest == null) {
      return const GlassCard(
        child: Text('Brak danych behawioralnych dla tego akwarium.'),
      );
    }

    final activitySpots = <FlSpot>[];
    final baselineSpots = <FlSpot>[];
    for (int i = 0; i < snaps.length; i++) {
      activitySpots.add(FlSpot(i.toDouble(), snaps[i].activityIndex));
      baselineSpots.add(FlSpot(i.toDouble(), snaps[i].baselineActivityIndex));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Aktywność ryb (24h) vs średnia z 7 dni',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 170,
                child: LineChart(
                  LineChartData(
                    minY: 0,
                    maxY: 100,
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 25,
                      getDrawingHorizontalLine: (_) => FlLine(
                        color: Theme.of(context).dividerColor.withValues(alpha: 0.4),
                        strokeWidth: 1,
                      ),
                    ),
                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 32,
                          interval: 25,
                          getTitlesWidget: (v, _) => Text(
                            v.toInt().toString(),
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: baselineSpots,
                        isCurved: true,
                        color: AppColors.secondaryCyan.withValues(alpha: 0.55),
                        dashArray: [5, 5],
                        barWidth: 2,
                        dotData: const FlDotData(show: false),
                      ),
                      LineChartBarData(
                        spots: activitySpots,
                        isCurved: true,
                        color: AppColors.primaryTeal,
                        barWidth: 3,
                        belowBarData: BarAreaData(
                          show: true,
                          color: AppColors.primaryTeal.withValues(alpha: 0.14),
                        ),
                        dotData: const FlDotData(show: false),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  StatusBadge(
                    label:
                        'Aktywność: ${latest.activityIndex.round()}/100 (baza ${latest.baselineActivityIndex.round()})',
                    color: (latest.baselineActivityIndex - latest.activityIndex) > 18
                        ? AppColors.warning
                        : AppColors.healthy,
                  ),
                  StatusBadge(
                    label: latest.surfaceTimePct > 25
                        ? 'Przyducha: ${latest.surfaceTimePct.round()}% przy tafli!'
                        : 'Przyducha: Brak (${latest.surfaceTimePct.round()}%)',
                    color: latest.surfaceTimePct > 25
                        ? AppColors.critical
                        : AppColors.healthy,
                  ),
                  StatusBadge(
                    label: latest.flashingEventsCount >= 3
                        ? 'Ocieranie się: Podwyższone (${latest.flashingEventsCount}×)!'
                        : 'Ocieranie się: W normie (${latest.flashingEventsCount}×)',
                    color: latest.flashingEventsCount >= 3
                        ? AppColors.warning
                        : AppColors.healthy,
                  ),
                  StatusBadge(
                    label: 'Ukrywanie: ${latest.hidingTimePct.round()}%',
                    color: latest.hidingTimePct > 30
                        ? AppColors.warning
                        : AppColors.secondaryCyan,
                  ),
                  StatusBadge(
                    label: 'Spójność ławicy: ${latest.schoolingCohesion.round()}%',
                    color: latest.schoolingCohesion < 60
                        ? AppColors.warning
                        : AppColors.primaryTeal,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimeline(BuildContext context, TankBundle bundle) {
    final filtered = bundle.videoEvents.where((e) {
      if (_timelineFilter != null && e.eventType != _timelineFilter) {
        return false;
      }
      return true;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                label: const Text('Wszystkie'),
                selected: _timelineFilter == null,
                onSelected: (_) => setState(() => _timelineFilter = null),
              ),
              const SizedBox(width: 6),
              ChoiceChip(
                label: const Text('Choroby'),
                selected: _timelineFilter == VideoEventType.diseaseSuspected,
                onSelected: (_) => setState(
                  () => _timelineFilter = VideoEventType.diseaseSuspected,
                ),
              ),
              const SizedBox(width: 6),
              ChoiceChip(
                label: const Text('Zachowanie'),
                selected: _timelineFilter == VideoEventType.behaviorAnomaly,
                onSelected: (_) => setState(
                  () => _timelineFilter = VideoEventType.behaviorAnomaly,
                ),
              ),
              const SizedBox(width: 6),
              ChoiceChip(
                label: const Text('Nowe gatunki'),
                selected: _timelineFilter == VideoEventType.speciesDiscovered,
                onSelected: (_) => setState(
                  () => _timelineFilter = VideoEventType.speciesDiscovered,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        if (filtered.isEmpty)
          const GlassCard(
            child: Text('Brak zarejestrowanych zdarzeń w wybranej kategorii.'),
          )
        else
          ...filtered.map((ev) {
            final color = severityColor(ev.severity);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                borderColor: color.withValues(alpha: 0.45),
                onTap: ev.detections.any((d) => d.hasDisease)
                    ? () => showDiseaseDetailSheet(
                          context: context,
                          ref: ref,
                          aquariumId: bundle.aquarium.id,
                          detection:
                              ev.detections.firstWhere((d) => d.hasDisease),
                        )
                    : null,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        StatusBadge(
                          label: AppStrings.videoEventTypeLabel(ev.eventType),
                          color: color,
                        ),
                        Text(
                          '${(ev.confidence * 100).round()}% • ${formatTimeAgoPl(ev.timestamp)}',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      ev.titlePl,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      ev.summaryPl,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (ev.eventType == VideoEventType.diseaseSuspected) ...[
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                          ),
                          onPressed: () async {
                            final nextStatus = await ref
                                .read(appActionsProvider)
                                .cycleDiseaseRecoveryStatus(ev);
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Zaktualizowano status choroby: $nextStatus.',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.healing_rounded, size: 15),
                          label: Text(
                            ev.summaryPl.startsWith('[Status: Wyleczona]')
                                ? 'Status: Wyleczona (zmień)'
                                : ev.summaryPl.startsWith(
                                        '[Status: W trakcie leczenia]',
                                      )
                                    ? 'Oznacz jako: Wyleczona'
                                    : 'Oznacz jako: W trakcie leczenia',
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  void _handleViewportTap({
    required BuildContext context,
    required String aquariumId,
    required Offset localPos,
    required Size viewportSize,
    required List<VideoFrameDetection> detections,
  }) {
    if (viewportSize.width <= 0 || viewportSize.height <= 0) return;
    final nx = localPos.dx / viewportSize.width;
    final ny = localPos.dy / viewportSize.height;

    for (final d in detections) {
      final r = d.normalizedRect;
      final hit = nx >= r.left - 0.03 &&
          nx <= r.left + r.width + 0.03 &&
          ny >= r.top - 0.03 &&
          ny <= r.top + r.height + 0.03;
      if (!hit) continue;

      if (d.hasDisease) {
        showDiseaseDetailSheet(
          context: context,
          ref: ref,
          aquariumId: aquariumId,
          detection: d,
        );
      } else {
        final sp = ref.read(speciesMapProvider)[d.speciesId];
        showModalBottomSheet<void>(
          context: context,
          showDragHandle: true,
          builder: (ctx) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${d.speciesNamePl} (${d.trackId})',
                    style: Theme.of(ctx)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  if (sp != null)
                    Text(
                      sp.scientificName,
                      style: Theme.of(ctx).textTheme.bodySmall,
                    ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      StatusBadge(
                        label:
                            'Pewność ID: ${(d.speciesConfidence * 100).round()}%',
                        color: AppColors.primaryTeal,
                      ),
                      StatusBadge(
                        label: AppStrings.behaviorTagLabel(d.behaviorTag),
                        color: AppColors.secondaryCyan,
                      ),
                      const StatusBadge(
                        label: 'Brak objawów chorobowych',
                        color: AppColors.healthy,
                      ),
                    ],
                  ),
                  if (sp != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      'Wymagania: ${sp.tempMinC.round()}–${sp.tempMaxC.round()}°C • '
                      'pH ${sp.phMin.toStringAsFixed(1)}–${sp.phMax.toStringAsFixed(1)} • '
                      'Min. zbiornik ${sp.minTankLiters.round()} L',
                      style: Theme.of(ctx).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      sp.compatibilityNotesPl,
                      style: Theme.of(ctx).textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      }
      return;
    }
  }
}

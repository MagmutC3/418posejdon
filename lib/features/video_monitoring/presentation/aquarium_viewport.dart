import 'package:camera/camera.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import '../../../core/adapters/prototype/local_video_sources.dart';
import '../../../core/adapters/remote_stubs/remote_adapters.dart';
import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/ports/video_source_adapter.dart';
import '../application/monitoring.dart';
import 'aquarium_painters.dart';

/// User-picked local video file path per aquarium (session only).
class LocalVideoPaths extends Notifier<Map<String, String>> {
  @override
  Map<String, String> build() => const {};
  void set(String aquariumId, String path) => state = {...state, aquariumId: path};
}

final localVideoPathProvider = NotifierProvider<LocalVideoPaths, Map<String, String>>(LocalVideoPaths.new);

/// Live viewport: renders the active video source (simulated canvas, phone
/// camera, local file) with the AI HUD on top. Falls back to the simulated
/// canvas whenever a real source is unavailable.
class AquariumViewport extends ConsumerStatefulWidget {
  const AquariumViewport({
    super.key,
    required this.aquariumId,
    this.compact = false,
    this.layers = const HudLayers(),
    this.onDetectionTap,
    this.highlightTrackId,
    this.overlays = const [],
  });

  final String aquariumId;
  final bool compact;
  final HudLayers layers;
  final void Function(VideoFrameDetection detection)? onDetectionTap;
  final int? highlightTrackId;
  final List<Widget> overlays;

  @override
  ConsumerState<AquariumViewport> createState() => _AquariumViewportState();
}

class _AquariumViewportState extends ConsumerState<AquariumViewport> with SingleTickerProviderStateMixin {
  late final AnimationController _ticker = AnimationController(vsync: this, duration: const Duration(seconds: 1))..repeat();
  VideoSourceAdapter? _adapter;
  CameraSourceMode _mode = CameraSourceMode.simulated;
  String? _videoPath;
  VideoSourceAvailability _availability = VideoSourceAvailability.available;
  bool _switching = false;

  @override
  void dispose() {
    _ticker.dispose();
    _releaseGrabber();
    _adapter?.dispose();
    super.dispose();
  }

  void _releaseGrabber() {
    if (!widget.compact) {
      try {
        ref.read(monitoringProvider.notifier).frameGrabber = null;
      } catch (_) {}
    }
  }

  Future<void> _switchSource(CameraSourceMode mode, String? path) async {
    if (_switching) return;
    _switching = true;
    final old = _adapter;
    _adapter = null;
    _releaseGrabber();
    await old?.dispose();
    final VideoSourceAdapter next = switch (mode) {
      CameraSourceMode.simulated => SimulatedVideoSource(),
      CameraSourceMode.phoneCamera => LocalCameraAdapter(),
      CameraSourceMode.localVideo => LocalVideoFileAdapter(path),
      CameraSourceMode.rtsp => RtspVideoSourceStub(ref.read(aquariumByIdProvider(widget.aquariumId))?.rtspUrl),
    };
    final availability = await next.initialize();
    if (!mounted) {
      await next.dispose();
      _switching = false;
      return;
    }
    setState(() {
      _adapter = next;
      _mode = mode;
      _videoPath = path;
      _availability = availability;
    });
    if (availability == VideoSourceAvailability.available && !widget.compact) {
      ref.read(monitoringProvider.notifier).frameGrabber = next.captureFrame;
    }
    _switching = false;
  }

  @override
  Widget build(BuildContext context) {
    final aquarium = ref.watch(aquariumByIdProvider(widget.aquariumId));
    final scene = ref.watch(simulatedSceneProvider(widget.aquariumId));
    final engine = ref.watch(visionEngineProvider);
    final monitoring = ref.watch(monitoringProvider);
    final desired = widget.compact ? CameraSourceMode.simulated : (aquarium?.cameraSourceMode ?? CameraSourceMode.simulated);
    final path = ref.watch(localVideoPathProvider.select((m) => m[widget.aquariumId]));
    if (desired != _mode || (desired == CameraSourceMode.localVideo && path != _videoPath) || (_adapter == null && !_switching)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _switchSource(desired, path);
      });
    }

    final realAvailable = _availability == VideoSourceAvailability.available && _mode != CameraSourceMode.simulated;
    final adapter = _adapter;
    Widget? realPreview;
    if (realAvailable && adapter is LocalCameraAdapter && adapter.controller != null) {
      realPreview = FittedBox(
        fit: BoxFit.cover,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: adapter.controller!.value.previewSize?.height ?? 720,
          height: adapter.controller!.value.previewSize?.width ?? 1280,
          child: CameraPreview(adapter.controller!),
        ),
      );
    } else if (realAvailable && adapter is LocalVideoFileAdapter && adapter.controller != null) {
      final c = adapter.controller!;
      realPreview = FittedBox(
        fit: BoxFit.cover,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(width: c.value.size.width, height: c.value.size.height, child: VideoPlayer(c)),
      );
    }

    String? fallbackNote;
    if (!widget.compact && _mode != CameraSourceMode.simulated && !realAvailable) {
      fallbackNote = switch (_mode) {
        CameraSourceMode.phoneCamera => _availability == VideoSourceAvailability.permissionDenied ? S.cameraDenied : S.cameraFallback,
        CameraSourceMode.localVideo => S.noVideoPicked,
        CameraSourceMode.rtsp => S.rtspNotConfigured,
        CameraSourceMode.simulated => null,
      };
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.compact ? 14 : 18),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: widget.onDetectionTap == null
                ? null
                : (details) {
                    final t = ref.read(sceneClockProvider).elapsedMilliseconds / 1000;
                    final dets = engine.isRemote ? monitoring.latestDetections : [for (final p in scene.posesAt(t)) p.toDetection()];
                    final nx = details.localPosition.dx / size.width;
                    final ny = details.localPosition.dy / size.height;
                    final hits = dets.where((d) => d.normalizedRect.contains(nx, ny)).toList()
                      ..sort((a, b) => (a.normalizedRect.width * a.normalizedRect.height)
                          .compareTo(b.normalizedRect.width * b.normalizedRect.height));
                    if (hits.isNotEmpty) widget.onDetectionTap!(hits.first);
                  },
            child: Stack(
              fit: StackFit.expand,
              children: [
                AnimatedBuilder(
                  animation: _ticker,
                  builder: (context, _) {
                    final t = ref.read(sceneClockProvider).elapsedMilliseconds / 1000;
                    final poses = scene.posesAt(t);
                    final dets = engine.isRemote ? monitoring.latestDetections : [for (final p in poses) p.toDetection()];
                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        if (realPreview != null)
                          realPreview
                        else
                          CustomPaint(
                            painter: SimulatedAquariumPainter(
                              poses: poses,
                              time: t,
                              marine: aquarium?.isMarine ?? false,
                              plantDensity: aquarium?.plantDensity ?? PlantDensity.medium,
                            ),
                          ),
                        CustomPaint(
                          painter: DetectionOverlayPainter(
                            detections: dets,
                            layers: widget.layers,
                            compact: widget.compact,
                            highlightTrackId: widget.highlightTrackId,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                if (fallbackNote != null)
                  Positioned(
                    left: 8,
                    right: 8,
                    bottom: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline, color: Colors.white70, size: 16),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(fallbackNote, style: const TextStyle(color: Colors.white, fontSize: 11), maxLines: 3),
                          ),
                        ],
                      ),
                    ),
                  ),
                ...widget.overlays,
              ],
            ),
          );
        },
      ),
    );
  }
}

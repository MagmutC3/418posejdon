import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/domain/models.dart';
import 'aquarium_hud_painter.dart';

/// Silky 60 FPS underwater aquarium camera simulator with species-authentic
/// illustrated fish/shrimp models, biotope-tailored aquascapes, water caustics,
/// natural swimming physics, and synchronized 60 FPS AI HUD bracket tracking.
class SimulatedTankCanvas extends StatefulWidget {
  const SimulatedTankCanvas({
    super.key,
    required this.tankType,
    required this.detections,
    this.animate = true,
    this.showHud = false,
    this.showSpecies = true,
    this.showDiseases = true,
    this.showBehavior = true,
    this.showCameraChrome = false,
    this.onTapDetection,
  });

  final TankType tankType;
  final List<VideoFrameDetection> detections;
  final bool animate;
  final bool showHud;
  final bool showSpecies;
  final bool showDiseases;
  final bool showBehavior;
  final bool showCameraChrome;
  final ValueChanged<VideoFrameDetection>? onTapDetection;

  @override
  State<SimulatedTankCanvas> createState() => _SimulatedTankCanvasState();
}

class _SimulatedTankCanvasState extends State<SimulatedTankCanvas>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double _elapsedSec = 0.0;
  DateTime _lastTick = DateTime.now();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );
    if (widget.animate) {
      _controller.addListener(_onTick);
      _controller.repeat();
    }
  }

  void _onTick() {
    final now = DateTime.now();
    final dt = now.difference(_lastTick).inMicroseconds / 1e6;
    _lastTick = now;
    // Clamp dt so tab switches / test pumps never cause giant jumps
    _elapsedSec += dt.clamp(0.0, 0.05);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTick);
    _controller.dispose();
    super.dispose();
  }

  void _handleTap(Offset localPos, Size size) {
    final callback = widget.onTapDetection;
    if (callback == null || widget.detections.isEmpty) return;

    final timeSec = widget.animate ? _elapsedSec : 0.0;
    for (int i = 0; i < widget.detections.length; i++) {
      final d = widget.detections[i];
      final pose = _computeFishPose(
        d: d,
        index: i,
        timeSec: timeSec,
        size: size,
        animate: widget.animate,
      );
      if (pose.boundingRect.inflate(10).contains(localPos)) {
        callback(d);
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        return GestureDetector(
          behavior: widget.onTapDetection != null
              ? HitTestBehavior.opaque
              : HitTestBehavior.translucent,
          onTapDown: widget.onTapDetection == null
              ? null
              : (details) => _handleTap(details.localPosition, size),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final timeSec = widget.animate ? _elapsedSec : 0.0;
              return CustomPaint(
                painter: _AquariumScenePainter(
                  timeSec: timeSec,
                  animate: widget.animate,
                  tankType: widget.tankType,
                  detections: widget.detections,
                  showHud: widget.showHud,
                  showSpecies: widget.showSpecies,
                  showDiseases: widget.showDiseases,
                  showBehavior: widget.showBehavior,
                  showCameraChrome: widget.showCameraChrome,
                ),
                size: Size.infinite,
              );
            },
          ),
        );
      },
    );
  }
}

class _FishPose {
  const _FishPose({
    required this.center,
    required this.rx,
    required this.ry,
    required this.facingRight,
    required this.tailSwing,
    required this.pitchRad,
    required this.boundingRect,
  });

  final Offset center;
  final double rx;
  final double ry;
  final bool facingRight;
  final double tailSwing;
  final double pitchRad;
  final Rect boundingRect;
}

/// Computes continuous, organic 60 FPS swimming motion derived deterministically
/// from trackId & behavior so each fish glides smoothly instead of jumping every 2s.
_FishPose _computeFishPose({
  required VideoFrameDetection d,
  required int index,
  required double timeSec,
  required Size size,
  required bool animate,
}) {
  final seed = d.trackId.hashCode.abs() % 97;
  final phaseOffset = seed * 0.43 + index * 1.37;

  // Base normalized size scaled gracefully to viewport
  final boxW = (d.normalizedRect.width * size.width).clamp(48.0, size.width * 0.34);
  final boxH = (d.normalizedRect.height * size.height).clamp(30.0, size.height * 0.30);

  if (!animate) {
    final cx = (d.normalizedRect.left + d.normalizedRect.width / 2) * size.width;
    final cy = (d.normalizedRect.top + d.normalizedRect.height / 2) * size.height;
    final rect = Rect.fromCenter(center: Offset(cx, cy), width: boxW, height: boxH);
    return _FishPose(
      center: Offset(cx, cy),
      rx: boxW * 0.36,
      ry: boxH * 0.30,
      facingRight: index.isEven,
      tailSwing: 0.25,
      pitchRad: 0.0,
      boundingRect: rect,
    );
  }

  final isShrimp = d.speciesId.contains('krewetka');
  final isBottom = d.speciesId.contains('kirysek') ||
      d.speciesId.contains('zbrojnik') ||
      d.speciesId.contains('babka') ||
      isShrimp;

  final speed = switch (d.behaviorTag) {
    BehaviorTag.surfaceGasping => 0.55,
    BehaviorTag.flashing => 1.05,
    BehaviorTag.chasingAggression => 1.25,
    BehaviorTag.lethargy => 0.18,
    _ => isShrimp ? 0.24 : (isBottom ? 0.38 : 0.52 + (seed % 5) * 0.07),
  };

  final t = timeSec * speed + phaseOffset;

  // Smooth figure-8 / wide horizontal cruising path across the tank
  final normX = 0.5 + math.sin(t * 0.85) * (isShrimp ? 0.26 : 0.34);
  final vx = math.cos(t * 0.85) * 0.85;

  double baseY;
  double ampY;
  if (d.behaviorTag == BehaviorTag.surfaceGasping) {
    baseY = 0.19 + (index % 3) * 0.04;
    ampY = 0.025;
  } else if (isBottom) {
    baseY = 0.77 + (index % 2) * 0.04;
    ampY = 0.025;
  } else if (d.behaviorTag == BehaviorTag.flashing) {
    baseY = 0.62 + (index % 2) * 0.08;
    ampY = 0.11;
  } else {
    baseY = 0.32 + ((index * 0.17 + (seed % 7) * 0.04) % 0.36);
    ampY = 0.075;
  }

  final normY = (baseY + math.sin(t * 1.45 + index) * ampY).clamp(0.14, 0.84);
  final vy = math.cos(t * 1.45 + index) * ampY * 1.45;

  final cx = normX * size.width;
  final cy = normY * size.height;
  final facingRight = vx >= 0;

  // Natural tail oscillation & subtle pitch angle matching climb/dive
  final tailFreq = d.behaviorTag == BehaviorTag.surfaceGasping
      ? 14.0
      : (d.behaviorTag == BehaviorTag.flashing ? 16.0 : 8.5 + (seed % 4));
  final tailSwing = math.sin(timeSec * tailFreq + phaseOffset);
  final pitchRad = d.behaviorTag == BehaviorTag.surfaceGasping
      ? (facingRight ? -0.22 : 0.22)
      : (vy * 1.15).clamp(-0.22, 0.22) * (facingRight ? 1.0 : -1.0);

  final rect = Rect.fromCenter(center: Offset(cx, cy), width: boxW, height: boxH);
  return _FishPose(
    center: Offset(cx, cy),
    rx: boxW * 0.36,
    ry: boxH * 0.30,
    facingRight: facingRight,
    tailSwing: tailSwing,
    pitchRad: pitchRad,
    boundingRect: rect,
  );
}

class _AquariumScenePainter extends CustomPainter {
  const _AquariumScenePainter({
    required this.timeSec,
    required this.animate,
    required this.tankType,
    required this.detections,
    required this.showHud,
    required this.showSpecies,
    required this.showDiseases,
    required this.showBehavior,
    required this.showCameraChrome,
  });

  final double timeSec;
  final bool animate;
  final TankType tankType;
  final List<VideoFrameDetection> detections;
  final bool showHud;
  final bool showSpecies;
  final bool showDiseases;
  final bool showBehavior;
  final bool showCameraChrome;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final phase = timeSec * 1.3;

    // 1. Deep, luminous underwater gradient tailored to tank biotope
    final waterColors = switch (tankType) {
      TankType.marine => const [
          Color(0xFF0E68B8),
          Color(0xFF093E78),
          Color(0xFF041C3B),
        ],
      TankType.biotope => const [
          Color(0xFF3E5238),
          Color(0xFF213125),
          Color(0xFF0D1714),
        ],
      TankType.quarantine => const [
          Color(0xFF1A6A8F),
          Color(0xFF0E415C),
          Color(0xFF072132),
        ],
      _ => const [
          Color(0xFF117684),
          Color(0xFF0A4A5B),
          Color(0xFF05212E),
        ],
    };

    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: waterColors,
        ).createShader(rect),
    );

    // 2. Shimmering top water surface meniscus + animated sun caustic shafts
    _drawWaterSurfaceAndCaustics(canvas, size, phase);

    // 3. Biotope-authentic aquascape background (rocks, corals, plants, driftwood)
    final floorHeight = size.height * 0.16;
    _drawAquascapeDecor(canvas, size, floorHeight, phase);

    // 4. Suspended water micro-particles / subtle bokeh depth
    _drawMicroParticles(canvas, size, timeSec);

    // 5. Rising aeration / CO2 pearling bubbles
    _drawBubbles(canvas, size, timeSec);

    // 6. Detailed species-authentic 60 FPS fish & shrimp models
    final liveRects = <Rect>[];
    for (int i = 0; i < detections.length; i++) {
      final d = detections[i];
      final pose = _computeFishPose(
        d: d,
        index: i,
        timeSec: timeSec,
        size: size,
        animate: animate,
      );
      liveRects.add(pose.boundingRect);
      _drawSpeciesFish(canvas, d, pose, i, timeSec);
    }

    // 7. Synchronized 60 FPS minimalist AI Vision HUD brackets (if enabled)
    if (showHud && detections.isNotEmpty) {
      paintAquariumHud(
        canvas: canvas,
        size: size,
        detections: detections,
        showSpecies: showSpecies,
        showDiseases: showDiseases,
        showBehavior: showBehavior,
        overridePixelRects: liveRects,
      );
    }

    // 8. Subtle clean optical camera viewfinder guides
    if (showCameraChrome) {
      _drawCameraViewfinderGuides(canvas, size);
    }
  }

  void _drawWaterSurfaceAndCaustics(Canvas canvas, Size size, double phase) {
    // Animated light shafts
    for (int i = 0; i < 4; i++) {
      final baseX = size.width * (0.12 + i * 0.25) + math.sin(phase * 0.65 + i * 1.4) * 14;
      final rayPath = Path()
        ..moveTo(baseX, 0)
        ..lineTo(baseX + 34, 0)
        ..lineTo(baseX - 18, size.height * 0.88)
        ..lineTo(baseX - 58, size.height * 0.88)
        ..close();
      canvas.drawPath(
        rayPath,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withValues(alpha: 0.13),
              Colors.white.withValues(alpha: 0.0),
            ],
          ).createShader(Rect.fromLTWH(0, 0, size.width, size.height * 0.88)),
      );
    }

    // Gentle rippling surface highlight band
    final surfacePath = Path()..moveTo(0, 0);
    for (double x = 0; x <= size.width; x += 16) {
      final y = 6.0 + math.sin(x * 0.045 + phase * 1.8) * 2.2;
      surfacePath.lineTo(x, y);
    }
    surfacePath
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(
      surfacePath,
      Paint()..color = Colors.white.withValues(alpha: 0.18),
    );
  }

  void _drawAquascapeDecor(
    Canvas canvas,
    Size size,
    double floorHeight,
    double phase,
  ) {
    final floorY = size.height - floorHeight;

    // Gentle contoured substrate hill
    final subColors = switch (tankType) {
      TankType.marine => const [Color(0xFFD6CBB5), Color(0xFF9C917D)],
      TankType.biotope => const [Color(0xFF7B6347), Color(0xFF423222)],
      TankType.quarantine => const [Color(0xFF0E2B3D), Color(0xFF081B27)],
      _ => const [Color(0xFF2B3B3A), Color(0xFF141E20)],
    };

    final floorPath = Path()
      ..moveTo(0, floorY + 6)
      ..quadraticBezierTo(size.width * 0.28, floorY - 7, size.width * 0.56, floorY + 2)
      ..quadraticBezierTo(size.width * 0.80, floorY + 9, size.width, floorY - 4)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      floorPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: subColors,
        ).createShader(Rect.fromLTWH(0, floorY - 8, size.width, floorHeight + 10)),
    );

    if (tankType == TankType.quarantine) {
      // Hygienic sponge filter silhouette on left
      final filterPaint = Paint()..color = const Color(0xFF1F384A);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(size.width * 0.07, floorY - 34, 22, 36),
          const Radius.circular(6),
        ),
        filterPaint,
      );
      canvas.drawRect(
        Rect.fromLTWH(size.width * 0.07 + 8, floorY - 62, 6, 30),
        Paint()..color = const Color(0xFF33576E),
      );
      return;
    }

    if (tankType == TankType.marine) {
      // Sculpted purple live-rock arches + swaying sea anemone & branching coral
      final rockBack = Path()
        ..moveTo(size.width * 0.02, floorY + 8)
        ..quadraticBezierTo(size.width * 0.16, floorY - 56, size.width * 0.34, floorY - 18)
        ..quadraticBezierTo(size.width * 0.44, floorY - 2, size.width * 0.48, floorY + 8)
        ..close();
      canvas.drawPath(rockBack, Paint()..color = const Color(0xFF3B2F63).withValues(alpha: 0.78));

      final rockRight = Path()
        ..moveTo(size.width * 0.62, floorY + 8)
        ..quadraticBezierTo(size.width * 0.78, floorY - 64, size.width * 0.96, floorY - 22)
        ..lineTo(size.width, floorY + 8)
        ..close();
      canvas.drawPath(rockRight, Paint()..color = const Color(0xFF2D2554).withValues(alpha: 0.85));

      // Waving coral anemone tentacles (warm pink/coral glow)
      final anemoneBase = Offset(size.width * 0.21, floorY - 32);
      final tentaclePaint = Paint()
        ..color = const Color(0xFFFB7185).withValues(alpha: 0.78)
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      for (int i = -3; i <= 3; i++) {
        final sway = math.sin(phase * 1.6 + i * 0.7) * 5;
        final path = Path()
          ..moveTo(anemoneBase.dx + i * 3.5, anemoneBase.dy + 4)
          ..quadraticBezierTo(
            anemoneBase.dx + i * 5 + sway,
            anemoneBase.dy - 14,
            anemoneBase.dx + i * 7 + sway * 1.3,
            anemoneBase.dy - 24 + i.abs() * 2,
          );
        canvas.drawPath(path, tentaclePaint);
      }

      // Staghorn coral silhouette on right rock
      final coralPaint = Paint()
        ..color = const Color(0xFF38BDF8).withValues(alpha: 0.45)
        ..strokeWidth = 4.2
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      final cx = size.width * 0.79;
      final cy = floorY - 40;
      canvas.drawLine(Offset(cx, cy + 12), Offset(cx - 10, cy - 16), coralPaint);
      canvas.drawLine(Offset(cx, cy + 12), Offset(cx + 12, cy - 18), coralPaint);
      canvas.drawLine(Offset(cx - 5, cy - 2), Offset(cx - 18, cy - 10), coralPaint);
      canvas.drawLine(Offset(cx + 6, cy - 4), Offset(cx + 22, cy - 8), coralPaint);
      return;
    }

    if (tankType == TankType.biotope) {
      // Dramatic Amazon driftwood root arching from left
      final woodPaint = Paint()
        ..color = const Color(0xFF2F1D13).withValues(alpha: 0.88)
        ..strokeWidth = 9
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      final root1 = Path()
        ..moveTo(0, floorY - 42)
        ..quadraticBezierTo(size.width * 0.22, floorY - 26, size.width * 0.42, floorY + 4);
      final root2 = Path()
        ..moveTo(size.width * 0.14, floorY - 34)
        ..quadraticBezierTo(size.width * 0.26, floorY - 52, size.width * 0.36, floorY - 14);
      canvas.drawPath(root1, woodPaint);
      canvas.drawPath(root2, woodPaint..strokeWidth = 5.5);
    }

    // Lush layered swaying aquatic plants (Planted / Freshwater / Biotope)
    final stems = tankType == TankType.biotope ? 5 : 9;
    for (int i = 0; i < stems; i++) {
      final x = size.width * (0.06 + i * (0.88 / stems));
      final sway = math.sin(phase * 1.15 + i * 0.85) * 9;
      final h = size.height * (0.28 + (i % 3) * 0.12);
      final shade = i.isEven
          ? const Color(0xFF10B981).withValues(alpha: 0.42)
          : const Color(0xFF059669).withValues(alpha: 0.56);

      final stemPath = Path()
        ..moveTo(x, floorY + 6)
        ..quadraticBezierTo(x + sway * 0.6, floorY - h * 0.5, x + sway * 1.3, floorY - h);
      canvas.drawPath(
        stemPath,
        Paint()
          ..color = shade
          ..strokeWidth = 3.2
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke,
      );

      // Individual delicate leaves along the stem
      final leafPaint = Paint()..color = shade;
      for (int l = 1; l <= 3; l++) {
        final f = l / 3.6;
        final lx = x + sway * f;
        final ly = floorY - h * f;
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(lx + (l.isEven ? 6 : -6), ly),
            width: 11,
            height: 4.5,
          ),
          leafPaint,
        );
      }
    }

    // Smooth river stones on floor
    final stonePaint = Paint()..color = const Color(0xFF334155).withValues(alpha: 0.65);
    canvas.drawOval(Rect.fromCenter(center: Offset(size.width * 0.22, floorY + 4), width: 34, height: 16), stonePaint);
    canvas.drawOval(Rect.fromCenter(center: Offset(size.width * 0.72, floorY + 5), width: 28, height: 14), stonePaint);
  }

  void _drawMicroParticles(Canvas canvas, Size size, double timeSec) {
    final pPaint = Paint()..color = Colors.white.withValues(alpha: 0.16);
    for (int i = 0; i < 14; i++) {
      final px = ((i * 73.0 + timeSec * (6 + i % 4)) % size.width);
      final py = ((i * 41.0 + math.sin(timeSec * 0.7 + i) * 12) % (size.height * 0.82)) + 10;
      canvas.drawCircle(Offset(px, py), 0.9 + (i % 2) * 0.6, pPaint);
    }
  }

  void _drawBubbles(Canvas canvas, Size size, double timeSec) {
    final stroke = Paint()
      ..color = Colors.white.withValues(alpha: 0.32)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    final shine = Paint()..color = Colors.white.withValues(alpha: 0.45);
    for (int i = 0; i < 9; i++) {
      final progress = ((timeSec * 0.18) + i * 0.13) % 1.0;
      final bx = size.width * (tankType == TankType.quarantine ? 0.10 : 0.90) +
          math.sin(timeSec * 2.4 + i * 1.1) * 7;
      final by = size.height * (0.94 - progress * 0.92);
      final r = 1.8 + (i % 3) * 1.1;
      canvas.drawCircle(Offset(bx, by), r, stroke);
      canvas.drawCircle(Offset(bx - r * 0.3, by - r * 0.3), r * 0.28, shine);
    }
  }

  void _drawSpeciesFish(
    Canvas canvas,
    VideoFrameDetection d,
    _FishPose pose,
    int index,
    double timeSec,
  ) {
    canvas.save();
    canvas.translate(pose.center.dx, pose.center.dy);
    if (!pose.facingRight) {
      canvas.scale(-1.0, 1.0);
    }
    canvas.rotate(pose.pitchRad);

    final rx = pose.rx;
    final ry = pose.ry;
    final swing = pose.tailSwing * (ry * 0.32);

    if (d.speciesId.contains('krewetka')) {
      _drawShrimpModel(canvas, d.speciesId, rx, ry, pose.tailSwing);
    } else if (d.speciesId.contains('blazenek')) {
      _drawClownfishModel(canvas, rx, ry, swing);
    } else if (d.speciesId.contains('neon')) {
      _drawNeonTetraModel(canvas, d.speciesId, rx, ry, swing);
    } else if (d.speciesId.contains('bojownik')) {
      _drawBettaModel(canvas, rx, ry, swing, timeSec);
    } else if (d.speciesId.contains('skalar')) {
      _drawAngelfishModel(canvas, rx, ry, swing);
    } else if (d.speciesId.contains('pterapogon')) {
      _drawCardinalfishModel(canvas, rx, ry, swing);
    } else if (d.speciesId.contains('kirysek')) {
      _drawCorydorasModel(canvas, rx, ry, swing);
    } else if (d.speciesId.contains('razbora')) {
      _drawRasboraModel(canvas, rx, ry, swing);
    } else if (d.speciesId.contains('gupik')) {
      _drawGuppyModel(canvas, rx, ry, swing);
    } else {
      _drawGenericTropicalFish(canvas, index, rx, ry, swing);
    }

    // Visual symptom cues attached directly to the swimming fish body
    if (d.diseaseFlag == DiseaseFlag.ich) {
      final ichPaint = Paint()..color = Colors.white.withValues(alpha: 0.95);
      canvas.drawCircle(Offset(-rx * 0.15, -ry * 0.18), 1.5, ichPaint);
      canvas.drawCircle(Offset(rx * 0.16, ry * 0.15), 1.4, ichPaint);
      canvas.drawCircle(Offset(-rx * 0.42, ry * 0.08), 1.3, ichPaint);
      canvas.drawCircle(Offset(rx * 0.02, -ry * 0.32), 1.2, ichPaint);
    } else if (d.diseaseFlag == DiseaseFlag.fungus) {
      canvas.drawCircle(
        Offset(-rx * 0.1, -ry * 0.45),
        4.2,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.65)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5),
      );
    }

    canvas.restore();
  }

  /// 1. Błazenek Ocellaris — Vibrant orange with 3 crisp white black-edged bands
  void _drawClownfishModel(Canvas canvas, double rx, double ry, double swing) {
    final orange = const Color(0xFFFF6B1A);
    final deepOrange = const Color(0xFFD9480F);

    // Rounded wagging tail fin with dark edge
    final tail = Path()
      ..moveTo(-rx * 0.78, 0)
      ..quadraticBezierTo(-rx * 1.25, -ry * 0.9 + swing, -rx * 1.42, -ry * 0.35 + swing)
      ..quadraticBezierTo(-rx * 1.48, swing, -rx * 1.42, ry * 0.35 + swing)
      ..quadraticBezierTo(-rx * 1.25, ry * 0.9 + swing, -rx * 0.78, 0)
      ..close();
    canvas.drawPath(tail, Paint()..color = orange);
    canvas.drawPath(
      tail,
      Paint()
        ..color = Colors.black87
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    // Dorsal & pelvic fins
    final dorsal = Path()
      ..moveTo(-rx * 0.45, -ry * 0.75)
      ..quadraticBezierTo(0, -ry * 1.45, rx * 0.42, -ry * 0.72)
      ..close();
    canvas.drawPath(dorsal, Paint()..color = orange);
    canvas.drawPath(
      dorsal,
      Paint()
        ..color = Colors.black87
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );

    // Tapered body
    final bodyRect = Rect.fromCenter(center: Offset.zero, width: rx * 1.95, height: ry * 1.85);
    final bodyPath = Path()..addOval(bodyRect);
    canvas.drawPath(
      bodyPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [const Color(0xFFFF8F3F), orange, deepOrange],
        ).createShader(bodyRect),
    );

    // 3 iconic white bands with thin black outlines clipped to body
    canvas.save();
    canvas.clipPath(bodyPath);
    final whitePaint = Paint()..color = Colors.white;
    final edgePaint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;

    for (final xPos in [rx * 0.38, -rx * 0.06, -rx * 0.62]) {
      final bandW = xPos == -rx * 0.06 ? rx * 0.25 : rx * 0.19;
      final band = Rect.fromCenter(center: Offset(xPos, 0), width: bandW, height: ry * 2.1);
      canvas.drawRect(band, whitePaint);
      canvas.drawRect(band, edgePaint);
    }
    canvas.restore();

    // Pectoral fin + glossy eye
    canvas.drawOval(
      Rect.fromCenter(center: Offset(rx * 0.14, ry * 0.22), width: rx * 0.32, height: ry * 0.42),
      Paint()..color = orange.withValues(alpha: 0.9),
    );
    _drawGlossyEye(canvas, Offset(rx * 0.62, -ry * 0.16), ry * 0.22);
  }

  /// 2. Neon Innesa / Neon Czerwony — Electric cyan dorsal beam + ruby red tail stripe
  void _drawNeonTetraModel(
    Canvas canvas,
    String speciesId,
    double rx,
    double ry,
    double swing,
  ) {
    final sry = ry * 0.68;
    // Translucent forked caudal fin
    final tail = Path()
      ..moveTo(-rx * 0.82, 0)
      ..lineTo(-rx * 1.48, -sry * 1.15 + swing)
      ..lineTo(-rx * 1.22, swing * 0.5)
      ..lineTo(-rx * 1.48, sry * 1.15 + swing)
      ..close();
    canvas.drawPath(tail, Paint()..color = const Color(0x66E0F2FE));

    // Delicate dorsal fin
    final dorsal = Path()
      ..moveTo(-rx * 0.15, -sry * 0.85)
      ..lineTo(-rx * 0.38, -sry * 1.65)
      ..lineTo(rx * 0.18, -sry * 0.85)
      ..close();
    canvas.drawPath(dorsal, Paint()..color = const Color(0x66BAE6FD));

    // Sleek silver body
    final bodyRect = Rect.fromCenter(center: Offset.zero, width: rx * 2.0, height: sry * 1.9);
    final bodyPath = Path()..addOval(bodyRect);
    canvas.drawPath(
      bodyPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: const [Color(0xFF94A3B8), Color(0xFFE2E8F0), Color(0xFFCBD5E1)],
        ).createShader(bodyRect),
    );

    // Iconic glowing cyan + ruby stripes clipped to body
    canvas.save();
    canvas.clipPath(bodyPath);
    // Ruby-red lower stripe
    final redStart = speciesId.contains('czerwony') ? -rx : -rx;
    final redWidth = speciesId.contains('czerwony') ? rx * 1.85 : rx * 1.15;
    canvas.drawRect(
      Rect.fromLTWH(redStart, 0, redWidth, sry * 1.1),
      Paint()..color = const Color(0xFFEF4444),
    );
    // Electric iridescent cyan stripe
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(-rx * 0.72, -sry * 0.52, rx * 1.48, sry * 0.54),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFF22D3EE),
    );
    canvas.restore();

    _drawGlossyEye(canvas, Offset(rx * 0.64, -sry * 0.14), sry * 0.28);
  }

  /// 3. Bojownik Wspaniały — Flowing magenta-violet veil fins undulating smoothly
  void _drawBettaModel(
    Canvas canvas,
    double rx,
    double ry,
    double swing,
    double timeSec,
  ) {
    final ripple = math.sin(timeSec * 5.2) * (ry * 0.22);

    // Sweeping half-moon veil tail
    final veilTail = Path()
      ..moveTo(-rx * 0.55, 0)
      ..cubicTo(
        -rx * 1.15,
        -ry * 1.7 + swing,
        -rx * 1.95,
        -ry * 1.1 + ripple,
        -rx * 1.85,
        swing,
      )
      ..cubicTo(
        -rx * 1.95,
        ry * 1.1 - ripple,
        -rx * 1.15,
        ry * 1.7 + swing,
        -rx * 0.55,
        0,
      )
      ..close();
    canvas.drawPath(
      veilTail,
      Paint()
        ..shader = LinearGradient(
          colors: const [Color(0xFFBE185D), Color(0xFFEC4899), Color(0xFF6366F1)],
        ).createShader(Rect.fromLTWH(-rx * 2, -ry * 1.8, rx * 1.6, ry * 3.6)),
    );

    // Flowing dorsal & anal fins
    final dorsal = Path()
      ..moveTo(-rx * 0.55, -ry * 0.65)
      ..quadraticBezierTo(-rx * 0.25, -ry * 1.95 + ripple * 0.5, rx * 0.28, -ry * 0.65)
      ..close();
    final anal = Path()
      ..moveTo(-rx * 0.55, ry * 0.65)
      ..quadraticBezierTo(-rx * 0.15, ry * 1.95 - ripple * 0.5, rx * 0.35, ry * 0.62)
      ..close();
    canvas.drawPath(dorsal, Paint()..color = const Color(0xCCEC4899));
    canvas.drawPath(anal, Paint()..color = const Color(0xCC9333EA));

    // Slender royal body
    final bodyRect = Rect.fromCenter(center: Offset(rx * 0.1, 0), width: rx * 1.65, height: ry * 1.35);
    canvas.drawOval(
      bodyRect,
      Paint()
        ..shader = LinearGradient(
          colors: const [Color(0xFF4F46E5), Color(0xFFDB2777)],
        ).createShader(bodyRect),
    );
    _drawGlossyEye(canvas, Offset(rx * 0.62, -ry * 0.14), ry * 0.21);
  }

  /// 4. Skalar Żaglowiec — Iconic tall triangular angelfish with dark vertical bars
  void _drawAngelfishModel(Canvas canvas, double rx, double ry, double swing) {
    final srx = rx * 0.85;
    final sry = ry * 1.35;

    // Tall trailing dorsal & ventral fins
    final bodyPath = Path()
      ..moveTo(srx * 1.05, 0)
      ..quadraticBezierTo(srx * 0.25, -sry * 0.95, -srx * 0.45, -sry * 1.75 + swing * 0.4)
      ..quadraticBezierTo(-srx * 0.40, -sry * 0.55, -srx * 0.72, 0)
      ..quadraticBezierTo(-srx * 0.40, sry * 0.55, -srx * 0.45, sry * 1.75 + swing * 0.4)
      ..quadraticBezierTo(srx * 0.25, sry * 0.95, srx * 1.05, 0)
      ..close();

    canvas.drawPath(
      bodyPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: const [Color(0xFFFEF08A), Color(0xFFE2E8F0), Color(0xFFFDE68A)],
        ).createShader(Rect.fromCenter(center: Offset.zero, width: srx * 2.2, height: sry * 3.2)),
    );

    // Delicate tail fin
    final tail = Path()
      ..moveTo(-srx * 0.68, 0)
      ..lineTo(-srx * 1.25, -sry * 0.45 + swing)
      ..lineTo(-srx * 1.1, swing * 0.4)
      ..lineTo(-srx * 1.25, sry * 0.45 + swing)
      ..close();
    canvas.drawPath(tail, Paint()..color = const Color(0x99FDE68A));

    // Classic dark vertical bars
    canvas.save();
    canvas.clipPath(bodyPath);
    final barPaint = Paint()..color = const Color(0xB81E293B);
    canvas.drawRect(Rect.fromLTWH(srx * 0.35, -sry * 1.8, srx * 0.16, sry * 3.6), barPaint);
    canvas.drawRect(Rect.fromLTWH(-srx * 0.06, -sry * 1.8, srx * 0.20, sry * 3.6), barPaint);
    canvas.drawRect(Rect.fromLTWH(-srx * 0.48, -sry * 1.8, srx * 0.16, sry * 3.6), barPaint);
    canvas.restore();

    _drawGlossyEye(canvas, Offset(srx * 0.52, -sry * 0.14), ry * 0.21);
  }

  /// 5. Pterapogon Kauderni — Silver-pearl reef cardinalfish with twin forked tail & dark bands
  void _drawCardinalfishModel(Canvas canvas, double rx, double ry, double swing) {
    // Dramatic twin-forked tail
    final tail = Path()
      ..moveTo(-rx * 0.65, 0)
      ..lineTo(-rx * 1.55, -ry * 1.2 + swing)
      ..lineTo(-rx * 1.05, swing * 0.3)
      ..lineTo(-rx * 1.55, ry * 1.2 + swing)
      ..close();
    canvas.drawPath(tail, Paint()..color = const Color(0xCCCBD5E1));

    // Tall flag dorsal & anal fins
    final d1 = Path()
      ..moveTo(-rx * 0.15, -ry * 0.72)
      ..lineTo(-rx * 0.38, -ry * 1.85)
      ..lineTo(rx * 0.22, -ry * 0.72)
      ..close();
    final a1 = Path()
      ..moveTo(-rx * 0.18, ry * 0.72)
      ..lineTo(-rx * 0.42, ry * 1.75)
      ..lineTo(rx * 0.16, ry * 0.72)
      ..close();
    canvas.drawPath(d1, Paint()..color = const Color(0xD91E293B));
    canvas.drawPath(a1, Paint()..color = const Color(0xD91E293B));

    // Pearl silver body
    final bodyRect = Rect.fromCenter(center: Offset.zero, width: rx * 1.75, height: ry * 1.8);
    final bodyPath = Path()..addOval(bodyRect);
    canvas.drawPath(bodyPath, Paint()..color = const Color(0xFFE2E8F0));

    canvas.save();
    canvas.clipPath(bodyPath);
    final stripe = Paint()..color = const Color(0xFF0F172A);
    canvas.drawRect(Rect.fromLTWH(rx * 0.28, -ry, rx * 0.16, ry * 2), stripe);
    canvas.drawRect(Rect.fromLTWH(-rx * 0.18, -ry, rx * 0.22, ry * 2), stripe);
    // White polka-dot pearls
    final dot = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(-rx * 0.45, -ry * 0.2), 1.4, dot);
    canvas.drawCircle(Offset(-rx * 0.36, ry * 0.25), 1.3, dot);
    canvas.restore();

    _drawGlossyEye(canvas, Offset(rx * 0.48, -ry * 0.16), ry * 0.24);
  }

  /// 6. Kirysek Panda — Cream bottom-dweller with dark eye mask, dorsal patch & barbels
  void _drawCorydorasModel(Canvas canvas, double rx, double ry, double swing) {
    final tail = Path()
      ..moveTo(-rx * 0.78, 0)
      ..lineTo(-rx * 1.35, -ry * 0.85 + swing)
      ..lineTo(-rx * 1.12, swing * 0.4)
      ..lineTo(-rx * 1.35, ry * 0.75 + swing)
      ..close();
    canvas.drawPath(tail, Paint()..color = const Color(0x99E2E8F0));

    // Dark panda dorsal fin
    final dorsal = Path()
      ..moveTo(-rx * 0.15, -ry * 0.75)
      ..lineTo(rx * 0.05, -ry * 1.45)
      ..lineTo(rx * 0.35, -ry * 0.65)
      ..close();
    canvas.drawPath(dorsal, Paint()..color = const Color(0xFF1E293B));

    // Flat-bellied cream body
    final body = Path()
      ..moveTo(rx * 0.85, ry * 0.45)
      ..quadraticBezierTo(rx * 0.72, -ry * 0.92, -rx * 0.1, -ry * 0.78)
      ..quadraticBezierTo(-rx * 0.82, -ry * 0.55, -rx * 0.9, ry * 0.22)
      ..quadraticBezierTo(0, ry * 0.68, rx * 0.85, ry * 0.45)
      ..close();
    canvas.drawPath(body, Paint()..color = const Color(0xFFF1E8D8));

    // Panda mask & tail patch
    canvas.save();
    canvas.clipPath(body);
    canvas.drawRect(Rect.fromLTWH(rx * 0.32, -ry, rx * 0.26, ry * 1.8), Paint()..color = const Color(0xFF1E293B));
    canvas.drawCircle(Offset(-rx * 0.72, 0), ry * 0.42, Paint()..color = const Color(0xFF1E293B));
    canvas.restore();

    // Cute sensory barbels
    final barbelPaint = Paint()
      ..color = const Color(0xFF94A3B8)
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(rx * 0.82, ry * 0.42), Offset(rx * 1.05, ry * 0.62), barbelPaint);
    canvas.drawLine(Offset(rx * 0.76, ry * 0.46), Offset(rx * 0.96, ry * 0.74), barbelPaint);
    _drawGlossyEye(canvas, Offset(rx * 0.46, -ry * 0.14), ry * 0.22);
  }

  /// 7. Razbora Klinowa — Warm copper body with iconic dark triangle wedge
  void _drawRasboraModel(Canvas canvas, double rx, double ry, double swing) {
    final sry = ry * 0.82;
    final tail = Path()
      ..moveTo(-rx * 0.78, 0)
      ..lineTo(-rx * 1.42, -sry * 1.05 + swing)
      ..lineTo(-rx * 1.18, swing * 0.4)
      ..lineTo(-rx * 1.42, sry * 1.05 + swing)
      ..close();
    canvas.drawPath(tail, Paint()..color = const Color(0x99FB923C));

    final bodyRect = Rect.fromCenter(center: Offset.zero, width: rx * 1.9, height: sry * 1.85);
    final bodyPath = Path()..addOval(bodyRect);
    canvas.drawPath(
      bodyPath,
      Paint()
        ..shader = LinearGradient(
          colors: const [Color(0xFFFB923C), Color(0xFFFDBA74), Color(0xFFFED7AA)],
        ).createShader(bodyRect),
    );

    // Classic dark metallic harlequin wedge
    final wedge = Path()
      ..moveTo(rx * 0.05, -sry * 0.35)
      ..lineTo(-rx * 0.85, 0)
      ..lineTo(-rx * 0.08, sry * 0.45)
      ..close();
    canvas.drawPath(wedge, Paint()..color = const Color(0xE01E293B));
    _drawGlossyEye(canvas, Offset(rx * 0.56, -sry * 0.12), sry * 0.24);
  }

  /// 8. Gupik Pawie Oczko — Slender pearl body + broad colorful iridescent fan tail
  void _drawGuppyModel(Canvas canvas, double rx, double ry, double swing) {
    final fanTail = Path()
      ..moveTo(-rx * 0.55, 0)
      ..lineTo(-rx * 1.65, -ry * 1.15 + swing)
      ..quadraticBezierTo(-rx * 1.80, swing, -rx * 1.65, ry * 1.15 + swing)
      ..close();
    canvas.drawPath(
      fanTail,
      Paint()
        ..shader = LinearGradient(
          colors: const [Color(0xFF8B5CF6), Color(0xFF38BDF8), Color(0xFFF472B6)],
        ).createShader(Rect.fromLTWH(-rx * 1.8, -ry * 1.2, rx * 1.3, ry * 2.4)),
    );

    final bodyRect = Rect.fromCenter(center: Offset(rx * 0.1, 0), width: rx * 1.55, height: ry * 1.25);
    canvas.drawOval(bodyRect, Paint()..color = const Color(0xFFD8B4FE));
    _drawGlossyEye(canvas, Offset(rx * 0.58, -ry * 0.12), ry * 0.22);
  }

  /// 9. Krewetka Red Cherry / Czyszcząca — Curved articulated body + long delicate antennae
  void _drawShrimpModel(
    Canvas canvas,
    String speciesId,
    double rx,
    double ry,
    double swing,
  ) {
    final isCleaner = speciesId.contains('czyszcz');
    final bodyColor = isCleaner ? const Color(0xFFF8FAFC) : const Color(0xFFEF4444);

    final body = Path()
      ..moveTo(rx * 0.65, ry * 0.1)
      ..quadraticBezierTo(0, -ry * 0.72, -rx * 0.75, ry * 0.22 + swing * 0.15)
      ..quadraticBezierTo(-rx * 0.1, ry * 0.28, rx * 0.65, ry * 0.1)
      ..close();
    canvas.drawPath(body, Paint()..color = bodyColor);

    if (isCleaner) {
      canvas.drawLine(
        Offset(-rx * 0.45, -ry * 0.12),
        Offset(rx * 0.45, -ry * 0.15),
        Paint()
          ..color = const Color(0xFFDC2626)
          ..strokeWidth = 2.6
          ..strokeCap = StrokeCap.round,
      );
    }

    // Sweeping white antennae
    final antPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;
    final ant1 = Path()
      ..moveTo(rx * 0.62, 0)
      ..quadraticBezierTo(rx * 1.05, -ry * 0.7 + swing * 0.2, rx * 1.45, -ry * 0.35);
    final ant2 = Path()
      ..moveTo(rx * 0.62, ry * 0.08)
      ..quadraticBezierTo(rx * 1.05, -ry * 0.25, rx * 1.40, ry * 0.15);
    canvas.drawPath(ant1, antPaint);
    canvas.drawPath(ant2, antPaint);
    canvas.drawCircle(Offset(rx * 0.56, -ry * 0.08), 1.6, Paint()..color = Colors.black87);
  }

  void _drawGenericTropicalFish(
    Canvas canvas,
    int index,
    double rx,
    double ry,
    double swing,
  ) {
    const palette = [
      Color(0xFF2DD4BF),
      Color(0xFF38BDF8),
      Color(0xFFFBBF24),
      Color(0xFFF472B6),
    ];
    final c = palette[index % palette.length];

    final tail = Path()
      ..moveTo(-rx * 0.78, 0)
      ..lineTo(-rx * 1.42, -ry * 0.95 + swing)
      ..lineTo(-rx * 1.18, swing * 0.3)
      ..lineTo(-rx * 1.42, ry * 0.95 + swing)
      ..close();
    canvas.drawPath(tail, Paint()..color = c.withValues(alpha: 0.85));

    final dorsal = Path()
      ..moveTo(-rx * 0.32, -ry * 0.75)
      ..quadraticBezierTo(0, -ry * 1.45, rx * 0.32, -ry * 0.72)
      ..close();
    canvas.drawPath(dorsal, Paint()..color = c.withValues(alpha: 0.78));

    final bodyRect = Rect.fromCenter(center: Offset.zero, width: rx * 1.9, height: ry * 1.75);
    canvas.drawOval(
      bodyRect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white.withValues(alpha: 0.45), c, c.withValues(alpha: 0.85)],
        ).createShader(bodyRect),
    );
    _drawGlossyEye(canvas, Offset(rx * 0.52, -ry * 0.16), ry * 0.22);
  }

  void _drawGlossyEye(Canvas canvas, Offset center, double radius) {
    final r = radius.clamp(2.2, 4.4);
    canvas.drawCircle(center, r, Paint()..color = Colors.white);
    canvas.drawCircle(
      Offset(center.dx + r * 0.14, center.dy),
      r * 0.62,
      Paint()..color = const Color(0xFF0F172A),
    );
    canvas.drawCircle(
      Offset(center.dx - r * 0.2, center.dy - r * 0.22),
      r * 0.24,
      Paint()..color = Colors.white,
    );
  }

  void _drawCameraViewfinderGuides(Canvas canvas, Size size) {
    final guidePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.24)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    const pad = 12.0;
    const len = 14.0;
    // Subtle corner frame ticks
    canvas.drawLine(const Offset(pad, pad), const Offset(pad + len, pad), guidePaint);
    canvas.drawLine(const Offset(pad, pad), const Offset(pad, pad + len), guidePaint);
    canvas.drawLine(Offset(size.width - pad, pad), Offset(size.width - pad - len, pad), guidePaint);
    canvas.drawLine(Offset(size.width - pad, pad), Offset(size.width - pad, pad + len), guidePaint);
    canvas.drawLine(Offset(pad, size.height - pad), Offset(pad + len, size.height - pad), guidePaint);
    canvas.drawLine(Offset(pad, size.height - pad), Offset(pad, size.height - pad - len), guidePaint);
    canvas.drawLine(
      Offset(size.width - pad, size.height - pad),
      Offset(size.width - pad - len, size.height - pad),
      guidePaint,
    );
    canvas.drawLine(
      Offset(size.width - pad, size.height - pad),
      Offset(size.width - pad, size.height - pad - len),
      guidePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _AquariumScenePainter oldDelegate) => true;
}

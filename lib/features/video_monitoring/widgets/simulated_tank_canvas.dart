import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/domain/models.dart';

/// Interactive underwater aquarium visualization rendered when running in Simulated AI mode
/// or as a graceful fallback when no hardware camera / permission is available.
class SimulatedTankCanvas extends StatefulWidget {
  const SimulatedTankCanvas({
    super.key,
    required this.tankType,
    required this.detections,
    this.animate = true,
  });

  final TankType tankType;
  final List<VideoFrameDetection> detections;
  final bool animate;

  @override
  State<SimulatedTankCanvas> createState() => _SimulatedTankCanvasState();
}

class _SimulatedTankCanvasState extends State<SimulatedTankCanvas>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );
    if (widget.animate) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: _AquariumScenePainter(
            phase: _controller.value * math.pi * 2,
            tankType: widget.tankType,
            detections: widget.detections,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class _AquariumScenePainter extends CustomPainter {
  const _AquariumScenePainter({
    required this.phase,
    required this.tankType,
    required this.detections,
  });

  final double phase;
  final TankType tankType;
  final List<VideoFrameDetection> detections;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    // Water gradient tailored to tank biotope
    final colors = switch (tankType) {
      TankType.marine => const [
          Color(0xFF0A3D62),
          Color(0xFF082745),
          Color(0xFF041629),
        ],
      TankType.biotope => const [
          Color(0xFF1F362C),
          Color(0xFF142724),
          Color(0xFF091518),
        ],
      TankType.quarantine => const [
          Color(0xFF0E3548),
          Color(0xFF0A2434),
          Color(0xFF071926),
        ],
      _ => const [
          Color(0xFF0D4457),
          Color(0xFF0A2E3F),
          Color(0xFF061B26),
        ],
    };

    final bgPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: colors,
      ).createShader(rect);
    canvas.drawRect(rect, bgPaint);

    // Subtle light shafts from top surface
    final rayPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.045)
      ..style = PaintingStyle.fill;
    for (int i = 0; i < 4; i++) {
      final baseX = size.width * (0.15 + i * 0.24) + math.sin(phase + i) * 10;
      final path = Path()
        ..moveTo(baseX, 0)
        ..lineTo(baseX + 36, 0)
        ..lineTo(baseX - 18, size.height * 0.85)
        ..lineTo(baseX - 48, size.height * 0.85)
        ..close();
      canvas.drawPath(path, rayPaint);
    }

    // Substrate floor
    final floorHeight = size.height * 0.14;
    final floorPaint = Paint()
      ..color = tankType == TankType.quarantine
          ? const Color(0xFF0B2231)
          : const Color(0xFF1B2B2E);
    canvas.drawRect(
      Rect.fromLTWH(0, size.height - floorHeight, size.width, floorHeight),
      floorPaint,
    );

    // Gentle swaying plants (unless quarantine bare-bottom)
    if (tankType != TankType.quarantine) {
      final plantColor = tankType == TankType.marine
          ? const Color(0xFF7C3AED).withValues(alpha: 0.45)
          : const Color(0xFF15803D).withValues(alpha: 0.55);
      final plantPaint = Paint()
        ..color = plantColor
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

      for (int i = 0; i < 7; i++) {
        final x = size.width * (0.08 + i * 0.14);
        final sway = math.sin(phase + i * 0.9) * 8;
        final h = size.height * (0.28 + (i % 3) * 0.1);
        final path = Path()
          ..moveTo(x, size.height - floorHeight + 4)
          ..quadraticBezierTo(
            x + sway,
            size.height - floorHeight - h * 0.55,
            x + sway * 1.4,
            size.height - floorHeight - h,
          );
        canvas.drawPath(path, plantPaint);
      }
    }

    // Rising aeration bubbles
    final bubblePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    for (int i = 0; i < 8; i++) {
      final progress = ((phase / (math.pi * 2)) + i * 0.17) % 1.0;
      final bx = size.width * 0.88 + math.sin(phase * 2 + i) * 6;
      final by = size.height * (1.0 - progress);
      canvas.drawCircle(Offset(bx, by), 2.2 + (i % 3), bubblePaint);
    }

    // Render stylized fish silhouettes inside each detected bounding box!
    for (int i = 0; i < detections.length; i++) {
      final d = detections[i];
      final cx = (d.normalizedRect.left + d.normalizedRect.width / 2) * size.width;
      final cy = (d.normalizedRect.top + d.normalizedRect.height / 2) * size.height;
      final rx = (d.normalizedRect.width * size.width) * 0.34;
      final ry = (d.normalizedRect.height * size.height) * 0.28;

      final fishColor = _fishColorFor(d.speciesId, i);
      final bodyPaint = Paint()..color = fishColor;

      // Oval body
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cx, cy), width: rx * 2, height: ry * 2),
        bodyPaint,
      );

      // Tail fin
      final tailPath = Path()
        ..moveTo(cx - rx * 0.85, cy)
        ..lineTo(cx - rx * 1.45, cy - ry * 0.9)
        ..lineTo(cx - rx * 1.45, cy + ry * 0.9)
        ..close();
      canvas.drawPath(tailPath, bodyPaint);

      // Eye
      canvas.drawCircle(
        Offset(cx + rx * 0.48, cy - ry * 0.18),
        2.2,
        Paint()..color = Colors.black87,
      );

      // If Ich disease detected, render visible white-spot dots on fish silhouette
      if (d.diseaseFlag == DiseaseFlag.ich) {
        final dotPaint = Paint()..color = Colors.white;
        canvas.drawCircle(Offset(cx - 4, cy - 2), 1.6, dotPaint);
        canvas.drawCircle(Offset(cx + 3, cy + 3), 1.6, dotPaint);
        canvas.drawCircle(Offset(cx - 10, cy + 1), 1.4, dotPaint);
      }
    }
  }

  Color _fishColorFor(String speciesId, int index) {
    if (speciesId.contains('neon')) return const Color(0xFF38BDF8);
    if (speciesId.contains('bojownik')) return const Color(0xFFEC4899);
    if (speciesId.contains('skalar')) return const Color(0xFFFDE68A);
    if (speciesId.contains('razbora')) return const Color(0xFFFB923C);
    if (speciesId.contains('gupik')) return const Color(0xFFA78BFA);
    if (speciesId.contains('kirysek')) return const Color(0xFFCBD5E1);
    const palette = [
      Color(0xFF2DD4BF),
      Color(0xFF38BDF8),
      Color(0xFFFBBF24),
      Color(0xFFF472B6),
    ];
    return palette[index % palette.length];
  }

  @override
  bool shouldRepaint(covariant _AquariumScenePainter oldDelegate) => true;
}

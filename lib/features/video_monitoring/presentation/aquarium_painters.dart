import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/adapters/prototype/simulated_scene.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/glossary_pl.dart';

/// Display colors for species in the simulated canvas.
Color speciesColor(String speciesId) => switch (speciesId) {
      'sp_neon' || 'sp_cardinal' => const Color(0xFF38BDF8),
      'sp_glowlight' => const Color(0xFFFB923C),
      'sp_harlequin' => const Color(0xFFF97316),
      'sp_zebra' => const Color(0xFFCBD5E1),
      'sp_tiger_barb' => const Color(0xFFFBBF24),
      'sp_white_cloud' => const Color(0xFFF472B6),
      'sp_guppy' => const Color(0xFFA78BFA),
      'sp_molly' => const Color(0xFF334155),
      'sp_swordtail' => const Color(0xFFEF4444),
      'sp_betta' => const Color(0xFFDC2626),
      'sp_honey_gourami' => const Color(0xFFF59E0B),
      'sp_pearl_gourami' => const Color(0xFFE2E8F0),
      'sp_angelfish' => const Color(0xFFE5E7EB),
      'sp_ram' => const Color(0xFFFACC15),
      'sp_yellow_lab' => const Color(0xFFFDE047),
      'sp_panda_cory' => const Color(0xFFF1F5F9),
      'sp_bronze_cory' => const Color(0xFFB45309),
      'sp_bristlenose' => const Color(0xFF64748B),
      'sp_otocinclus' => const Color(0xFFA8A29E),
      'sp_clown_loach' => const Color(0xFFF97316),
      'sp_red_cherry' => const Color(0xFFEF4444),
      'sp_amano' => const Color(0xFFD6D3D1),
      'sp_helmet_snail' => const Color(0xFFD97706),
      'sp_nerite' => const Color(0xFF65A30D),
      'sp_clownfish' => const Color(0xFFF97316),
      'sp_blue_tang' => const Color(0xFF2563EB),
      'sp_royal_gramma' => const Color(0xFF9333EA),
      'sp_cleaner_shrimp' => const Color(0xFFFCA5A5),
      'sp_leather_coral' => const Color(0xFFFDE68A),
      _ => const Color(0xFF5EEAD4),
    };

/// Animated simulated aquarium: water, light, plants, substrate, bubbles, fish.
class SimulatedAquariumPainter extends CustomPainter {
  SimulatedAquariumPainter({required this.poses, required this.time, required this.marine, required this.plantDensity});

  final List<SceneFishPose> poses;
  final double time;
  final bool marine;
  final PlantDensity plantDensity;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    // Water gradient.
    final water = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: marine
            ? const [Color(0xFF0B4F7A), Color(0xFF06304F), Color(0xFF041C2E)]
            : const [Color(0xFF0E5A5C), Color(0xFF0A3B47), Color(0xFF062330)],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, water);

    // Light rays.
    final ray = Paint()..color = Colors.white.withValues(alpha: 0.035);
    for (var i = 0; i < 5; i++) {
      final x = w * (0.1 + i * 0.22) + math.sin(time * 0.3 + i) * w * 0.03;
      final path = Path()
        ..moveTo(x, 0)
        ..lineTo(x + w * 0.08, 0)
        ..lineTo(x + w * 0.2, h)
        ..lineTo(x + w * 0.05, h)
        ..close();
      canvas.drawPath(path, ray);
    }

    // Surface line.
    final surface = Paint()
      ..color = Colors.white.withValues(alpha: 0.18)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    final sp = Path()..moveTo(0, h * 0.03);
    for (var x = 0.0; x <= w; x += 8) {
      sp.lineTo(x, h * 0.03 + math.sin(x / 22 + time * 1.5) * 1.5);
    }
    canvas.drawPath(sp, surface);

    // Substrate.
    final sand = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: marine ? const [Color(0xFFE7DCC2), Color(0xFFBCAE8E)] : const [Color(0xFF8B7355), Color(0xFF5C4A36)],
      ).createShader(Rect.fromLTWH(0, h * 0.9, w, h * 0.1));
    final sandPath = Path()..moveTo(0, h * 0.92);
    for (var x = 0.0; x <= w; x += 10) {
      sandPath.lineTo(x, h * 0.91 + math.sin(x / 40) * h * 0.012);
    }
    sandPath
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(sandPath, sand);

    // Plants / corals.
    final plantCount = switch (plantDensity) {
      PlantDensity.none => marine ? 3 : 0,
      PlantDensity.low => 4,
      PlantDensity.medium => 7,
      PlantDensity.heavy => 11,
    };
    final rnd = math.Random(3);
    for (var i = 0; i < plantCount; i++) {
      final baseX = w * (0.04 + rnd.nextDouble() * 0.92);
      final height = h * (0.25 + rnd.nextDouble() * 0.45);
      final color = marine
          ? [const Color(0xFFF472B6), const Color(0xFFFDE68A), const Color(0xFFA78BFA)][i % 3]
          : [const Color(0xFF22C55E), const Color(0xFF15803D), const Color(0xFF4ADE80)][i % 3];
      final p = Paint()
        ..color = color.withValues(alpha: 0.75)
        ..strokeWidth = marine ? 5 : 3.2
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      for (var s = 0; s < (marine ? 3 : 4); s++) {
        final sway = math.sin(time * 0.8 + i + s) * w * 0.012;
        final path = Path()..moveTo(baseX + s * 4, h * 0.92);
        path.quadraticBezierTo(baseX + s * 6 + sway * 2, h * 0.92 - height * 0.5, baseX + s * 5 + sway * 4, h * 0.92 - height * (0.75 + s * 0.06));
        canvas.drawPath(path, p);
      }
    }

    // Bubbles.
    final bubble = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (var i = 0; i < 14; i++) {
      final speed = 0.06 + (i % 5) * 0.015;
      final y = h * (1 - ((time * speed + i * 0.137) % 1.0));
      final x = w * (0.88 + 0.03 * math.sin(time * 2 + i)) - (i % 3) * 6;
      canvas.drawCircle(Offset(x, y), 1.5 + (i % 3), bubble);
    }

    // Fish (draw bottom dwellers first).
    final sorted = [...poses]..sort((a, b) => a.cy.compareTo(b.cy));
    for (final pose in sorted) {
      _drawCreature(canvas, size, pose);
    }
  }

  void _drawCreature(Canvas canvas, Size size, SceneFishPose pose) {
    final f = pose.fish;
    final cx = pose.cx * size.width;
    final cy = pose.cy * size.height;
    final bw = f.width * size.width;
    final bh = f.height * size.height;
    final color = speciesColor(f.species.id);
    canvas.save();
    canvas.translate(cx, cy);
    if (!pose.facingRight) canvas.scale(-1, 1);
    final body = Paint()..color = color;

    switch (f.species.category) {
      case SpeciesCategory.snail:
      case SpeciesCategory.coral:
        canvas.drawOval(Rect.fromCenter(center: Offset(0, bh * 0.2), width: bw * 1.1, height: bh * 0.5), Paint()..color = const Color(0xFFD6C6A8));
        canvas.drawCircle(Offset.zero, bh * 0.45, body);
        canvas.drawCircle(Offset.zero, bh * 0.25, Paint()..color = Colors.black.withValues(alpha: 0.25)..style = PaintingStyle.stroke..strokeWidth = 1.5);
      case SpeciesCategory.shrimp:
        final p = Path()
          ..moveTo(-bw / 2, 0)
          ..quadraticBezierTo(0, -bh, bw / 2, -bh * 0.1)
          ..quadraticBezierTo(0, bh * 0.4, -bw / 2, 0);
        canvas.drawPath(p, body);
        final leg = Paint()
          ..color = color.withValues(alpha: 0.8)
          ..strokeWidth = 0.8;
        for (var i = 0; i < 3; i++) {
          canvas.drawLine(Offset(-bw * 0.1 + i * bw * 0.12, 0), Offset(-bw * 0.1 + i * bw * 0.12, bh * 0.5), leg);
        }
        canvas.drawLine(Offset(bw / 2, -bh * 0.1), Offset(bw * 0.9, -bh * 0.6), leg);
      case SpeciesCategory.fish:
        final wag = math.sin(time * 8 + f.trackId) * bh * 0.18;
        final tail = Path()
          ..moveTo(-bw * 0.38, 0)
          ..lineTo(-bw * 0.62, -bh * 0.48 + wag)
          ..lineTo(-bw * 0.62, bh * 0.48 + wag)
          ..close();
        canvas.drawPath(tail, Paint()..color = color.withValues(alpha: 0.85));
        if (f.species.longFinned) {
          final fin = Path()
            ..moveTo(-bw * 0.1, -bh * 0.3)
            ..quadraticBezierTo(-bw * 0.2, -bh * 1.1, -bw * 0.45, -bh * 0.4);
          canvas.drawPath(fin, Paint()..color = color.withValues(alpha: 0.6)..style = PaintingStyle.stroke..strokeWidth = 2.5);
        }
        canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: bw * 0.85, height: bh), body);
        // Neon / glow stripe.
        if (f.species.id == 'sp_neon' || f.species.id == 'sp_cardinal' || f.species.id == 'sp_glowlight') {
          canvas.drawLine(
            Offset(-bw * 0.3, -bh * 0.05),
            Offset(bw * 0.3, -bh * 0.05),
            Paint()
              ..color = f.species.id == 'sp_glowlight' ? const Color(0xFFFF6B35) : const Color(0xFF22D3EE)
              ..strokeWidth = math.max(1.2, bh * 0.16),
          );
          canvas.drawLine(Offset(-bw * 0.3, bh * 0.2), Offset(bw * 0.05, bh * 0.2),
              Paint()..color = const Color(0xFFEF4444)..strokeWidth = math.max(1, bh * 0.14));
        }
        if (f.species.id == 'sp_panda_cory') {
          canvas.drawCircle(Offset(bw * 0.25, -bh * 0.05), bh * 0.22, Paint()..color = Colors.black87);
          canvas.drawCircle(Offset(-bw * 0.1, -bh * 0.25), bh * 0.18, Paint()..color = Colors.black87);
        }
        if (f.species.id == 'sp_angelfish') {
          final stripe = Paint()
            ..color = Colors.black.withValues(alpha: 0.6)
            ..strokeWidth = 2;
          for (final x in [-0.15, 0.05, 0.22]) {
            canvas.drawLine(Offset(bw * x, -bh * 0.45), Offset(bw * x, bh * 0.45), stripe);
          }
        }
        // Eye.
        canvas.drawCircle(Offset(bw * 0.27, -bh * 0.1), math.max(1.2, bh * 0.12), Paint()..color = Colors.black);
        // Ich white spots.
        if (f.disease == DiseaseFlag.ich) {
          final dot = Paint()..color = Colors.white;
          final r = math.Random(f.trackId);
          for (var i = 0; i < 9; i++) {
            canvas.drawCircle(
              Offset((r.nextDouble() - 0.5) * bw * 0.75, (r.nextDouble() - 0.5) * bh * 0.8),
              math.max(0.9, bh * 0.07),
              dot,
            );
          }
        } else if (f.disease == DiseaseFlag.finRot) {
          canvas.drawLine(Offset(-bw * 0.62, -bh * 0.3), Offset(-bw * 0.5, bh * 0.3), Paint()..color = Colors.white70..strokeWidth = 2);
        }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant SimulatedAquariumPainter old) => true;
}

class HudLayers {
  const HudLayers({this.species = true, this.diseases = true, this.behavior = true});
  final bool species;
  final bool diseases;
  final bool behavior;

  HudLayers copyWith({bool? species, bool? diseases, bool? behavior}) => HudLayers(
        species: species ?? this.species,
        diseases: diseases ?? this.diseases,
        behavior: behavior ?? this.behavior,
      );
}

/// AI HUD: bounding boxes with species, disease and behavior labels.
class DetectionOverlayPainter extends CustomPainter {
  DetectionOverlayPainter({required this.detections, required this.layers, this.compact = false, this.highlightTrackId});

  final List<VideoFrameDetection> detections;
  final HudLayers layers;
  final bool compact;
  final int? highlightTrackId;

  static const teal = Color(0xFF14B8A6);
  static const amber = Color(0xFFF59E0B);
  static const red = Color(0xFFEF4444);

  @override
  void paint(Canvas canvas, Size size) {
    for (final d in detections) {
      final showDisease = layers.diseases && d.hasDisease;
      final showBehavior = layers.behavior && d.behaviorTag.isAnomaly;
      if (!layers.species && !showDisease && !showBehavior) continue;
      final color = showDisease ? red : (showBehavior ? amber : teal);
      final r = d.normalizedRect;
      final rect = Rect.fromLTWH(r.left * size.width, r.top * size.height, r.width * size.width, r.height * size.height).inflate(3);
      final highlighted = d.trackId == highlightTrackId;
      _corners(canvas, rect, color, highlighted ? 3 : (compact ? 1.2 : 1.8));
      if (compact) continue;

      final lines = <String>[
        if (layers.species) '${d.speciesNamePl} • ${(d.speciesConfidence * 100).round()}%',
        if (showDisease) '${d.diseaseFlag.pl} • ${(d.diseaseConfidence * 100).round()}%',
        if (showBehavior) '⚠ ${d.behaviorTag.short}',
      ];
      if (lines.isEmpty) continue;
      _label(canvas, size, rect, '#${d.trackId} ${lines.first}', color, lines.skip(1).toList());
    }
  }

  void _corners(Canvas canvas, Rect r, Color color, double stroke) {
    final p = Paint()
      ..color = color
      ..strokeWidth = stroke
      ..style = PaintingStyle.stroke;
    final l = math.min(r.width, r.height) * 0.35;
    canvas.drawPath(
      Path()
        ..moveTo(r.left, r.top + l)
        ..lineTo(r.left, r.top)
        ..lineTo(r.left + l, r.top)
        ..moveTo(r.right - l, r.top)
        ..lineTo(r.right, r.top)
        ..lineTo(r.right, r.top + l)
        ..moveTo(r.right, r.bottom - l)
        ..lineTo(r.right, r.bottom)
        ..lineTo(r.right - l, r.bottom)
        ..moveTo(r.left + l, r.bottom)
        ..lineTo(r.left, r.bottom)
        ..lineTo(r.left, r.bottom - l),
      p,
    );
    canvas.drawRect(r, Paint()..color = color.withValues(alpha: 0.07));
  }

  void _label(Canvas canvas, Size size, Rect rect, String first, Color color, List<String> extra) {
    final text = [first, ...extra].join('\n');
    final tp = TextPainter(
      text: TextSpan(text: text, style: const TextStyle(color: Colors.white, fontSize: 9.5, fontWeight: FontWeight.w600, height: 1.25)),
      textDirection: TextDirection.ltr,
      maxLines: 3,
    )..layout(maxWidth: 180);
    var x = rect.left;
    var y = rect.top - tp.height - 4;
    if (y < 0) y = rect.bottom + 2;
    if (x + tp.width + 6 > size.width) x = size.width - tp.width - 6;
    final bg = RRect.fromRectAndRadius(Rect.fromLTWH(x, y, tp.width + 6, tp.height + 2), const Radius.circular(4));
    canvas.drawRRect(bg, Paint()..color = color.withValues(alpha: 0.82));
    tp.paint(canvas, Offset(x + 3, y + 1));
  }

  @override
  bool shouldRepaint(covariant DetectionOverlayPainter old) => true;
}

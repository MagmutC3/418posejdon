import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'smooth_detections.dart';

/// Draws one animal in side view at [center]. [rx]/[ry] are the half length
/// and half height of the body. Local space: nose points to +x.
void paintSwimmer(
  Canvas canvas, {
  required Offset center,
  required double rx,
  required double ry,
  required Color color,
  required FishPose pose,
  bool ichSpots = false,
}) {
  canvas.save();
  canvas.translate(center.dx, center.dy);
  // Tilt first, then mirror: keeps the nose pointing where the fish swims.
  // Level out while turning (|facing| < 1), like a real fish rolling round.
  canvas.rotate(pose.pitch * pose.facing.sign * pose.facing.abs());
  // While turning, |facing| < 1 squeezes the body like a fish seen head-on.
  final squeeze = pose.facing.abs() < 0.12 ? 0.12 * (pose.facing.sign == 0 ? 1 : pose.facing.sign) : pose.facing;
  canvas.scale(squeeze, 1);

  switch (pose.kind) {
    case SwimmerKind.snail:
      _snail(canvas, rx, ry, color, pose);
    case SwimmerKind.shrimp:
      _shrimp(canvas, rx, ry, color, pose);
    default:
      _fish(canvas, rx, ry, color, pose, ichSpots);
  }
  canvas.restore();
}

Color _shade(Color c, double amount) {
  final hsl = HSLColor.fromColor(c);
  return hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0)).toColor();
}

/// Smooth closed path through [pts] using midpoint quadratic curves.
Path _smoothClosed(List<Offset> pts) {
  final path = Path();
  final n = pts.length;
  Offset mid(int i) => Offset.lerp(pts[i % n], pts[(i + 1) % n], 0.5)!;
  path.moveTo(mid(0).dx, mid(0).dy);
  for (var i = 1; i <= n; i++) {
    final p = pts[i % n];
    final m = mid(i);
    path.quadraticBezierTo(p.dx, p.dy, m.dx, m.dy);
  }
  return path..close();
}

void _fish(Canvas canvas, double rx, double ry, Color color, FishPose pose, bool ich) {
  final betta = pose.kind == SwimmerKind.betta;
  final bottom = pose.kind == SwimmerKind.bottomFish;

  // Spine undulation: grows towards the tail, stronger when swimming hard.
  final amp = ry * (0.02 + 0.05 * pose.speed01);
  double spine(double u) => amp * u * u * math.sin(pose.tailPhase - u * 3.2);
  double bodyX(double u) => rx - u * rx * 1.8;
  double thick(double u) {
    final base = math.pow(math.sin(math.pi * (0.06 + 0.94 * u)), 0.75).toDouble() * (1 - 0.45 * u);
    final peduncle = 0.2 * u;
    final belly = bottom ? 1.05 : 1.0;
    return ry * math.max(base * belly, peduncle);
  }

  const steps = 12;
  final top = <Offset>[];
  final bot = <Offset>[];
  for (var i = 0; i <= steps; i++) {
    final u = i / steps;
    final x = bodyX(u);
    final s = spine(u);
    final t = thick(u);
    top.add(Offset(x, s - t * (bottom ? 0.8 : 1.0)));
    bot.add(Offset(x, s + t * (bottom ? 1.1 : 1.0)));
  }
  final outline = [Offset(rx * 1.04, spine(0)), ...top, ...bot.reversed];

  final finPaint = Paint()..color = (betta ? color : _shade(color, -0.08)).withValues(alpha: betta ? 0.85 : 0.75);

  // Tail fin: flaps with the tail beat and foreshortens as it rotates.
  // Start the tail slightly inside the body so the joint never shows a gap.
  const baseU = 0.9;
  final base = Offset(bodyX(baseU), spine(baseU));
  final flap = math.sin(pose.tailPhase - 3.6) * (0.05 + 0.05 * pose.speed01);
  final tailLen = rx * (betta ? 1.25 : 0.62) * (0.96 + 0.04 * math.cos(pose.tailPhase - 3.6));
  final tailH = ry * (betta ? 1.8 : 0.95);
  canvas.save();
  canvas.translate(base.dx, base.dy);
  canvas.rotate(flap);
  final tail = Path()
    ..moveTo(rx * 0.12, 0)
    ..quadraticBezierTo(-tailLen * 0.5, -tailH * 0.35, -tailLen, -tailH)
    ..quadraticBezierTo(-tailLen * 0.7, 0, -tailLen, tailH)
    ..quadraticBezierTo(-tailLen * 0.5, tailH * 0.35, rx * 0.12, 0)
    ..close();
  canvas.drawPath(tail, finPaint);
  canvas.restore();

  // Dorsal fin (and long flowing fins for betta).
  final dU0 = betta ? 0.3 : 0.35, dU1 = betta ? 0.85 : 0.62;
  final d0 = top[(dU0 * steps).round()];
  final d1 = top[(dU1 * steps).round()];
  final dorsalH = ry * (betta ? 1.1 : 0.55);
  final dorsalSway = math.sin(pose.tailPhase - 2.0) * rx * 0.015;
  canvas.drawPath(
    Path()
      ..moveTo(d0.dx, d0.dy + 1)
      ..quadraticBezierTo(d0.dx - rx * 0.1, d0.dy - dorsalH, d1.dx + dorsalSway - rx * 0.12, d1.dy - dorsalH * 0.8)
      ..lineTo(d1.dx, d1.dy + 1)
      ..close(),
    finPaint,
  );
  if (betta) {
    final a0 = bot[(0.45 * steps).round()];
    final a1 = bot[(0.95 * steps).round()];
    canvas.drawPath(
      Path()
        ..moveTo(a0.dx, a0.dy - 1)
        ..quadraticBezierTo(a0.dx - rx * 0.2, a0.dy + ry * 1.3, a1.dx + dorsalSway - rx * 0.2, a1.dy + ry * 1.1)
        ..lineTo(a1.dx, a1.dy - 1)
        ..close(),
      finPaint,
    );
  }

  // Body with a darker back and lighter belly.
  final bodyRect = Rect.fromLTRB(-rx * 0.9, -ry, rx * 1.05, ry);
  final body = _smoothClosed(outline);
  canvas.drawPath(
    body,
    Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [_shade(color, -0.12), color, _shade(color, 0.18)],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(bodyRect),
  );

  // Neon-style lateral stripe for darters.
  if (pose.kind == SwimmerKind.darter) {
    final stripe = Path()..moveTo(bodyX(0.12), spine(0.12) - ry * 0.12);
    for (var i = 2; i <= 9; i++) {
      final u = i / 10;
      stripe.lineTo(bodyX(u), spine(u) - ry * 0.12);
    }
    canvas.drawPath(
      stripe,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.0, ry * 0.22)
        ..strokeCap = StrokeCap.round,
    );
  }

  // Pectoral fin: flutters, most visible when hovering.
  final pAngle = 0.5 + math.sin(pose.finPhase) * (0.5 - 0.3 * pose.speed01);
  canvas.save();
  canvas.translate(rx * 0.35, spine(0.35) + ry * 0.25);
  canvas.rotate(pAngle);
  canvas.drawOval(Rect.fromLTWH(-rx * 0.32, -ry * 0.12, rx * 0.32, ry * 0.3), Paint()..color = _shade(color, 0.12).withValues(alpha: 0.7));
  canvas.restore();

  // Eye.
  final eye = Offset(rx * 0.68, spine(0.1) - ry * 0.18);
  final eyeR = math.max(1.6, ry * 0.2);
  canvas.drawCircle(eye, eyeR, Paint()..color = Colors.white.withValues(alpha: 0.9));
  canvas.drawCircle(eye + Offset(eyeR * 0.2, 0), eyeR * 0.6, Paint()..color = Colors.black87);

  if (ich) {
    final dot = Paint()..color = Colors.white;
    for (final p in const [Offset(-0.1, -0.2), Offset(0.15, 0.25), Offset(-0.45, 0.05), Offset(0.35, -0.1)]) {
      canvas.drawCircle(Offset(p.dx * rx, spine(0.5) + p.dy * ry), math.max(1.2, ry * 0.12), dot);
    }
  }
}

void _snail(Canvas canvas, double rx, double ry, Color color, FishPose pose) {
  // Foot gliding along, with a slow ripple.
  final ripple = math.sin(pose.tailPhase * 0.5) * rx * 0.04;
  final foot = Path()
    ..moveTo(rx * 0.95, ry * 0.55)
    ..quadraticBezierTo(rx * 0.9, ry * 0.05, rx * 0.4, ry * 0.15)
    ..lineTo(-rx * 0.9 + ripple, ry * 0.45)
    ..quadraticBezierTo(-rx, ry * 0.75, -rx * 0.7, ry * 0.75)
    ..lineTo(rx * 0.8, ry * 0.75)
    ..close();
  canvas.drawPath(foot, Paint()..color = const Color(0xFFD6C7A1));
  // Tentacles.
  final tent = Paint()
    ..color = const Color(0xFFD6C7A1)
    ..strokeWidth = math.max(1.0, ry * 0.1)
    ..strokeCap = StrokeCap.round;
  final wave = math.sin(pose.finPhase * 0.3) * ry * 0.1;
  canvas.drawLine(Offset(rx * 0.8, ry * 0.2), Offset(rx * 1.15, -ry * 0.25 + wave), tent);
  canvas.drawLine(Offset(rx * 0.7, ry * 0.2), Offset(rx * 1.0, -ry * 0.35 - wave), tent);
  // Conical striped shell (helmet snail).
  final shellRect = Rect.fromCenter(center: Offset(-rx * 0.1, -ry * 0.05), width: rx * 1.4, height: ry * 1.5);
  canvas.drawOval(
    shellRect,
    Paint()
      ..shader = LinearGradient(colors: [_shade(color, 0.1), _shade(color, -0.25)]).createShader(shellRect),
  );
  final stripe = Paint()
    ..color = Colors.black.withValues(alpha: 0.35)
    ..style = PaintingStyle.stroke
    ..strokeWidth = math.max(1.0, ry * 0.12);
  for (var i = 1; i <= 3; i++) {
    canvas.drawArc(shellRect.deflate(i * ry * 0.18), -0.4, math.pi * 1.2, false, stripe);
  }
}

void _shrimp(Canvas canvas, double rx, double ry, Color color, FishPose pose) {
  final paint = Paint()..color = color.withValues(alpha: 0.9);
  // Curved segmented body.
  for (var i = 0; i < 5; i++) {
    final u = i / 4;
    final x = rx * 0.6 - u * rx * 1.4;
    final y = -ry * 0.2 + math.sin(u * math.pi * 0.8) * ry * 0.35;
    canvas.drawCircle(Offset(x, y), ry * (0.5 - u * 0.25), paint);
  }
  // Swimmerets paddling.
  final leg = Paint()
    ..color = color
    ..strokeWidth = math.max(1.0, ry * 0.08);
  for (var i = 0; i < 4; i++) {
    final x = rx * 0.3 - i * rx * 0.3;
    final k = math.sin(pose.finPhase + i * 0.9) * ry * 0.15;
    canvas.drawLine(Offset(x, ry * 0.2), Offset(x - rx * 0.05 + k, ry * 0.6), leg);
  }
  // Antennae.
  final ant = Paint()
    ..color = color.withValues(alpha: 0.7)
    ..strokeWidth = 1
    ..style = PaintingStyle.stroke;
  final w = math.sin(pose.finPhase * 0.4) * ry * 0.2;
  canvas.drawPath(Path()..moveTo(rx * 0.8, -ry * 0.3)..quadraticBezierTo(rx * 1.3, -ry * 0.9 + w, rx * 1.7, -ry * 0.2), ant);
  canvas.drawCircle(Offset(rx * 0.75, -ry * 0.35), math.max(1.2, ry * 0.1), Paint()..color = Colors.black87);
}

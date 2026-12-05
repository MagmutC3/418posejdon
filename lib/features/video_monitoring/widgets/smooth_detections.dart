import 'dart:math' as math;

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/models.dart';

/// How a tracked animal moves and looks, derived from its species.
enum SwimmerKind { fish, darter, betta, bottomFish, snail, shrimp }

SwimmerKind swimmerKindFor(String speciesId) {
  final id = speciesId.toLowerCase();
  if (id.contains('slimak') || id.contains('snail')) return SwimmerKind.snail;
  if (id.contains('krewetk') || id.contains('shrimp')) return SwimmerKind.shrimp;
  if (id.contains('bojownik') || id.contains('betta')) return SwimmerKind.betta;
  if (id.contains('kirysek') || id.contains('zbrojnik') || id.contains('cory')) return SwimmerKind.bottomFish;
  if (id.contains('neon') || id.contains('razbora') || id.contains('zwinnik') || id.contains('gupik')) {
    return SwimmerKind.darter;
  }
  return SwimmerKind.fish;
}

/// Pose of one animal on this display frame.
class FishPose {
  const FishPose({
    required this.kind,
    required this.facing,
    required this.pitch,
    required this.speed01,
    required this.tailPhase,
    required this.finPhase,
  });

  final SwimmerKind kind;

  /// -1 (facing left) … 1 (facing right). Passes through 0 while turning,
  /// which draws the body foreshortened, as if seen head-on mid-turn.
  final double facing;

  /// Nose-up/down tilt in radians for a right-facing fish.
  final double pitch;

  /// 0 (hovering) … 1 (top speed).
  final double speed01;

  /// Accumulated tail-beat phase (faster when swimming faster).
  final double tailPhase;

  /// Pectoral fin flutter phase.
  final double finPhase;
}

/// Detections as they should be drawn on this display frame.
class SmoothFrame {
  const SmoothFrame({required this.detections, required this.poses, required this.timeSec});

  /// Detections whose boxes follow the animated animals (same order as the
  /// latest AI frame).
  final List<VideoFrameDetection> detections;
  final Map<String, FishPose> poses;
  final double timeSec;
}

/// AI frames arrive every few seconds. Drawing them directly makes animals
/// teleport. Instead each tracked animal (by `trackId`) swims towards its
/// newest detected position with simple fish-like behaviour: it turns round
/// before swimming off, accelerates and glides, tilts towards where it is
/// heading and idles around its spot between frames.
class SmoothDetectionsBuilder extends StatefulWidget {
  const SmoothDetectionsBuilder({super.key, required this.detections, required this.builder});

  final List<VideoFrameDetection> detections;
  final Widget Function(BuildContext context, SmoothFrame frame) builder;

  @override
  State<SmoothDetectionsBuilder> createState() => _SmoothDetectionsBuilderState();
}

class _Swimmer {
  _Swimmer({required this.kind, required this.x, required this.y, required this.seed})
      : facing = seed % 2 < 1 ? 1 : -1,
        targetFacing = seed % 2 < 1 ? 1 : -1;

  final SwimmerKind kind;
  final double seed;
  double x;
  double y;
  double speed = 0;
  double vy = 0;
  double facing;
  double targetFacing;
  double tailPhase = 0;
  double finPhase = 0;

  // Per-species temperament.
  double get maxSpeed => switch (kind) {
        SwimmerKind.darter => 0.42,
        SwimmerKind.betta => 0.14,
        SwimmerKind.bottomFish => 0.24,
        SwimmerKind.snail => 0.012,
        SwimmerKind.shrimp => 0.06,
        SwimmerKind.fish => 0.26,
      };

  /// How quickly it turns round (facing units per second).
  double get turnRate => switch (kind) {
        SwimmerKind.darter => 4.5,
        SwimmerKind.betta => 1.8,
        SwimmerKind.snail => 0.6,
        _ => 3.0,
      };

  /// Wander radius around the detected spot, so it never sits still.
  double get wander => switch (kind) {
        SwimmerKind.darter => 0.035,
        SwimmerKind.betta => 0.02,
        SwimmerKind.bottomFish => 0.025,
        SwimmerKind.snail || SwimmerKind.shrimp => 0.004,
        SwimmerKind.fish => 0.03,
      };

  void step(double dt, double tx, double ty, double time) {
    final s = seed;
    // Slowly drifting point around the target (sum of sines ≈ smooth noise).
    final gx = tx + wander * (math.sin(time * 0.31 + s) + 0.5 * math.sin(time * 0.83 + s * 1.7));
    final gy = ty + wander * 0.6 * (math.sin(time * 0.47 + s * 0.6) + 0.4 * math.sin(time * 1.13 + s));

    // Horizontal: face the goal first, then swim forward.
    const aspect = 1.6; // viewport is wider than tall
    final dx = (gx - x) * aspect;
    if (dx.abs() > 0.02) targetFacing = dx.sign;
    final dFacing = targetFacing - facing;
    facing += dFacing.clamp(-turnRate * dt, turnRate * dt);

    final aligned = math.max(0.0, facing * dx.sign);
    // Burst-and-glide: thrust pulses, then the fish coasts.
    final pulse = 0.65 + 0.35 * math.max(0.0, math.sin(time * 2.2 + s * 3));
    final desired = (dx.abs() * 1.8).clamp(0.0, maxSpeed) * aligned * pulse;
    final accel = desired > speed ? 2.4 : 1.1; // speeds up quicker than it glides down
    speed += (desired - speed) * math.min(1.0, dt * accel);
    x += facing * speed * dt / aspect;

    // Vertical: gentle, damped; fish rarely swim straight up or down.
    final vyDesired = ((gy - y) * 1.4).clamp(-maxSpeed * 0.45, maxSpeed * 0.45);
    vy += (vyDesired - vy) * math.min(1.0, dt * 1.8);
    y += vy * dt;

    x = x.clamp(0.04, 0.96);
    y = y.clamp(0.08, 0.86);

    // Tail beats faster with speed; fins flutter more when hovering.
    final speed01 = maxSpeed <= 0 ? 0.0 : (speed / maxSpeed).clamp(0.0, 1.0);
    final beatHz = switch (kind) {
      SwimmerKind.betta => 0.5 + 0.6 * speed01,
      SwimmerKind.darter => 1.2 + 2.2 * speed01,
      _ => 0.8 + 1.6 * speed01,
    };
    tailPhase += dt * beatHz * 2 * math.pi;
    finPhase += dt * (5.0 - 2.5 * speed01) * 2 * math.pi;
  }

  FishPose pose() {
    final speed01 = maxSpeed <= 0 ? 0.0 : (speed / maxSpeed).clamp(0.0, 1.0);
    final pitch = kind == SwimmerKind.snail
        ? 0.0
        : math.atan2(vy, math.max(speed, maxSpeed * 0.6)).clamp(-0.32, 0.32);
    return FishPose(
      kind: kind,
      facing: facing,
      pitch: pitch,
      speed01: speed01,
      tailPhase: tailPhase,
      finPhase: finPhase,
    );
  }
}

class _SmoothDetectionsBuilderState extends State<SmoothDetectionsBuilder> with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final Map<String, _Swimmer> _swimmers = {};
  Duration _last = Duration.zero;
  double _time = 0;

  @override
  void initState() {
    super.initState();
    _sync(widget.detections);
    _ticker = createTicker(_tick)..start();
  }

  @override
  void didUpdateWidget(covariant SmoothDetectionsBuilder old) {
    super.didUpdateWidget(old);
    if (!identical(old.detections, widget.detections)) _sync(widget.detections);
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  static double _cx(NormalizedRect r) => r.left + r.width / 2;
  static double _cy(NormalizedRect r) => r.top + r.height / 2;

  void _sync(List<VideoFrameDetection> list) {
    final ids = <String>{};
    for (final d in list) {
      ids.add(d.trackId);
      _swimmers.putIfAbsent(
        d.trackId,
        () => _Swimmer(
          kind: swimmerKindFor(d.speciesId),
          x: _cx(d.normalizedRect),
          y: _cy(d.normalizedRect),
          seed: (d.trackId.hashCode & 0xffff) / 0xffff * 2 * math.pi,
        ),
      );
    }
    _swimmers.removeWhere((id, _) => !ids.contains(id));
  }

  void _tick(Duration elapsed) {
    final dt = ((elapsed - _last).inMicroseconds / 1e6).clamp(0.0, 0.05);
    _last = elapsed;
    _time += dt;
    for (final d in widget.detections) {
      _swimmers[d.trackId]?.step(dt, _cx(d.normalizedRect), _cy(d.normalizedRect), _time);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final out = <VideoFrameDetection>[];
    final poses = <String, FishPose>{};
    for (final d in widget.detections) {
      final s = _swimmers[d.trackId];
      if (s == null) {
        out.add(d);
        continue;
      }
      poses[d.trackId] = s.pose();
      final r = d.normalizedRect;
      out.add(VideoFrameDetection(
        trackId: d.trackId,
        normalizedRect: NormalizedRect(left: s.x - r.width / 2, top: s.y - r.height / 2, width: r.width, height: r.height),
        speciesId: d.speciesId,
        speciesNamePl: d.speciesNamePl,
        speciesConfidence: d.speciesConfidence,
        behaviorTag: d.behaviorTag,
        behaviorConfidence: d.behaviorConfidence,
        diseaseFlag: d.diseaseFlag,
        diseaseConfidence: d.diseaseConfidence,
      ));
    }
    return widget.builder(context, SmoothFrame(detections: out, poses: poses, timeSec: _time));
  }
}

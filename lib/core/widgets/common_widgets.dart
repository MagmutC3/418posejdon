import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/models.dart';
import '../localization/app_strings.dart';
import '../state/app_providers.dart';
import '../theme/app_theme.dart';

/// Full-screen luminous sky-aqua (light) or deep-ocean (dark) backdrop that adapts
/// subtly to the active aquarium's biotope mood.
class PosejdonBackdrop extends StatelessWidget {
  const PosejdonBackdrop({
    super.key,
    required this.child,
    this.tankType,
  });

  final Widget child;
  final TankType? tankType;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = AppColors.tankMoodGradient(tankType, isDark);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.0, 0.28, 0.72],
          colors: colors,
        ),
      ),
      child: child,
    );
  }
}

/// Floating elevated ocean-glass card with soft ambient drop shadow in Light mode
/// and subtle bioluminescent surface sheen in Dark mode.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(15),
    this.borderColor,
    this.onTap,
    this.radius = 22,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? borderColor;
  final VoidCallback? onTap;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final defaultBorder = isDark
        ? AppColors.darkBorder.withValues(alpha: 0.9)
        : AppColors.lightBorder.withValues(alpha: 0.9);
    final surface = isDark ? AppColors.darkSurface : AppColors.lightSurface;

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: BorderSide(color: borderColor ?? defaultBorder, width: 1),
    );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: isDark ? AppColors.darkShadow : AppColors.lightShadow,
            blurRadius: isDark ? 18 : 22,
            offset: const Offset(0, 8),
            spreadRadius: isDark ? -4 : -6,
          ),
        ],
      ),
      child: Material(
        color: surface,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: onTap == null
            ? Padding(padding: padding, child: child)
            : InkWell(
                onTap: onTap,
                child: Padding(padding: padding, child: child),
              ),
      ),
    );
  }
}

/// Semantic pill badge with genuinely animated live pulsing dot when [pulsing] is true.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.color,
    this.icon,
    this.pulsing = false,
    this.frostedDark = false,
  });

  final String label;
  final Color color;
  final IconData? icon;
  final bool pulsing;
  final bool frostedDark;

  @override
  Widget build(BuildContext context) {
    final bgColor = frostedDark
        ? const Color(0xB8071626)
        : color.withValues(alpha: 0.13);
    final borderClr = frostedDark
        ? Colors.white.withValues(alpha: 0.22)
        : color.withValues(alpha: 0.36);
    final textClr = frostedDark ? Colors.white : color;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4.5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderClr, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (pulsing)
            _PulsingDot(color: frostedDark ? AppColors.primaryTeal : color)
          else if (icon != null) ...[
            Icon(icon, size: 13, color: textClr),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: textClr,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PulsingDot extends StatefulWidget {
  const _PulsingDot({required this.color});

  final Color color;

  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, _) {
        final glow = 0.35 + (_ctrl.value * 0.55);
        final scale = 0.88 + (_ctrl.value * 0.22);
        return Transform.scale(
          scale: scale,
          child: Container(
            width: 7.5,
            height: 7.5,
            margin: const EdgeInsets.only(right: 6),
            decoration: BoxDecoration(
              color: widget.color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: widget.color.withValues(alpha: glow),
                  blurRadius: 7,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

Color severityColor(AlertSeverity severity) => switch (severity) {
      AlertSeverity.critical => AppColors.critical,
      AlertSeverity.warning => AppColors.warning,
      AlertSeverity.info => AppColors.healthy,
    };

Color tierColor(AlertTier tier) => switch (tier) {
      AlertTier.critical => AppColors.critical,
      AlertTier.warning => AppColors.warning,
      AlertTier.info => AppColors.oceanBlue,
    };

/// Smoothly animated circular arc gauge with gradient stroke & soft halo for Health Score / Bioload.
class ArcScoreGauge extends StatelessWidget {
  const ArcScoreGauge({
    super.key,
    required this.value,
    required this.maxValue,
    required this.color,
    required this.centerLabel,
    required this.subLabel,
    this.size = 104,
  });

  final double value;
  final double maxValue;
  final Color color;
  final String centerLabel;
  final String subLabel;
  final double size;

  @override
  Widget build(BuildContext context) {
    final targetRatio = (value / maxValue).clamp(0.0, 1.0);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: targetRatio),
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeOutCubic,
      builder: (context, animatedRatio, _) {
        return SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(size, size),
                painter: _ArcGaugePainter(
                  progress: animatedRatio,
                  color: color,
                  trackColor: isDark
                      ? AppColors.darkBorder.withValues(alpha: 0.55)
                      : AppColors.lightBorder.withValues(alpha: 0.9),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    centerLabel,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: color,
                          fontFeatures: AppTextStyles.tabular,
                          height: 1.05,
                        ),
                  ),
                  Text(
                    subLabel,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.6),
                        ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ArcGaugePainter extends CustomPainter {
  const _ArcGaugePainter({
    required this.progress,
    required this.color,
    required this.trackColor,
  });

  final double progress;
  final Color color;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final strokeWidth = size.width < 75 ? 6.5 : 9.0;
    final radius = (math.min(size.width, size.height) / 2) - strokeWidth;
    const startAngle = math.pi * 0.75;
    const sweepTotal = math.pi * 1.5;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(rect, startAngle, sweepTotal, false, trackPaint);

    if (progress > 0) {
      final glowPaint = Paint()
        ..color = color.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth + 5
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);

      final progressPaint = Paint()
        ..shader = SweepGradient(
          startAngle: startAngle,
          endAngle: startAngle + sweepTotal,
          colors: [
            color.withValues(alpha: 0.75),
            color,
          ],
          transform: const GradientRotation(0),
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(rect, startAngle, sweepTotal * progress, false, glowPaint);
      canvas.drawArc(
        rect,
        startAngle,
        sweepTotal * progress,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ArcGaugePainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.color != color ||
      oldDelegate.trackColor != trackColor;
}

/// Sleek horizontal safe-zone indicator showing where a water parameter sits relative to its optimal range.
class SafeZoneRangeBar extends StatelessWidget {
  const SafeZoneRangeBar({
    super.key,
    required this.normalizedPosition,
    required this.statusColor,
    this.safeStart = 0.22,
    this.safeEnd = 0.78,
  });

  /// Position of the current reading on `[0.0, 1.0]`.
  final double normalizedPosition;
  final Color statusColor;
  final double safeStart;
  final double safeEnd;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pos = normalizedPosition.clamp(0.04, 0.96);

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        return SizedBox(
          height: 10,
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              // Full track
              Container(
                height: 4.5,
                width: w,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkBorder.withValues(alpha: 0.65)
                      : AppColors.lightBorder.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              // Safe zone green band
              Positioned(
                left: w * safeStart,
                width: w * (safeEnd - safeStart),
                child: Container(
                  height: 4.5,
                  decoration: BoxDecoration(
                    color: AppColors.healthy.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              // Current reading dot
              Positioned(
                left: (w * pos - 4.5).clamp(0.0, math.max(0.0, w - 9)),
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark ? AppColors.darkSurface : Colors.white,
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: statusColor.withValues(alpha: 0.55),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Computes an intuitive 0..1 indicator position for [SafeZoneRangeBar] from a parameter evaluation.
double estimateRangeBarPosition(double value, String key) {
  return switch (key) {
    'tempC' => ((value - 18.0) / 14.0).clamp(0.05, 0.95),
    'ph' => ((value - 5.5) / 3.5).clamp(0.05, 0.95),
    'nh3MgL' => (value <= 0.02)
        ? 0.28 + (value / 0.02) * 0.2
        : (0.78 + (value / 1.0) * 0.18).clamp(0.78, 0.96),
    'no2MgL' => (value <= 0.05)
        ? 0.28 + (value / 0.05) * 0.2
        : (0.78 + (value / 0.6) * 0.18).clamp(0.78, 0.96),
    'no3MgL' => (value / 50.0).clamp(0.08, 0.95),
    'salinityPpt' => ((value - 30.0) / 9.0).clamp(0.05, 0.95),
    'tdsPpm' => (value / 500.0).clamp(0.08, 0.95),
    'ghDgh' => (value / 20.0).clamp(0.08, 0.95),
    'khDkh' => (value / 14.0).clamp(0.08, 0.95),
    _ => 0.5,
  };
}

/// Illustrated flat-vector underwater biotope banner (inspired by modern travel/nature cards)
/// visually distinguishing Marine Reef, Planted Aquascape, Amazon Biotope, and Quarantine tanks.
class TankBiotopeBanner extends StatelessWidget {
  const TankBiotopeBanner({
    super.key,
    required this.tankType,
    this.height = 96,
    this.child,
  });

  final TankType tankType;
  final double height;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(painter: _BiotopeIllustrationPainter(tankType: tankType)),
          ?child,
        ],
      ),
    );
  }
}

class _BiotopeIllustrationPainter extends CustomPainter {
  const _BiotopeIllustrationPainter({required this.tankType});

  final TankType tankType;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final (skyTop, skyBottom, backHill, frontHill, accent) = switch (tankType) {
      TankType.marine => (
          const Color(0xFF4CA8FF),
          const Color(0xFF1A5CD8),
          const Color(0xFF28479E),
          const Color(0xFF162C6B),
          const Color(0xFFFF7A59),
        ),
      TankType.planted => (
          const Color(0xFF56D4C6),
          const Color(0xFF0E908B),
          const Color(0xFF0F6B5E),
          const Color(0xFF0A4D45),
          const Color(0xFF86EFAC),
        ),
      TankType.biotope => (
          const Color(0xFFF3BA74),
          const Color(0xFFC26A27),
          const Color(0xFF7B3F19),
          const Color(0xFF4F270F),
          const Color(0xFFFDE68A),
        ),
      TankType.quarantine => (
          const Color(0xFF7DD3FC),
          const Color(0xFF0284C7),
          const Color(0xFF0369A1),
          const Color(0xFF0C4A6E),
          const Color(0xFFE0F2FE),
        ),
      _ => (
          const Color(0xFF60B6FF),
          const Color(0xFF1D74D8),
          const Color(0xFF16539E),
          const Color(0xFF0F3A73),
          const Color(0xFFBAE6FD),
        ),
    };

    // Sky/water gradient
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [skyTop, skyBottom],
        ).createShader(rect),
    );

    // Soft underwater light rays
    final rayPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill;
    for (int i = 0; i < 3; i++) {
      final x = size.width * (0.18 + i * 0.28);
      final ray = Path()
        ..moveTo(x, 0)
        ..lineTo(x + 26, 0)
        ..lineTo(x - 14, size.height)
        ..lineTo(x - 36, size.height)
        ..close();
      canvas.drawPath(ray, rayPaint);
    }

    // Layered aquascape dunes / reef formations
    final backPath = Path()
      ..moveTo(0, size.height * 0.68)
      ..quadraticBezierTo(
        size.width * 0.28,
        size.height * 0.44,
        size.width * 0.58,
        size.height * 0.65,
      )
      ..quadraticBezierTo(
        size.width * 0.82,
        size.height * 0.78,
        size.width,
        size.height * 0.54,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(backPath, Paint()..color = backHill.withValues(alpha: 0.75));

    final frontPath = Path()
      ..moveTo(0, size.height * 0.82)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.64,
        size.width * 0.72,
        size.height * 0.82,
      )
      ..quadraticBezierTo(
        size.width * 0.88,
        size.height * 0.88,
        size.width,
        size.height * 0.74,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(frontPath, Paint()..color = frontHill.withValues(alpha: 0.88));

    // Accent bubbles & fish silhouettes
    final bubblePaint = Paint()..color = Colors.white.withValues(alpha: 0.34);
    canvas.drawCircle(Offset(size.width * 0.78, size.height * 0.28), 5.5, bubblePaint);
    canvas.drawCircle(Offset(size.width * 0.84, size.height * 0.42), 3.2, bubblePaint);
    canvas.drawCircle(Offset(size.width * 0.72, size.height * 0.18), 2.5, bubblePaint);

    // Stylized silhouette fish
    final fishPaint = Paint()..color = accent.withValues(alpha: 0.9);
    _drawMiniFish(canvas, Offset(size.width * 0.62, size.height * 0.42), 11, fishPaint);
    _drawMiniFish(
      canvas,
      Offset(size.width * 0.50, size.height * 0.54),
      8,
      Paint()..color = Colors.white.withValues(alpha: 0.75),
    );
  }

  void _drawMiniFish(Canvas canvas, Offset center, double r, Paint paint) {
    canvas.drawOval(
      Rect.fromCenter(center: center, width: r * 1.9, height: r * 0.95),
      paint,
    );
    final tail = Path()
      ..moveTo(center.dx - r * 0.8, center.dy)
      ..lineTo(center.dx - r * 1.45, center.dy - r * 0.5)
      ..lineTo(center.dx - r * 1.45, center.dy + r * 0.5)
      ..close();
    canvas.drawPath(tail, paint);
  }

  @override
  bool shouldRepaint(covariant _BiotopeIllustrationPainter oldDelegate) =>
      oldDelegate.tankType != tankType;
}

/// Top-bar Active Aquarium Switcher Pill opening a quick multi-tank selector bottom sheet.
class TankSwitcherPill extends ConsumerWidget {
  const TankSwitcherPill({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(activeAquariumProvider);
    final tanksAsync = ref.watch(aquariumsProvider);
    final tanks = tanksAsync.asData?.value ?? const <Aquarium>[];
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = active == null
        ? AppColors.oceanBlue
        : AppColors.tankAccentColor(active.tankType);

    return Material(
      color: isDark
          ? AppColors.darkSurface.withValues(alpha: 0.88)
          : Colors.white.withValues(alpha: 0.92),
      shape: StadiumBorder(
        side: BorderSide(
          color: isDark
              ? AppColors.darkBorder
              : Colors.white.withValues(alpha: 0.95),
        ),
      ),
      elevation: isDark ? 0 : 2,
      shadowColor: AppColors.lightShadow,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: tanks.isEmpty
            ? null
            : () => _showSwitcherSheet(context, ref, tanks, active?.id),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: accent,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.45),
                      blurRadius: 6,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  active?.name ?? 'Ładowanie akwarium...',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 18,
                color: accent,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSwitcherSheet(
    BuildContext context,
    WidgetRef ref,
    List<Aquarium> tanks,
    String? activeId,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Przełącz aktywne akwarium',
                  style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 12),
                ...tanks.map((tank) {
                  final selected = tank.id == activeId;
                  final accent = AppColors.tankAccentColor(tank.tankType);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: GlassCard(
                      borderColor: selected ? accent : null,
                      onTap: () {
                        ref
                            .read(selectedAquariumIdProvider.notifier)
                            .select(tank.id);
                        ref
                            .read(liveMonitoringProvider.notifier)
                            .runOnDemandFrameScan();
                        Navigator.of(ctx).pop();
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.14),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              selected
                                  ? Icons.check_circle_rounded
                                  : Icons.waves_rounded,
                              color: accent,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tank.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  '${AppStrings.tankTypeLabel(tank.tankType)} • ${tank.volumeLiters.toStringAsFixed(0)} L',
                                  style: Theme.of(ctx).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          if (tank.closerMonitoringEnabled)
                            const Padding(
                              padding: EdgeInsets.only(right: 6),
                              child: Icon(
                                Icons.star_rounded,
                                size: 17,
                                color: AppColors.warning,
                              ),
                            ),
                          if (tank.is24x7MonitoringEnabled)
                            const StatusBadge(
                              label: 'AI 24/7',
                              color: AppColors.primaryTeal,
                              pulsing: true,
                            ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
  });

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                ),
          ),
        ),
        ?trailing,
      ],
    );
  }
}

String formatTimeAgoPl(DateTime dt) {
  final diff = DateTime.now().difference(dt);
  if (diff.inMinutes < 1) return 'przed chwilą';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min temu';
  if (diff.inHours < 24) return '${diff.inHours} godz. temu';
  return '${diff.inDays} dni temu';
}

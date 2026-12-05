import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../domain/enums.dart';
import '../localization/app_strings_pl.dart';
import '../localization/glossary_pl.dart';
import '../theme/app_theme.dart';

/// Surface card with the translucent teal border of the Deep-Ocean theme.
class GlassCard extends StatelessWidget {
  const GlassCard({super.key, required this.child, this.padding = const EdgeInsets.all(16), this.onTap, this.borderColor, this.color});

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? borderColor;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(18);
    return Material(
      color: color ?? context.colors.surface,
      shape: RoundedRectangleBorder(borderRadius: radius, side: BorderSide(color: borderColor ?? context.status.border)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(onTap: onTap, child: Padding(padding: padding, child: child)),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.trailing, this.icon});
  final String title;
  final Widget? trailing;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 18, 4, 10),
      child: Row(
        children: [
          if (icon != null) ...[Icon(icon, size: 18, color: context.colors.primary), const SizedBox(width: 8)],
          Expanded(child: Text(title, style: context.text.titleMedium)),
          ?trailing,
        ],
      ),
    );
  }
}

/// Colored pill with an optional leading dot.
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.label, required this.color, this.icon, this.dense = false});
  final String label;
  final Color color;
  final IconData? icon;
  final bool dense;

  factory StatusBadge.severity(Severity s, {Key? key, String? label, bool dense = false}) => StatusBadge(
        key: key,
        label: label ?? s.pl,
        color: switch (s) {
          Severity.info => AquaColors.cyan,
          Severity.warning => AquaColors.warning,
          Severity.critical => AquaColors.critical,
        },
        icon: switch (s) {
          Severity.info => Icons.info_outline,
          Severity.warning => Icons.warning_amber_rounded,
          Severity.critical => Icons.error_outline,
        },
        dense: dense,
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: dense ? 7 : 10, vertical: dense ? 2 : 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: dense ? 12 : 14, color: color), const SizedBox(width: 4)]
          else ...[
            Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: (dense ? context.text.labelSmall : context.text.labelMedium)?.copyWith(color: color, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pulsing "AI active" badge.
class PulsingAiBadge extends StatefulWidget {
  const PulsingAiBadge({super.key, required this.label, this.active = true});
  final String label;
  final bool active;

  @override
  State<PulsingAiBadge> createState() => _PulsingAiBadgeState();
}

class _PulsingAiBadgeState extends State<PulsingAiBadge> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));

  @override
  void initState() {
    super.initState();
    if (widget.active) _c.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(covariant PulsingAiBadge old) {
    super.didUpdateWidget(old);
    if (widget.active && !_c.isAnimating) _c.repeat(reverse: true);
    if (!widget.active) _c.stop();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.active ? context.status.aiActive : context.status.unknown;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.45),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.4 + 0.5 * _c.value)),
          boxShadow: widget.active ? [BoxShadow(color: color.withValues(alpha: 0.35 * _c.value), blurRadius: 10)] : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(color: color.withValues(alpha: 0.5 + 0.5 * _c.value), shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Text(widget.label, style: context.text.labelSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

class ConfidenceChip extends StatelessWidget {
  const ConfidenceChip(this.confidence, {super.key});
  final double confidence;

  @override
  Widget build(BuildContext context) {
    final c = confidence >= 0.8 ? context.status.healthy : (confidence >= 0.6 ? context.status.warning : context.status.unknown);
    return StatusBadge(label: '${(confidence * 100).round()}%', color: c, icon: Icons.auto_awesome, dense: true);
  }
}

class TrendArrow extends StatelessWidget {
  const TrendArrow(this.trend, {super.key, this.color});
  final Trend trend;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final icon = switch (trend) {
      Trend.up => Icons.north_east_rounded,
      Trend.down => Icons.south_east_rounded,
      Trend.flat => Icons.east_rounded,
    };
    return Icon(icon, size: 16, color: color ?? context.colors.onSurfaceVariant, semanticLabel: trend.symbol);
  }
}

class StatusDot extends StatelessWidget {
  const StatusDot(this.color, {super.key, this.size = 9});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle, boxShadow: [BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 6)]),
      );
}

/// Animated circular score gauge.
class ArcGauge extends StatelessWidget {
  const ArcGauge({super.key, required this.value, required this.color, this.size = 120, this.center, this.stroke = 11});
  final double value; // 0..1
  final Color color;
  final double size;
  final double stroke;
  final Widget? center;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.clamp(0, 1)),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _ArcPainter(v, color, context.status.border, stroke),
          child: Center(child: center),
        ),
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  _ArcPainter(this.value, this.color, this.track, this.stroke);
  final double value;
  final Color color;
  final Color track;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final r = rect.deflate(stroke / 2);
    const start = math.pi * 0.75;
    const sweep = math.pi * 1.5;
    final bg = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = track;
    canvas.drawArc(r, start, sweep, false, bg);
    final fg = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: start,
        endAngle: start + sweep,
        colors: [color.withValues(alpha: 0.55), color],
        transform: const GradientRotation(0),
      ).createShader(rect);
    if (value > 0) canvas.drawArc(r, start, sweep * value, false, fg);
  }

  @override
  bool shouldRepaint(covariant _ArcPainter old) => old.value != value || old.color != color;
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.message, this.action});
  final IconData icon;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 40, color: context.colors.onSurfaceVariant.withValues(alpha: 0.6)),
          const SizedBox(height: 10),
          Text(message, textAlign: TextAlign.center, style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant)),
          if (action != null) ...[const SizedBox(height: 14), action!],
        ],
      ),
    );
  }
}

/// Small labeled value used in KPI rows.
class KpiTile extends StatelessWidget {
  const KpiTile({super.key, required this.label, required this.value, this.icon, this.color});
  final String label;
  final String value;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[Icon(icon, size: 14, color: context.colors.onSurfaceVariant), const SizedBox(width: 4)],
            Flexible(
              child: Text(label,
                  overflow: TextOverflow.ellipsis, style: context.text.labelSmall?.copyWith(color: context.colors.onSurfaceVariant)),
            ),
          ],
        ),
        const SizedBox(height: 2),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(value, maxLines: 1, style: context.text.titleMedium?.copyWith(color: color, fontWeight: FontWeight.w700)),
        ),
      ],
    );
  }
}

void showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

Future<bool> confirmDialog(BuildContext context, {required String title, required String message, required String confirmLabel, bool destructive = false}) async {
  final r = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text(S.cancel)),
        FilledButton(
          style: destructive ? FilledButton.styleFrom(backgroundColor: AquaColors.critical) : null,
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return r ?? false;
}

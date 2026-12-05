import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models.dart';
import '../localization/app_strings.dart';
import '../state/app_providers.dart';
import '../theme/app_theme.dart';

/// Flat, high-contrast surface card. Separates content by weight and spacing,
/// rather than decorative borders.
class GlassCard extends StatefulWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.borderColor,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class RuleAction extends StatefulWidget {
  const RuleAction({
    super.key,
    required this.onTap,
    required this.child,
    this.padding = const EdgeInsets.symmetric(vertical: 14),
    this.accentColor,
    this.showArrow = true,
  });

  final VoidCallback onTap;
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? accentColor;
  final bool showArrow;

  @override
  State<RuleAction> createState() => _RuleActionState();
}

class _RuleActionState extends State<RuleAction> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = widget.accentColor;
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: () {
          HapticFeedback.selectionClick();
          widget.onTap();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: _pressed
                ? theme.colorScheme.primary.withValues(alpha: 0.12)
                : Colors.transparent,
            border: Border(
              top: BorderSide(color: theme.dividerColor),
              bottom: BorderSide(color: theme.dividerColor),
              left: accent == null
                  ? BorderSide.none
                  : BorderSide(color: accent, width: 4),
            ),
          ),
          child: Row(
            children: [
              Expanded(child: widget.child),
              if (widget.showArrow) ...[
                const SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 18,
                  color: accent ?? theme.colorScheme.primary,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GlassCardState extends State<GlassCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final divider = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final statusAccent = widget.borderColor;
    final content = Stack(
      children: [
        if (statusAccent != null)
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 4,
            child: ColoredBox(color: statusAccent),
          ),
        Padding(
          padding: statusAccent == null
              ? widget.padding
              : widget.padding.add(const EdgeInsets.only(left: 4)),
          child: widget.child,
        ),
      ],
    );

    if (widget.onTap == null) {
      return Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: divider),
            bottom: BorderSide(color: divider),
          ),
        ),
        child: content,
      );
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) => setState(() => _pressed = false),
      onTap: () {
        HapticFeedback.selectionClick();
        widget.onTap!();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.985 : 1,
        duration: const Duration(milliseconds: 90),
        curve: Curves.easeOut,
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: divider),
              bottom: BorderSide(color: divider),
            ),
          ),
          child: content,
        ),
      ),
    );
  }
}

/// Compact semantic badge (W normie / Wymaga uwagi / Alarm krytyczny / Monitoring AI).
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.color,
    this.icon,
    this.pulsing = false,
  });

  final String label;
  final Color color;
  final IconData? icon;
  final bool pulsing;

  @override
  Widget build(BuildContext context) {
    const darkForeground = Color(0xFF030A14);
    final luminance = color.computeLuminance();
    final darkContrast =
        (luminance + 0.05) / (darkForeground.computeLuminance() + 0.05);
    final lightContrast = 1.05 / (luminance + 0.05);
    final foreground = darkContrast >= lightContrast
        ? darkForeground
        : Colors.white;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.zero),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (pulsing)
            Container(
              width: 7,
              height: 7,
              margin: const EdgeInsets.only(right: 6),
              decoration: BoxDecoration(
                color: foreground,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: color.withValues(alpha: 0.7), blurRadius: 6),
                ],
              ),
            )
          else if (icon != null) ...[
            Icon(icon, size: 13, color: foreground),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: foreground,
                fontSize: 11,
                fontFamily: 'IBMPlexMono',
                fontWeight: FontWeight.w600,
                letterSpacing: 0.15,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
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
  AlertTier.info => AppColors.secondaryCyan,
};

/// Circular arc gauge for Tank Health Score (0-100) or Bioload %.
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
    final ratio = (value / maxValue).clamp(0.0, 1.0);
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _ArcGaugePainter(
              progress: ratio,
              color: color,
              trackColor: Theme.of(context).dividerColor.withValues(alpha: 0.4),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                centerLabel,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800, color: color),
              ),
              Text(
                subLabel,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
            ],
          ),
        ],
      ),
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
    final radius = (math.min(size.width, size.height) / 2) - 8;
    const startAngle = math.pi * 0.75;
    const sweepTotal = math.pi * 1.5;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(rect, startAngle, sweepTotal, false, trackPaint);
    if (progress > 0) {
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
      oldDelegate.progress != progress || oldDelegate.color != color;
}

/// Top-bar aquarium switcher opening a quick multi-tank selector bottom sheet.
class TankSwitcherPill extends ConsumerWidget {
  const TankSwitcherPill({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(activeAquariumProvider);
    final tanksAsync = ref.watch(aquariumsProvider);
    final tanks = tanksAsync.asData?.value ?? const <Aquarium>[];

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: tanks.isEmpty
          ? null
          : () {
              HapticFeedback.selectionClick();
              _showSwitcherSheet(context, ref, tanks, active?.id);
            },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.zero,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.water, size: 16, color: AppColors.primaryTeal),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                active?.name ?? 'Ładowanie akwarium...',
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18,
              color: AppColors.primaryTeal,
            ),
          ],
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
                  style: Theme.of(ctx).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                ...tanks.map((tank) {
                  final selected = tank.id == activeId;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: GlassCard(
                      borderColor: selected ? AppColors.primaryTeal : null,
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
                          Icon(
                            selected
                                ? Icons.check_circle_rounded
                                : Icons.water_drop_outlined,
                            color: selected
                                ? AppColors.primaryTeal
                                : AppColors.secondaryCyan,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tank.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  '${AppStrings.tankTypeLabel(tank.tankType)} • ${tank.volumeLiters.toStringAsFixed(0)} L',
                                  style: Theme.of(ctx).textTheme.bodySmall
                                      ?.copyWith(
                                        color: Theme.of(ctx)
                                            .colorScheme
                                            .onSurface
                                            .withValues(alpha: 0.7),
                                      ),
                                ),
                              ],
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
  const SectionHeader({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final divider = Theme.of(context).dividerColor;
    return Container(
      padding: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: divider)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          ?trailing,
        ],
      ),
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

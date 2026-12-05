import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/domain/models.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_theme.dart';

/// Shared clean minimalist AI Vision HUD renderer (L-shaped corner brackets + frosted dark glass pill).
/// Called both by [AquariumHudPainter] (on hardware camera/static frames) and directly inside
/// `SimulatedTankCanvas` so bounding brackets track fish smoothly at 60 FPS with zero lag.
void paintAquariumHud({
  required Canvas canvas,
  required Size size,
  required List<VideoFrameDetection> detections,
  required bool showSpecies,
  required bool showDiseases,
  required bool showBehavior,
  List<Rect>? overridePixelRects,
}) {
  for (int i = 0; i < detections.length; i++) {
    final d = detections[i];
    final rect = (overridePixelRects != null && i < overridePixelRects.length)
        ? overridePixelRects[i]
        : Rect.fromLTWH(
            d.normalizedRect.left * size.width,
            d.normalizedRect.top * size.height,
            d.normalizedRect.width * size.width,
            d.normalizedRect.height * size.height,
          );

    final isDisease = showDiseases && d.hasDisease;
    final isAnomalyBehavior = showBehavior &&
        (d.behaviorTag == BehaviorTag.surfaceGasping ||
            d.behaviorTag == BehaviorTag.flashing ||
            d.behaviorTag == BehaviorTag.chasingAggression ||
            d.behaviorTag == BehaviorTag.lethargy);

    final Color boxColor;
    if (isDisease) {
      boxColor = AppColors.critical;
    } else if (isAnomalyBehavior) {
      boxColor = AppColors.warning;
    } else if (d.trackId.startsWith('NEW')) {
      boxColor = AppColors.secondaryCyan;
    } else {
      boxColor = AppColors.primaryTeal;
    }

    // Whisper-subtle translucent interior tint
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(10));
    canvas.drawRRect(
      rrect,
      Paint()..color = boxColor.withValues(alpha: isDisease ? 0.14 : 0.05),
    );

    // Clean Apple/Vision-Pro style L-shaped corner brackets instead of heavy full rectangle
    final cornerLen = math.min(11.0, math.min(rect.width, rect.height) * 0.28);
    final bracketPaint = Paint()
      ..color = boxColor.withValues(alpha: isDisease ? 0.95 : 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = isDisease ? 2.2 : 1.7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    _drawCornerBrackets(canvas, rect, cornerLen, bracketPaint);

    // Build concise Polish label
    final labelParts = <String>[];
    if (showSpecies) {
      labelParts.add(
        '${d.speciesNamePl} ${(d.speciesConfidence * 100).round()}%',
      );
    }
    if (isDisease) {
      labelParts.add(
        '⚠ ${AppStrings.diseaseFlagLabel(d.diseaseFlag)} ${(d.diseaseConfidence * 100).round()}%',
      );
    } else if (showBehavior && isAnomalyBehavior) {
      labelParts.add(AppStrings.behaviorTagLabel(d.behaviorTag));
    }

    if (labelParts.isEmpty) continue;

    final text = labelParts.join(' • ');
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9.8,
          fontWeight: FontWeight.w700,
          height: 1.2,
          fontFeatures: AppTextStyles.tabular,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: size.width * 0.56);

    final pillWidth = tp.width + 18;
    final pillHeight = tp.height + 7;
    final pillLeft = rect.left
        .clamp(6.0, (size.width - pillWidth - 6).clamp(6.0, size.width));
    final pillTop = (rect.top - pillHeight - 4) >= 6
        ? rect.top - pillHeight - 4
        : (rect.bottom + 4).clamp(6.0, size.height - pillHeight - 6);

    final pillRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(pillLeft, pillTop, pillWidth, pillHeight),
      const Radius.circular(12),
    );

    // Frosted dark glass pill with thin colored border + leading status dot
    canvas.drawRRect(
      pillRect,
      Paint()..color = const Color(0xCC071626),
    );
    canvas.drawRRect(
      pillRect,
      Paint()
        ..color = boxColor.withValues(alpha: 0.72)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );
    canvas.drawCircle(
      Offset(pillLeft + 7, pillTop + pillHeight / 2),
      2.6,
      Paint()..color = boxColor,
    );
    tp.paint(canvas, Offset(pillLeft + 13, pillTop + 3.5));
  }
}

void _drawCornerBrackets(
  Canvas canvas,
  Rect rect,
  double len,
  Paint paint,
) {
  const r = 5.0;
  // Top-left
  final tl = Path()
    ..moveTo(rect.left, rect.top + len)
    ..lineTo(rect.left, rect.top + r)
    ..quadraticBezierTo(rect.left, rect.top, rect.left + r, rect.top)
    ..lineTo(rect.left + len, rect.top);
  // Top-right
  final tr = Path()
    ..moveTo(rect.right - len, rect.top)
    ..lineTo(rect.right - r, rect.top)
    ..quadraticBezierTo(rect.right, rect.top, rect.right, rect.top + r)
    ..lineTo(rect.right, rect.top + len);
  // Bottom-left
  final bl = Path()
    ..moveTo(rect.left, rect.bottom - len)
    ..lineTo(rect.left, rect.bottom - r)
    ..quadraticBezierTo(rect.left, rect.bottom, rect.left + r, rect.bottom)
    ..lineTo(rect.left + len, rect.bottom);
  // Bottom-right
  final br = Path()
    ..moveTo(rect.right - len, rect.bottom)
    ..lineTo(rect.right - r, rect.bottom)
    ..quadraticBezierTo(rect.right, rect.bottom, rect.right, rect.bottom - r)
    ..lineTo(rect.right, rect.bottom - len);

  canvas.drawPath(tl, paint);
  canvas.drawPath(tr, paint);
  canvas.drawPath(bl, paint);
  canvas.drawPath(br, paint);
}

/// Real-time AI HUD CustomPainter rendering clean corner brackets and frosted tags
/// over live hardware camera or static evidence snapshots.
class AquariumHudPainter extends CustomPainter {
  const AquariumHudPainter({
    required this.detections,
    required this.showSpecies,
    required this.showDiseases,
    required this.showBehavior,
  });

  final List<VideoFrameDetection> detections;
  final bool showSpecies;
  final bool showDiseases;
  final bool showBehavior;

  @override
  void paint(Canvas canvas, Size size) {
    paintAquariumHud(
      canvas: canvas,
      size: size,
      detections: detections,
      showSpecies: showSpecies,
      showDiseases: showDiseases,
      showBehavior: showBehavior,
    );
  }

  @override
  bool shouldRepaint(covariant AquariumHudPainter oldDelegate) => true;
}

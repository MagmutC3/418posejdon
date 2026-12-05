import 'package:material_ui/material_ui.dart';

import '../../../core/domain/models.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_theme.dart';

/// Real-time AI HUD CustomPainter rendering bounding boxes for species ID,
/// disease markers, and behavioral anomaly tags over live or simulated video.
class AquariumHudPainter extends CustomPainter {
  const AquariumHudPainter({
    required this.detections,
    required this.showSpecies,
    required this.showDiseases,
    required this.showBehavior,
    this.fishNames = const {},
  });

  final List<VideoFrameDetection> detections;

  /// Owner-given names by track id (see `fishNamesForFrame`).
  final Map<String, String> fishNames;
  final bool showSpecies;
  final bool showDiseases;
  final bool showBehavior;

  @override
  void paint(Canvas canvas, Size size) {
    for (final d in detections) {
      final rect = Rect.fromLTWH(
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

      // Draw translucent fill + crisp bounding box + corner ticks
      final fillPaint = Paint()
        ..color = boxColor.withValues(alpha: isDisease ? 0.16 : 0.08);
      final strokePaint = Paint()
        ..color = boxColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = isDisease ? 2.4 : 1.7;

      final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(8));
      canvas.drawRRect(rrect, fillPaint);
      canvas.drawRRect(rrect, strokePaint);

      // Build concise Polish label pills above/below box
      final labelParts = <String>[];
      if (showSpecies) {
        final name = fishNames[d.trackId];
        labelParts.add(
          name == null
              ? '${d.speciesNamePl} • ${(d.speciesConfidence * 100).round()}%'
              : '$name · ${d.speciesNamePl} • ${(d.speciesConfidence * 100).round()}%',
        );
      }
      if (isDisease) {
        labelParts.add(
          '⚠ ${AppStrings.diseaseFlagLabel(d.diseaseFlag)} • ${(d.diseaseConfidence * 100).round()}%',
        );
      } else if (showBehavior && isAnomalyBehavior) {
        labelParts.add(AppStrings.behaviorTagLabel(d.behaviorTag));
      }

      if (labelParts.isEmpty) continue;

      final text = labelParts.join('\n');
      final tp = TextPainter(
        text: TextSpan(
          text: text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            height: 1.25,
          ),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 2,
      )..layout(maxWidth: size.width * 0.65);

      final pillWidth = tp.width + 10;
      final pillHeight = tp.height + 6;
      final pillLeft = rect.left.clamp(4.0, (size.width - pillWidth - 4).clamp(4.0, size.width));
      final pillTop = (rect.top - pillHeight - 3) >= 4
          ? rect.top - pillHeight - 3
          : (rect.bottom + 3).clamp(4.0, size.height - pillHeight - 4);

      final pillRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(pillLeft, pillTop, pillWidth, pillHeight),
        const Radius.circular(6),
      );
      canvas.drawRRect(
        pillRect,
        Paint()..color = boxColor.withValues(alpha: 0.88),
      );
      tp.paint(canvas, Offset(pillLeft + 5, pillTop + 3));
    }
  }

  @override
  bool shouldRepaint(covariant AquariumHudPainter oldDelegate) => true;
}

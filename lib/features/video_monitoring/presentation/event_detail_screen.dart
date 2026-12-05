import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../application/monitoring.dart';
import 'aquarium_painters.dart';
import 'detection_sheets.dart';

/// Detail of a recorded 24/7 video event (deep-link target of alerts).
class EventDetailScreen extends ConsumerWidget {
  const EventDetailScreen({super.key, required this.eventId});
  final String eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(videoEventByIdProvider(eventId));
    final e = async.value;
    final aquarium = e == null ? null : ref.watch(aquariumByIdProvider(e.aquariumId));
    return Scaffold(
      appBar: AppBar(title: Text(e?.eventType.pl ?? S.details)),
      body: e == null
          ? Center(child: async.isLoading ? const CircularProgressIndicator() : const Text(S.noData))
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                if (aquarium != null)
                  Text(aquarium.name, style: context.text.labelLarge?.copyWith(color: context.colors.primary)),
                const SizedBox(height: 4),
                Text(e.titlePl, style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  StatusBadge.severity(e.severity, dense: true),
                  ConfidenceChip(e.confidence),
                  StatusBadge(label: S.dateTime(e.timestamp), color: context.colors.onSurfaceVariant, icon: Icons.schedule, dense: true),
                ]),
                const SizedBox(height: 14),
                AspectRatio(
                  aspectRatio: 16 / 10,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(fit: StackFit.expand, children: [
                        CustomPaint(painter: _SnapshotPainter(e.detections, aquarium?.isMarine ?? false)),
                        CustomPaint(painter: DetectionOverlayPainter(detections: e.detections, layers: const HudLayers())),
                        Positioned(
                          left: 8,
                          bottom: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(8)),
                            child: Text('${S.evidenceFrame} • ${S.time(e.timestamp)}', style: const TextStyle(color: Colors.white, fontSize: 11)),
                          ),
                        ),
                    ]),
                  ),
                ),
                const SizedBox(height: 14),
                Text(e.summaryPl, style: context.text.bodyLarge),
                if (e.eventType == VideoEventType.diseaseSuspected && e.diseaseFlag != null) ...[
                  SectionHeader(S.recoveryStatus, icon: Icons.healing),
                  SegmentedButton<DiseaseStatus>(
                    segments: [for (final s in DiseaseStatus.values) ButtonSegment(value: s, label: Text(s.pl))],
                    selected: {e.diseaseStatus ?? DiseaseStatus.active},
                    onSelectionChanged: (s) => ref.read(videoEventActionsProvider).setDiseaseStatus(e, s.first),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () async {
                      final id = await ref.read(videoEventActionsProvider).generateTreatmentPlan(e.aquariumId, e.diseaseFlag!);
                      if (id != null && context.mounted) context.push(Routes.recommendation(id));
                    },
                    icon: const Icon(Icons.healing),
                    label: const Text(S.generateTreatment),
                  ),
                ],
                if (e.detections.isNotEmpty) ...[
                  SectionHeader('${S.trackedFish} (${e.detections.length})', icon: Icons.set_meal),
                  GlassCard(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Column(children: [
                      for (final d in e.detections)
                        ListTile(
                          dense: true,
                          leading: CircleAvatar(radius: 7, backgroundColor: d.hasDisease ? context.status.critical : speciesColor(d.speciesId)),
                          title: Text('#${d.trackId} ${d.speciesNamePl}'),
                          subtitle: Text([d.behaviorTag.pl, if (d.hasDisease) d.diseaseFlag.pl].join(' • ')),
                          trailing: ConfidenceChip(d.hasDisease ? d.diseaseConfidence : d.speciesConfidence),
                          onTap: () => showDetectionSheet(context, e.aquariumId, d),
                        ),
                    ]),
                  ),
                ],
                if (e.eventType == VideoEventType.speciesDiscovered && e.speciesId != null) ...[
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => DraggableScrollableSheet(
                        expand: false,
                        initialChildSize: 0.6,
                        builder: (c, scroll) => SpeciesProfileSheet(aquariumId: e.aquariumId, speciesId: e.speciesId!, scroll: scroll),
                      ),
                    ),
                    icon: const Icon(Icons.info_outline),
                    label: const Text(S.speciesProfile),
                  ),
                ],
                const SizedBox(height: 12),
                if (!e.isReviewed)
                  OutlinedButton.icon(
                    onPressed: () => ref.read(videoEventActionsProvider).markReviewed(e),
                    icon: const Icon(Icons.done_all),
                    label: const Text(S.markReviewed),
                  ),
              ],
            ),
    );
  }
}

/// Static evidence frame reconstructed from stored detections.
class _SnapshotPainter extends CustomPainter {
  _SnapshotPainter(this.detections, this.marine);
  final List<VideoFrameDetection> detections;
  final bool marine;

  @override
  void paint(Canvas canvas, Size size) {
    SimulatedAquariumPainter(poses: const [], time: 0, marine: marine, plantDensity: PlantDensity.medium).paint(canvas, size);
    for (final d in detections) {
      final r = d.normalizedRect;
      final rect = Rect.fromLTWH(r.left * size.width, r.top * size.height, r.width * size.width, r.height * size.height);
      final color = speciesColor(d.speciesId);
      canvas.drawOval(rect.deflate(rect.height * 0.08), Paint()..color = color);
      if (d.diseaseFlag == DiseaseFlag.ich) {
        final dot = Paint()..color = Colors.white;
        for (var i = 0; i < 6; i++) {
          canvas.drawCircle(Offset(rect.left + rect.width * (0.2 + 0.12 * i), rect.center.dy + (i.isEven ? -2 : 2)), 1.3, dot);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SnapshotPainter old) => old.detections != detections;
}

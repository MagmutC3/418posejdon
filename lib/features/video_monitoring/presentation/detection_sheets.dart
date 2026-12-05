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
import '../../aquariums/application/tank_actions.dart';
import '../application/monitoring.dart';
import '../domain/disease_catalog.dart';

/// Opens the right sheet for a tapped detection (disease card or species profile).
Future<void> showDetectionSheet(BuildContext context, String aquariumId, VideoFrameDetection d) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: d.hasDisease ? 0.8 : 0.6,
        maxChildSize: 0.95,
        builder: (context, scroll) => d.hasDisease
            ? DiseaseDetailSheet(aquariumId: aquariumId, detection: d, scroll: scroll)
            : SpeciesProfileSheet(aquariumId: aquariumId, speciesId: d.speciesId, detection: d, scroll: scroll),
      ),
    );

/// Structured clinical card for a suspected disease.
class DiseaseDetailSheet extends ConsumerStatefulWidget {
  const DiseaseDetailSheet({super.key, required this.aquariumId, required this.detection, this.scroll});
  final String aquariumId;
  final VideoFrameDetection detection;
  final ScrollController? scroll;

  @override
  ConsumerState<DiseaseDetailSheet> createState() => _DiseaseDetailSheetState();
}

class _DiseaseDetailSheetState extends ConsumerState<DiseaseDetailSheet> {
  bool _busy = false;

  Future<void> _generatePlan() async {
    setState(() => _busy = true);
    final d = widget.detection;
    final events = ref.read(videoEventsProvider(widget.aquariumId)).value ?? const <VideoEventLog>[];
    final known = events.any((e) =>
        e.eventType == VideoEventType.diseaseSuspected && e.diseaseFlag == d.diseaseFlag && e.diseaseStatus != DiseaseStatus.cured);
    if (!known) {
      await ref.read(monitoringProvider.notifier).recordDisease(widget.aquariumId, d, [d], ref.read(clockProvider)());
    }
    final id = await ref.read(videoEventActionsProvider).generateTreatmentPlan(widget.aquariumId, d.diseaseFlag);
    if (!mounted) return;
    Navigator.pop(context);
    if (id != null) context.push(Routes.recommendation(id));
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.detection;
    final profile = kDiseaseCatalog[d.diseaseFlag]!;
    final stock = ref.watch(stockProvider(widget.aquariumId));
    final inverts = stock.where((e) => e.species.isInvertebrate).map((e) => e.species.polishName).toList();
    final sensitive = stock.where((e) => e.species.medicationSensitive).map((e) => e.species.polishName).toList();
    final contColor = [context.status.healthy, context.status.warning, context.status.critical][profile.contagiousnessLevel - 1];

    return ListView(
      controller: widget.scroll,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      children: [
        Row(
          children: [
            Icon(Icons.coronavirus_outlined, color: context.status.critical),
            const SizedBox(width: 8),
            Expanded(child: Text(profile.namePl, style: context.text.titleLarge)),
            ConfidenceChip(d.diseaseConfidence),
          ],
        ),
        const SizedBox(height: 14),
        _EvidenceFrame(aquariumId: widget.aquariumId, detection: d),
        const SizedBox(height: 14),
        _kv(context, S.affectedFish, '${d.speciesNamePl} (ID ścieżki #${d.trackId})'),
        _kv(context, S.confidence, '${(d.diseaseConfidence * 100).round()}%'),
        const SizedBox(height: 8),
        Text(S.symptoms, style: context.text.titleSmall),
        const SizedBox(height: 6),
        for (final s in profile.symptomsPl)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('•  '),
              Expanded(child: Text(s)),
            ]),
          ),
        const SizedBox(height: 10),
        Row(
          children: [
            Text('${S.contagiousness}: ', style: context.text.titleSmall),
            StatusBadge(label: ['Niska', 'Średnia', 'Wysoka'][profile.contagiousnessLevel - 1], color: contColor, dense: true),
          ],
        ),
        const SizedBox(height: 4),
        Text(profile.contagiousnessPl, style: context.text.bodySmall),
        const SizedBox(height: 12),
        Text(S.quarantineGuidance, style: context.text.titleSmall),
        const SizedBox(height: 4),
        Text(profile.quarantinePl),
        if (profile.usesCopperOrMalachite && inverts.isNotEmpty) ...[
          const SizedBox(height: 12),
          _warning(context, 'UWAGA: Masz bezkręgowce (${inverts.join(', ')}) — nie stosuj preparatów z miedzią (Cu) ani zieleni malachitowej w pełnej dawce!'),
        ],
        if (sensitive.isNotEmpty) ...[
          const SizedBox(height: 8),
          _warning(context, '${sensitive.join(', ')}: ryby wrażliwe na leki i sól – stosuj połowę dawki.'),
        ],
        const SizedBox(height: 18),
        FilledButton.icon(
          key: const Key('generate_treatment'),
          onPressed: _busy ? null : _generatePlan,
          icon: _busy
              ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
              : const Icon(Icons.healing),
          label: const Text(S.generateTreatment),
        ),
      ],
    );
  }
}

Widget _kv(BuildContext context, String k, String v) => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(k, style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant))),
          Expanded(child: Text(v, style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
        ],
      ),
    );

Widget _warning(BuildContext context, String text) => Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.status.critical.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.status.critical.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_rounded, color: context.status.critical, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
        ],
      ),
    );

/// Zoomed evidence crop rendered from the simulated frame around the detection.
class _EvidenceFrame extends StatelessWidget {
  const _EvidenceFrame({required this.aquariumId, required this.detection});
  final String aquariumId;
  final VideoFrameDetection detection;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(S.evidenceFrame, style: context.text.titleSmall),
        const SizedBox(height: 6),
        Container(
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: context.status.critical.withValues(alpha: 0.6), width: 1.5),
            gradient: const LinearGradient(colors: [Color(0xFF0E5A5C), Color(0xFF062330)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
          ),
          child: Center(
            child: CustomPaint(size: const Size(180, 90), painter: _ZoomFishPainter(detection)),
          ),
        ),
      ],
    );
  }
}

class _ZoomFishPainter extends CustomPainter {
  _ZoomFishPainter(this.d);
  final VideoFrameDetection d;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final body = Paint()..color = const Color(0xFF94A3B8);
    canvas.drawPath(
      Path()
        ..moveTo(c.dx - 60, c.dy)
        ..lineTo(c.dx - 85, c.dy - 25)
        ..lineTo(c.dx - 85, c.dy + 25)
        ..close(),
      body,
    );
    canvas.drawOval(Rect.fromCenter(center: c, width: 130, height: 60), body);
    canvas.drawCircle(Offset(c.dx + 42, c.dy - 8), 5, Paint()..color = Colors.black);
    if (d.diseaseFlag == DiseaseFlag.ich || d.diseaseFlag == DiseaseFlag.velvet) {
      final dot = Paint()..color = d.diseaseFlag == DiseaseFlag.velvet ? const Color(0xFFFACC15) : Colors.white;
      for (var i = 0; i < 22; i++) {
        canvas.drawCircle(Offset(c.dx - 50 + (i * 37 % 100), c.dy - 22 + (i * 13 % 44)), 2.2, dot);
      }
    }
    final box = Paint()
      ..color = const Color(0xFFEF4444)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(Rect.fromCenter(center: c, width: 180, height: 80), box);
  }

  @override
  bool shouldRepaint(covariant _ZoomFishPainter old) => false;
}

/// Species profile for a detection (or catalog entry).
class SpeciesProfileSheet extends ConsumerWidget {
  const SpeciesProfileSheet({super.key, required this.aquariumId, required this.speciesId, this.detection, this.scroll});
  final String aquariumId;
  final String speciesId;
  final VideoFrameDetection? detection;
  final ScrollController? scroll;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(speciesMapProvider)[speciesId];
    if (s == null) return const SizedBox.shrink();
    final inTank = ref.watch(stockProvider(aquariumId)).any((e) => e.species.id == speciesId);
    final d = detection;
    return ListView(
      controller: scroll,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.polishName, style: context.text.titleLarge),
                  Text(s.scientificName, style: context.text.bodyMedium?.copyWith(fontStyle: FontStyle.italic)),
                ],
              ),
            ),
            if (d != null) ConfidenceChip(d.speciesConfidence),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(spacing: 6, runSpacing: 6, children: [
          StatusBadge(label: inTank ? S.inYourTank : S.notInYourTank, color: inTank ? context.status.healthy : context.status.warning, dense: true),
          StatusBadge(label: s.category.pl, color: context.colors.secondary, dense: true),
          StatusBadge(label: s.temperament.pl, color: context.colors.secondary, dense: true),
          if (d != null) StatusBadge(label: d.behaviorTag.pl, color: d.behaviorTag.isAnomaly ? context.status.warning : context.status.healthy, dense: true),
        ]),
        const SizedBox(height: 14),
        _kv(context, 'Temperatura', '${s.tempMinC.toStringAsFixed(0)}–${s.tempMaxC.toStringAsFixed(0)}°C'),
        _kv(context, 'pH', '${s.phMin}–${s.phMax}'),
        _kv(context, 'GH', '${s.ghMin.toStringAsFixed(0)}–${s.ghMax.toStringAsFixed(0)} °dGH'),
        _kv(context, 'Min. zbiornik', '${s.minTankLiters} l'),
        _kv(context, 'Strefa', s.swimmingZone.pl),
        _kv(context, 'Wielkość', 'do ${s.maxLengthCm.toStringAsFixed(0)} cm'),
        _kv(context, 'Grupa', s.minSchoolSize > 1 ? 'min. ${s.minSchoolSize} szt.' : 'pojedynczo / w parze'),
        _kv(context, 'Dieta', s.diet),
        _kv(context, 'Trudność', s.careDifficulty.pl),
        const SizedBox(height: 8),
        Text(s.compatibilityNotesPl),
        if (!inTank) ...[
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () async {
              await ref.read(tankActionsProvider).addInhabitant(
                    aquariumId,
                    s,
                    s.minSchoolSize > 1 ? s.minSchoolSize : 1,
                    source: d == null ? DiscoverySource.manual : DiscoverySource.videoAutoDetected,
                    confidence: d?.speciesConfidence,
                  );
              ref.read(discoveryProvider.notifier).dismiss(aquariumId, s.id);
              if (context.mounted) {
                Navigator.pop(context);
                showSnack(context, S.addedToTank(s.polishName));
              }
            },
            icon: const Icon(Icons.add),
            label: const Text(S.addToStock),
          ),
        ],
      ],
    );
  }
}

/// Non-intrusive auto-discovery banner(s) for the active tank.
class DiscoveryBanners extends ConsumerWidget {
  const DiscoveryBanners({super.key, required this.aquariumId});
  final String aquariumId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(discoveryProvider.select((m) => m[aquariumId])) ?? const <SpeciesDiscovery>[];
    if (list.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        for (final d in list)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GlassCard(
              key: Key('discovery_${d.speciesId}'),
              borderColor: context.colors.secondary.withValues(alpha: 0.7),
              color: context.colors.secondary.withValues(alpha: 0.08),
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.auto_awesome, color: context.colors.secondary),
                      const SizedBox(width: 8),
                      Expanded(child: Text(S.newSpeciesDetected(d.namePl, d.count), style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
                      ConfidenceChip(d.confidence),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => ref.read(discoveryProvider.notifier).dismiss(aquariumId, d.speciesId, ignore: true),
                        child: const Text(S.newSpeciesBannerIgnore),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        key: Key('discovery_add_${d.speciesId}'),
                        onPressed: () async {
                          final s = ref.read(speciesMapProvider)[d.speciesId];
                          if (s == null) return;
                          await ref.read(tankActionsProvider).addInhabitant(aquariumId, s, d.count,
                              source: DiscoverySource.videoAutoDetected, confidence: d.confidence);
                          ref.read(discoveryProvider.notifier).dismiss(aquariumId, d.speciesId);
                          if (context.mounted) showSnack(context, S.addedToTank(s.polishName));
                        },
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text(S.newSpeciesBannerAdd),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/models.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/state/app_providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import 'aquarium_hud_painter.dart';
import 'simulated_tank_canvas.dart';

/// Polish evidence-first observation detail bottom sheet shown when tapping a
/// suspected visual health concern on Video 24/7 (Story 1: possibility vs diagnosis,
/// supporting frame evidence, explicit uncertainty, no automated medication dosing).
Future<void> showDiseaseDetailSheet({
  required BuildContext context,
  required WidgetRef ref,
  required String aquariumId,
  required VideoFrameDetection detection,
}) {
  final profile = AppStrings.diseaseProfiles[detection.diseaseFlag];
  final bundle = ref.read(tankBundleProvider(aquariumId)).asData?.value;
  final tankName = bundle?.aquarium.name ?? 'Akwarium';
  final tankType = bundle?.aquarium.tankType ?? TankType.planted;
  final observedAt = DateTime.now();

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) {
      return SafeArea(
        child: DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.78,
          maxChildSize: 0.94,
          builder: (_, controller) {
            return ListView(
              controller: controller,
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                Row(
                  children: [
                    const Icon(Icons.biotech_rounded, color: AppColors.critical),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        profile?.namePl ??
                            AppStrings.diseaseFlagLabel(detection.diseaseFlag),
                        style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ),
                    StatusBadge(
                      label:
                          'Wstępna pewność ${(detection.diseaseConfidence * 100).round()}%',
                      color: AppColors.critical,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Zbiornik: $tankName • Obserwowany osobnik: ${detection.speciesNamePl} (Tor ${detection.trackId}) • ${formatTimeAgoPl(observedAt)}',
                  style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 12),

                // Story 1: Supporting evidence frame snapshot
                GlassCard(
                  padding: EdgeInsets.zero,
                  borderColor: AppColors.critical.withValues(alpha: 0.55),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(15),
                        ),
                        child: SizedBox(
                          height: 145,
                          width: double.infinity,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              SimulatedTankCanvas(
                                tankType: tankType,
                                detections: [detection],
                                animate: false,
                              ),
                              CustomPaint(
                                painter: AquariumHudPainter(
                                  detections: [detection],
                                  showSpecies: true,
                                  showDiseases: true,
                                  showBehavior: true,
                                ),
                              ),
                              Positioned(
                                top: 8,
                                left: 8,
                                child: StatusBadge(
                                  label:
                                      'Klatka dowodowa • ${observedAt.hour.toString().padLeft(2, '0')}:${observedAt.minute.toString().padLeft(2, '0')}',
                                  color: AppColors.critical,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Text(
                          'Zatrzymany podgląd wykrytego obszaru (ramka na klatce). Obejrzyj rybę z bliska w zbiorniku, aby wykluczyć bąbelki powietrza, piasek lub odbicia światła.',
                          style: Theme.of(ctx).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Story 1: Explicit uncertainty & non-prescription disclaimer
                GlassCard(
                  borderColor: AppColors.warning.withValues(alpha: 0.7),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        color: AppColors.warning,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Obserwacja wizualna ≠ diagnoza weterynaryjna. Obraz z kamery może być niejednoznaczny. Posejdon nie przepisuje leków ani dawek na podstawie samej analizy wideo — w razie wątpliwości skonsultuj się z lekarzem weterynarii (ichtiopatologiem).',
                          style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                if (profile != null) ...[
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Zaobserwowane cechy wizualne (do weryfikacji)',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        ...profile.symptomsPl.map(
                          (s) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('• ',
                                    style: TextStyle(color: AppColors.critical)),
                                Expanded(child: Text(s)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  GlassCard(
                    borderColor: AppColors.warning.withValues(alpha: 0.55),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Dlaczego warto to sprawdzić i rola obserwacji',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(profile.contagiousnessPl),
                        const SizedBox(height: 6),
                        Text(
                          profile.quarantineAdvicePl,
                          style: Theme.of(ctx).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Bezpieczne następne kroki (bez przepisywania leków)',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(profile.treatmentOverviewPl),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.critical,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () async {
                    await ref
                        .read(appActionsProvider)
                        .generateDiseaseTreatmentPlan(
                          aquariumId: aquariumId,
                          disease: detection.diseaseFlag,
                          confidence: detection.diseaseConfidence,
                        );
                    if (ctx.mounted) Navigator.of(ctx).pop();
                    if (context.mounted) context.go('/advisor');
                  },
                  icon: const Icon(Icons.fact_check_rounded),
                  label: const Text('Utwórz listę bezpiecznych kroków weryfikacji'),
                ),
              ],
            );
          },
        ),
      );
    },
  );
}

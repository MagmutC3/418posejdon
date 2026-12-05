import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/models.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/state/app_providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';

/// Polish clinical detail bottom sheet shown when tapping a disease detection on Video 24/7.
Future<void> showDiseaseDetailSheet({
  required BuildContext context,
  required WidgetRef ref,
  required String aquariumId,
  required VideoFrameDetection detection,
}) {
  final profile = AppStrings.diseaseProfiles[detection.diseaseFlag];

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) {
      return SafeArea(
        child: DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.72,
          maxChildSize: 0.92,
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
                          'Pewność ${(detection.diseaseConfidence * 100).round()}%',
                      color: AppColors.critical,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Dotknięty gatunek: ${detection.speciesNamePl} (Tor ${detection.trackId})',
                  style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 14),
                if (profile != null) ...[
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Zaobserwowane objawy wizualne',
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
                          'Zaraźliwość i kwarantanna',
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
                          'Wstępny kierunek leczenia',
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
                  icon: const Icon(Icons.medical_services_rounded),
                  label: const Text('Generuj plan leczenia (sprawdź krewetki!)'),
                ),
              ],
            );
          },
        ),
      );
    },
  );
}

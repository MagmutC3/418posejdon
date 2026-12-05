import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/domain/models.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

/// Feature 5 & 10: Correlated AI Solutions with interactive checklists,
/// transparent signal correlations ("Dlaczego AI to sugeruje?"), safety cautions,
/// and proactive contextual follow-up Q&A cards.
class AdvisorPanel extends ConsumerWidget {
  const AdvisorPanel({super.key, required this.bundle});

  final TankBundle bundle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recs = bundle.recommendations;

    if (recs.isEmpty) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 26),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Theme.of(context).dividerColor),
            bottom: BorderSide(color: Theme.of(context).dividerColor),
          ),
        ),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 64,
                height: 64,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.healthy.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.verified_rounded,
                  size: 34,
                  color: AppColors.healthy,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Wszystkie systemy w normie!',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
              ),
              const SizedBox(height: 4),
              Text(
                'Brak aktywnych problemów',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 14),
              const Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 6,
                runSpacing: 6,
                children: [
                  StatusBadge(
                    icon: Icons.water_drop_outlined,
                    label: 'Woda',
                    color: AppColors.healthy,
                  ),
                  StatusBadge(
                    icon: Icons.videocam_outlined,
                    label: 'Wideo',
                    color: AppColors.healthy,
                  ),
                  StatusBadge(
                    icon: Icons.directions_run_rounded,
                    label: 'Zachowanie',
                    color: AppColors.healthy,
                  ),
                  StatusBadge(
                    icon: Icons.menu_book_outlined,
                    label: 'Dziennik',
                    color: AppColors.healthy,
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: 'Plany działania Doradcy AI (${recs.length})'),
        const SizedBox(height: 10),
        ...recs.map((rec) {
          final color = severityColor(rec.severity);
          final doneSteps = rec.steps.where((s) => s.isDone).length;
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: GlassCard(
              borderColor: rec.status == RecommendationStatus.resolved
                  ? AppColors.healthy.withValues(alpha: 0.55)
                  : color.withValues(alpha: 0.65),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      StatusBadge(
                        label: AppStrings.severityLabel(rec.severity),
                        color: color,
                      ),
                      StatusBadge(
                        label: AppStrings.recommendationStatusLabel(rec.status),
                        color: rec.status == RecommendationStatus.resolved
                            ? AppColors.healthy
                            : AppColors.secondaryCyan,
                      ),
                      Text(
                        formatTimeAgoPl(rec.createdAt),
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rec.titlePl,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    rec.rootCauseExplanationPl,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),

                  // Suggested water change calculator highlight
                  if (rec.suggestedWaterChangeLiters != null) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.secondaryCyan.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.secondaryCyan.withValues(
                            alpha: 0.45,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.water_drop_rounded,
                            color: AppColors.secondaryCyan,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Kalkulator podmiany: ${rec.suggestedWaterChangePct?.round()}% = '
                              '${rec.suggestedWaterChangeLiters!.toStringAsFixed(0)} L '
                              '(dla zbiornika ${bundle.aquarium.volumeLiters.toStringAsFixed(0)} L)',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  // Why AI suggests this (correlated signals)
                  if (rec.correlatedTriggers.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    const Text(
                      'Dlaczego AI to sugeruje? (skorelowane sygnały):',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                        color: AppColors.primaryTeal,
                      ),
                    ),
                    const SizedBox(height: 4),
                    ...rec.correlatedTriggers.map(
                      (tr) => Padding(
                        padding: const EdgeInsets.only(bottom: 3),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '• ',
                              style: TextStyle(color: AppColors.primaryTeal),
                            ),
                            Expanded(
                              child: Text(
                                tr,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],

                  // Safety Warnings (e.g. shrimp/snails copper toxicity!)
                  if (rec.safetyWarningsPl.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.critical.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.critical.withValues(alpha: 0.55),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.shield_outlined,
                                size: 16,
                                color: AppColors.critical,
                              ),
                              SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  'Ostrzeżenia bezpieczeństwa obsady',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 12,
                                    color: AppColors.critical,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          ...rec.safetyWarningsPl.map(
                            (w) => Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Text(
                                '⚠ $w',
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  // Interactive Action Steps Checklist
                  const SizedBox(height: 12),
                  Text(
                    'Lista kroków ($doneSteps / ${rec.steps.length}):',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  ...rec.steps.map(
                    (step) => CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      controlAffinity: ListTileControlAffinity.leading,
                      value: step.isDone,
                      onChanged: (_) => ref
                          .read(appActionsProvider)
                          .toggleAdvisorStep(rec, step.id),
                      title: Text(
                        step.instructionPl,
                        style: TextStyle(
                          fontSize: 12.5,
                          decoration: step.isDone
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                    ),
                  ),

                  // Proactive Contextual Q&A Card (Feature 10)
                  if (rec.followUpQuestions.isNotEmpty) ...[
                    const Divider(height: 20),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.primaryTeal.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.question_answer_outlined,
                                size: 16,
                                color: AppColors.primaryTeal,
                              ),
                              SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  'Pomóż AI doprecyzować diagnozę',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12.5,
                                    color: AppColors.primaryTeal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ...rec.followUpQuestions.map(
                            (q) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    q.questionPl,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Wrap(
                                    spacing: 6,
                                    children: q.optionsPl.map((opt) {
                                      final chosen = q.selectedOptionPl == opt;
                                      return ChoiceChip(
                                        visualDensity: VisualDensity.compact,
                                        label: Text(opt),
                                        selected: chosen,
                                        onSelected: (_) => ref
                                            .read(appActionsProvider)
                                            .answerAdvisorQuestion(
                                              rec: rec,
                                              question: q,
                                              answerPl: opt,
                                            ),
                                      );
                                    }).toList(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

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

/// Compact advisor card used in the advisor list and elsewhere.
class RecommendationCard extends StatelessWidget {
  const RecommendationCard({super.key, required this.rec});
  final AdvisorRecommendation rec;

  @override
  Widget build(BuildContext context) {
    final color = context.status.forSeverity(rec.severity);
    final resolved = rec.status == RecommendationStatus.resolved;
    return GlassCard(
      key: Key('rec_${rec.ruleKey}'),
      borderColor: resolved ? null : color.withValues(alpha: 0.6),
      onTap: () => context.push(Routes.recommendation(rec.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(
              resolved ? Icons.check_circle : (rec.severity == Severity.critical ? Icons.error : Icons.tips_and_updates_outlined),
              color: resolved ? context.status.healthy : color,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(rec.titlePl, style: context.text.titleSmall)),
            StatusBadge(label: rec.status.pl, color: resolved ? context.status.healthy : color, dense: true),
          ]),
          const SizedBox(height: 8),
          Text(rec.rootCauseExplanationPl, maxLines: 2, overflow: TextOverflow.ellipsis, style: context.text.bodySmall),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(value: rec.progress, minHeight: 6, color: color, backgroundColor: context.status.border),
              ),
            ),
            const SizedBox(width: 10),
            Text('${rec.steps.where((s) => s.isDone).length}/${rec.steps.length}', style: context.text.labelMedium),
          ]),
          if (rec.suggestedWaterChangeLiters != null) ...[
            const SizedBox(height: 8),
            Row(children: [
              Icon(Icons.water, size: 16, color: context.colors.primary),
              const SizedBox(width: 6),
              Text('${S.waterChange}: ${S.waterChangeCalc(rec.suggestedWaterChangePct!, rec.suggestedWaterChangeLiters!)}',
                  style: context.text.labelMedium),
            ]),
          ],
          if (rec.followUpQuestions.any((q) => q.answer == null)) ...[
            const SizedBox(height: 6),
            Row(children: [
              Icon(Icons.help_outline, size: 16, color: context.colors.secondary),
              const SizedBox(width: 6),
              Text(S.openQuestions(rec.followUpQuestions.where((q) => q.answer == null).length), style: context.text.labelMedium),
            ]),
          ],
        ],
      ),
    );
  }
}

/// Full action plan: checklist, AI reasoning, safety, water change, follow-ups.
class RecommendationDetailScreen extends ConsumerWidget {
  const RecommendationDetailScreen({super.key, required this.recommendationId});
  final String recommendationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(recommendationByIdProvider(recommendationId));
    final rec = async.value;
    if (rec == null) {
      return Scaffold(
        appBar: AppBar(title: const Text(S.actionPlan)),
        body: Center(child: async.isLoading ? const CircularProgressIndicator() : const Text(S.planNotFound)),
      );
    }
    final aquarium = ref.watch(aquariumByIdProvider(rec.aquariumId));
    final color = context.status.forSeverity(rec.severity);
    final resolved = rec.status == RecommendationStatus.resolved;
    final advisor = ref.read(advisorServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(S.actionPlan)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          if (aquarium != null) Text(aquarium.name, style: context.text.labelLarge?.copyWith(color: context.colors.primary)),
          const SizedBox(height: 4),
          Text(rec.titlePl, style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Wrap(spacing: 6, runSpacing: 6, children: [
            StatusBadge.severity(rec.severity, dense: true),
            StatusBadge(label: rec.status.pl, color: resolved ? context.status.healthy : color, dense: true),
            StatusBadge(label: S.dateTime(rec.createdAt), color: context.colors.onSurfaceVariant, icon: Icons.schedule, dense: true),
          ]),
          const SizedBox(height: 14),
          // Why AI suggests this.
          GlassCard(
            color: context.status.aiActive.withValues(alpha: 0.06),
            borderColor: context.status.aiActive.withValues(alpha: 0.4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Icon(Icons.auto_awesome, color: context.status.aiActive, size: 20),
                  const SizedBox(width: 8),
                  Expanded(child: Text(S.whyAi, style: context.text.titleSmall)),
                ]),
                const SizedBox(height: 10),
                Text(S.rootCause, style: context.text.labelMedium?.copyWith(color: context.colors.onSurfaceVariant)),
                const SizedBox(height: 2),
                Text(rec.rootCauseExplanationPl, style: context.text.bodyMedium),
                if (rec.correlatedTriggers.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(S.correlatedSignals, style: context.text.labelMedium?.copyWith(color: context.colors.onSurfaceVariant)),
                  const SizedBox(height: 4),
                  for (final t in rec.correlatedTriggers)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Padding(padding: const EdgeInsets.only(top: 6), child: StatusDot(color, size: 6)),
                        const SizedBox(width: 8),
                        Expanded(child: Text(t, style: context.text.bodySmall)),
                      ]),
                    ),
                ],
              ],
            ),
          ),
          if (rec.suggestedWaterChangeLiters != null) ...[
            const SizedBox(height: 12),
            GlassCard(
              child: Row(children: [
                Icon(Icons.water, color: context.colors.primary, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(S.waterChange, style: context.text.labelMedium),
                    Text(
                      S.waterChangeCalc(rec.suggestedWaterChangePct!, rec.suggestedWaterChangeLiters!),
                      key: const Key('water_change_liters'),
                      style: context.text.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    if (aquarium != null)
                      Text(S.waterChangeNote(aquarium.volumeLiters), style: context.text.bodySmall),
                  ]),
                ),
              ]),
            ),
          ],
          SectionHeader(
            S.actionPlan,
            icon: Icons.checklist,
            trailing: Text('${(rec.progress * 100).round()}%', style: context.text.labelLarge?.copyWith(color: color)),
          ),
          GlassCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(children: [
              for (var i = 0; i < rec.steps.length; i++)
                CheckboxListTile(
                  key: Key('step_$i'),
                  value: rec.steps[i].isDone,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    rec.steps[i].instructionPl,
                    style: context.text.bodyMedium?.copyWith(
                      decoration: rec.steps[i].isDone ? TextDecoration.lineThrough : null,
                      color: rec.steps[i].isDone ? context.colors.onSurfaceVariant : null,
                    ),
                  ),
                  onChanged: (v) => advisor.toggleStep(rec, rec.steps[i].id, v ?? false),
                ),
            ]),
          ),
          if (rec.safetyWarningsPl.isNotEmpty) ...[
            const SectionHeader(S.safety, icon: Icons.health_and_safety_outlined),
            GlassCard(
              color: context.status.critical.withValues(alpha: 0.06),
              borderColor: context.status.critical.withValues(alpha: 0.5),
              child: Column(children: [
                for (final w in rec.safetyWarningsPl)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Icon(Icons.warning_amber_rounded, color: context.status.critical, size: 18),
                      const SizedBox(width: 8),
                      Expanded(child: Text(w, style: context.text.bodyMedium)),
                    ]),
                  ),
              ]),
            ),
          ],
          if (rec.followUpQuestions.isNotEmpty) ...[
            const SectionHeader(S.helpAi, icon: Icons.question_answer_outlined),
            for (final q in rec.followUpQuestions) ...[
              FollowUpQuestionCard(aquariumId: rec.aquariumId, question: q),
              const SizedBox(height: 8),
            ],
          ],
          const SizedBox(height: 16),
          if (!resolved)
            FilledButton.icon(
              key: const Key('mark_resolved'),
              onPressed: () async {
                await advisor.setStatus(rec, RecommendationStatus.resolved);
                if (context.mounted) showSnack(context, S.planResolved);
              },
              icon: const Icon(Icons.task_alt),
              label: const Text(S.markResolved),
            )
          else
            OutlinedButton.icon(
              onPressed: () => advisor.setStatus(rec, RecommendationStatus.inProgress),
              icon: const Icon(Icons.replay),
              label: const Text(S.reopen),
            ),
        ],
      ),
    );
  }
}

/// A follow-up question with quick-answer chips; answering logs context and
/// re-runs the advisor so the diagnosis is refined.
class FollowUpQuestionCard extends ConsumerStatefulWidget {
  const FollowUpQuestionCard({super.key, required this.aquariumId, required this.question});
  final String aquariumId;
  final ContextQuestion question;

  @override
  ConsumerState<FollowUpQuestionCard> createState() => _FollowUpQuestionCardState();
}

class _FollowUpQuestionCardState extends ConsumerState<FollowUpQuestionCard> {
  bool _busy = false;

  Future<void> _answer(String a) async {
    setState(() => _busy = true);
    await ref.read(contextActionsProvider).answerQuestion(widget.aquariumId, widget.question, a);
    if (!mounted) return;
    setState(() => _busy = false);
    showSnack(context, S.answerSaved);
  }

  @override
  Widget build(BuildContext context) {
    final q = widget.question;
    return GlassCard(
      key: Key('question_${q.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.help_outline, size: 18, color: context.colors.secondary),
            const SizedBox(width: 8),
            Expanded(child: Text(q.questionPl, style: context.text.titleSmall)),
          ]),
          const SizedBox(height: 10),
          if (q.answer != null)
            Row(children: [
              Icon(Icons.check_circle, size: 16, color: context.status.healthy),
              const SizedBox(width: 6),
              Expanded(child: Text('${S.yourAnswer}: ${q.answer}', style: context.text.bodySmall)),
              TextButton(onPressed: _busy ? null : () => _showOptions(q), child: const Text(S.change)),
            ])
          else
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final o in q.options)
                ActionChip(
                  key: Key('answer_${q.id}_$o'),
                  label: Text(o),
                  onPressed: _busy ? null : () => _answer(o),
                ),
            ]),
        ],
      ),
    );
  }

  Future<void> _showOptions(ContextQuestion q) async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (c) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          for (final o in q.options) ListTile(title: Text(o), onTap: () => Navigator.pop(c, o)),
        ]),
      ),
    );
    if (picked != null) await _answer(picked);
  }
}

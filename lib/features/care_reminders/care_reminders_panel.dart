import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/domain/models.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

const _uuid = Uuid();

/// Story 4 (Jo): Recurring Routine Care Reminders scoped per aquarium.
/// Supports create, edit, snooze, complete, and gentle missed-task visibility
/// with explicit context-first caveats (never claiming a generic schedule alone requires action).
class CareRemindersPanel extends ConsumerWidget {
  const CareRemindersPanel({super.key, required this.bundle});

  final TankBundle bundle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reminders = bundle.careReminders;
    final missedCount = bundle.missedRemindersCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Context-first guidance notice
        GlassCard(
          borderColor: AppColors.secondaryCyan.withValues(alpha: 0.45),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.event_repeat_rounded,
                  size: 18, color: AppColors.secondaryCyan),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Przypomnienia pielęgnacyjne dla „${bundle.aquarium.name}”. '
                  'Sam upływ terminu nie oznacza automatycznie, że zabieg jest konieczny — '
                  'zawsze bierz pod uwagę aktualne parametry wody i kondycję zbiornika.',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        SectionHeader(
          title:
              'Harmonogram rutyny (${reminders.length}${missedCount > 0 ? " • zaległe: $missedCount" : ""})',
          trailing: FilledButton.tonalIcon(
            style: FilledButton.styleFrom(visualDensity: VisualDensity.compact),
            onPressed: () => _openReminderDialog(context, ref),
            icon: const Icon(Icons.add_alarm_rounded, size: 16),
            label: const Text('Dodaj'),
          ),
        ),
        const SizedBox(height: 10),

        if (reminders.isEmpty)
          const GlassCard(
            child: Text(
              'Brak zaplanowanych przypomnień dla tego akwarium. Dodaj własny rytm podmian, testów lub serwisu filtra.',
            ),
          )
        else
          ...reminders.map((rem) {
            final missed = rem.isMissed;
            final due = rem.effectiveDueAt;
            final diffDays = due.difference(DateTime.now()).inDays;
            final dueLabel = missed
                ? 'Zaległe (${DateTime.now().difference(due).inDays == 0 ? "dzisiaj" : "${DateTime.now().difference(due).inDays} dni temu"} — bez ponawiania uciążliwych alertów)'
                : (diffDays == 0
                    ? 'Termin: dzisiaj'
                    : 'Następny termin: za $diffDays dni');

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlassCard(
                borderColor: missed
                    ? AppColors.warning.withValues(alpha: 0.7)
                    : null,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        StatusBadge(
                          label: AppStrings.careReminderCategoryLabel(
                            rem.category,
                          ),
                          color: AppColors.primaryTeal,
                        ),
                        StatusBadge(
                          label: 'Co ${rem.intervalDays} dni',
                          color: AppColors.secondaryCyan,
                        ),
                        if (missed)
                          const StatusBadge(
                            label: 'Pominięte',
                            color: AppColors.warning,
                          )
                        else if (rem.isSnoozed)
                          const StatusBadge(
                            label: 'Odłożone',
                            color: AppColors.secondaryCyan,
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      rem.titlePl,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      dueLabel,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: missed
                            ? AppColors.warning
                            : Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    if (rem.notesPl.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        rem.notesPl,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                    if (rem.contextCheckHintPl.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primaryTeal.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Wskazówka kontekstowa: ${rem.contextCheckHintPl}',
                          style: const TextStyle(fontSize: 11.5),
                        ),
                      ),
                    ],
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        FilledButton.tonalIcon(
                          style: FilledButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                          ),
                          onPressed: () async {
                            await ref
                                .read(appActionsProvider)
                                .completeCareReminder(rem);
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Ukończono „${rem.titlePl}”. Kolejny termin za ${rem.intervalDays} dni.',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.check_rounded, size: 15),
                          label: const Text('Wykonane'),
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                          ),
                          onPressed: () => ref
                              .read(appActionsProvider)
                              .snoozeCareReminder(
                                rem,
                                const Duration(days: 2),
                              ),
                          icon: const Icon(Icons.snooze_rounded, size: 15),
                          label: const Text('Odłóż 2 dni'),
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                          ),
                          onPressed: () =>
                              _openReminderDialog(context, ref, existing: rem),
                          icon: const Icon(Icons.edit_outlined, size: 15),
                          label: const Text(AppStrings.edit),
                        ),
                        IconButton(
                          tooltip: 'Usuń przypomnienie',
                          visualDensity: VisualDensity.compact,
                          icon: const Icon(Icons.delete_outline_rounded,
                              size: 18),
                          onPressed: () => ref
                              .read(appActionsProvider)
                              .deleteCareReminder(rem.id),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Future<void> _openReminderDialog(
    BuildContext context,
    WidgetRef ref, {
    CareReminder? existing,
  }) async {
    final titleCtrl = TextEditingController(text: existing?.titlePl ?? '');
    final notesCtrl = TextEditingController(text: existing?.notesPl ?? '');
    final hintCtrl = TextEditingController(
      text: existing?.contextCheckHintPl ??
          'Sprawdź aktualne parametry i wygląd zbiornika przed wykonaniem zadania.',
    );
    var category = existing?.category ?? CareReminderCategory.waterChange;
    var intervalDays = existing?.intervalDays ?? 7;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(
            existing == null
                ? 'Nowe przypomnienie pielęgnacyjne'
                : 'Edytuj przypomnienie',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nazwa zadania (np. Podmiana wody 25%)',
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<CareReminderCategory>(
                  initialValue: category,
                  decoration: const InputDecoration(labelText: 'Kategoria'),
                  items: CareReminderCategory.values
                      .map(
                        (c) => DropdownMenuItem(
                          value: c,
                          child: Text(AppStrings.careReminderCategoryLabel(c)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => category = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<int>(
                  initialValue: intervalDays,
                  decoration: const InputDecoration(labelText: 'Powtarzaj co'),
                  items: const [
                    DropdownMenuItem(value: 1, child: Text('Codziennie (1 dzień)')),
                    DropdownMenuItem(value: 2, child: Text('Co 2 dni')),
                    DropdownMenuItem(value: 3, child: Text('Co 3 dni')),
                    DropdownMenuItem(value: 7, child: Text('Co tydzień (7 dni)')),
                    DropdownMenuItem(value: 14, child: Text('Co 2 tygodnie (14 dni)')),
                    DropdownMenuItem(value: 30, child: Text('Co miesiąc (30 dni)')),
                  ],
                  onChanged: (v) {
                    if (v != null) setDialogState(() => intervalDays = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: notesCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Notatki'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: hintCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Warunek kontekstowy (kiedy pominąć / zmienić)',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text(AppStrings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text(AppStrings.save),
            ),
          ],
        ),
      ),
    );

    if (saved != true || titleCtrl.text.trim().isEmpty) return;
    final reminder = existing != null
        ? existing.copyWith(
            titlePl: titleCtrl.text.trim(),
            notesPl: notesCtrl.text.trim(),
            category: category,
            intervalDays: intervalDays,
            contextCheckHintPl: hintCtrl.text.trim(),
          )
        : CareReminder(
            id: 'rem_${_uuid.v4()}',
            aquariumId: bundle.aquarium.id,
            titlePl: titleCtrl.text.trim(),
            notesPl: notesCtrl.text.trim(),
            category: category,
            intervalDays: intervalDays,
            nextDueAt: DateTime.now().add(Duration(days: intervalDays)),
            contextCheckHintPl: hintCtrl.text.trim(),
          );
    await ref.read(appActionsProvider).upsertCareReminder(reminder);
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../aquariums/application/tank_actions.dart';

/// Water change logger: percentage slider with live liters calculation.
Future<void> showWaterChangeSheet(BuildContext context, Aquarium aquarium) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _WaterChangeSheet(aquarium: aquarium),
    );

/// Generic quick journal entry for a category.
Future<void> showQuickLogSheet(BuildContext context, Aquarium aquarium, ContextCategory category) {
  if (category == ContextCategory.waterChange) return showWaterChangeSheet(context, aquarium);
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _QuickLogSheet(aquarium: aquarium, category: category),
  );
}

class _WaterChangeSheet extends ConsumerStatefulWidget {
  const _WaterChangeSheet({required this.aquarium});
  final Aquarium aquarium;

  @override
  ConsumerState<_WaterChangeSheet> createState() => _WaterChangeSheetState();
}

class _WaterChangeSheetState extends ConsumerState<_WaterChangeSheet> {
  double _pct = 25;
  final _details = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final liters = widget.aquarium.volumeLiters * _pct / 100;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(S.qaWaterChange, style: context.text.titleLarge),
          const SizedBox(height: 14),
          Text(S.waterChangePct, style: context.text.labelLarge),
          Row(children: [
            Expanded(
              child: Slider(
                key: const Key('water_change_slider'),
                value: _pct,
                min: 5,
                max: 80,
                divisions: 15,
                label: S.pct(_pct),
                onChanged: (v) => setState(() => _pct = v),
              ),
            ),
            SizedBox(
              width: 110,
              child: Text(S.waterChangeCalc(_pct, liters),
                  textAlign: TextAlign.end, style: context.text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            ),
          ]),
          Text(S.waterChangeNote(widget.aquarium.volumeLiters), style: context.text.bodySmall),
          const SizedBox(height: 12),
          TextField(
            controller: _details,
            decoration: const InputDecoration(labelText: S.details2, border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            key: const Key('water_change_save'),
            onPressed: _saving
                ? null
                : () async {
                    setState(() => _saving = true);
                    await ref.read(contextActionsProvider).logWaterChange(widget.aquarium.id, _pct, details: _details.text.trim());
                    if (!context.mounted) return;
                    Navigator.of(context).pop();
                    showSnack(context, S.logged);
                  },
            icon: const Icon(Icons.water),
            label: const Text(S.save),
          ),
        ],
      ),
    );
  }
}

class _QuickLogSheet extends ConsumerStatefulWidget {
  const _QuickLogSheet({required this.aquarium, required this.category});
  final Aquarium aquarium;
  final ContextCategory category;

  @override
  ConsumerState<_QuickLogSheet> createState() => _QuickLogSheetState();
}

class _QuickLogSheetState extends ConsumerState<_QuickLogSheet> {
  late final _title = TextEditingController(text: widget.category.pl);
  final _details = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _title.dispose();
    _details.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            Icon(contextCategoryIcon(widget.category), color: context.colors.primary),
            const SizedBox(width: 8),
            Text(widget.category.pl, style: context.text.titleLarge),
          ]),
          const SizedBox(height: 14),
          TextField(
            key: const Key('log_title'),
            controller: _title,
            decoration: const InputDecoration(labelText: S.logTitle, border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _details,
            minLines: 2,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: S.details2,
              hintText: S.logHint(widget.category),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            key: const Key('log_save'),
            onPressed: _saving
                ? null
                : () async {
                    setState(() => _saving = true);
                    await ref
                        .read(contextActionsProvider)
                        .log(widget.aquarium.id, widget.category, _title.text.trim(), _details.text.trim());
                    if (!context.mounted) return;
                    Navigator.of(context).pop();
                    showSnack(context, S.logged);
                  },
            icon: const Icon(Icons.edit_note),
            label: const Text(S.save),
          ),
        ],
      ),
    );
  }
}

IconData contextCategoryIcon(ContextCategory c) => switch (c) {
      ContextCategory.waterChange => Icons.water,
      ContextCategory.newInhabitant => Icons.set_meal,
      ContextCategory.feedingChange => Icons.restaurant,
      ContextCategory.medication => Icons.medication_outlined,
      ContextCategory.fertilization => Icons.eco_outlined,
      ContextCategory.equipmentChange => Icons.build_outlined,
      ContextCategory.powerOutage => Icons.power_off_outlined,
      ContextCategory.manualObservation => Icons.visibility_outlined,
      ContextCategory.aiFollowupAnswer => Icons.question_answer_outlined,
    };

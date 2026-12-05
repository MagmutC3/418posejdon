import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../aquariums/application/tank_actions.dart';

/// Sensor To-Do list grouped by category, with pending/completed filter.
class TodoView extends ConsumerStatefulWidget {
  const TodoView({super.key, required this.aquarium});
  final Aquarium aquarium;

  @override
  ConsumerState<TodoView> createState() => _TodoViewState();
}

class _TodoViewState extends ConsumerState<TodoView> {
  bool _showCompleted = false;

  @override
  Widget build(BuildContext context) {
    final all = ref.watch(sensorTodosProvider(widget.aquarium.id)).value ?? const <SensorTodoItem>[];
    final items = all.where((t) => t.isCompleted == _showCompleted).toList()
      ..sort((a, b) {
        final p = a.priority.index.compareTo(b.priority.index);
        if (p != 0) return p;
        return (a.dueDate ?? DateTime(2100)).compareTo(b.dueDate ?? DateTime(2100));
      });
    final done = all.where((t) => t.isCompleted).length;
    final grouped = <TodoCategory, List<SensorTodoItem>>{};
    for (final t in items) {
      grouped.putIfAbsent(t.category, () => []).add(t);
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        GlassCard(
          child: Row(children: [
            ArcGauge(
              value: all.isEmpty ? 0 : done / all.length,
              color: context.colors.primary,
              size: 64,
              stroke: 7,
              center: Text('$done/${all.length}', style: context.text.labelMedium?.copyWith(fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 14),
            Expanded(child: Text(S.todoIntro, style: context.text.bodySmall)),
          ]),
        ),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(
            child: SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: false, label: Text('${S.pending} (${all.length - done})')),
                ButtonSegment(value: true, label: Text('${S.completed} ($done)')),
              ],
              selected: {_showCompleted},
              onSelectionChanged: (s) => setState(() => _showCompleted = s.first),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filledTonal(
            key: const Key('add_todo'),
            tooltip: S.addTask,
            onPressed: () => showTodoEditor(context, widget.aquarium.id),
            icon: const Icon(Icons.add),
          ),
        ]),
        if (items.isEmpty) const Padding(padding: EdgeInsets.only(top: 24), child: EmptyState(icon: Icons.task_alt, message: S.noTasks)),
        for (final e in grouped.entries) ...[
          SectionHeader(e.key.pl, icon: _categoryIcon(e.key)),
          for (final t in e.value) ...[
            _TodoTile(item: t),
            const SizedBox(height: 8),
          ],
        ],
      ],
    );
  }
}

IconData _categoryIcon(TodoCategory c) => switch (c) {
      TodoCategory.recommendedHardware => Icons.shopping_cart_outlined,
      TodoCategory.installation => Icons.handyman_outlined,
      TodoCategory.calibration => Icons.tune,
      TodoCategory.maintenance => Icons.build_circle_outlined,
      TodoCategory.pairing => Icons.bluetooth_connected,
    };

class _TodoTile extends ConsumerWidget {
  const _TodoTile({required this.item});
  final SensorTodoItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(clockProvider)();
    final t = item;
    final pColor = switch (t.priority) {
      TodoPriority.high => context.status.critical,
      TodoPriority.medium => context.status.warning,
      TodoPriority.low => context.status.unknown,
    };
    final overdue = !t.isCompleted && t.dueDate != null && t.dueDate!.isBefore(now);
    return GlassCard(
      key: Key('todo_${t.id}'),
      padding: const EdgeInsets.fromLTRB(4, 8, 12, 10),
      onTap: () => showTodoEditor(context, t.aquariumId, existing: t),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Checkbox(
            value: t.isCompleted,
            onChanged: (v) => ref.read(waterSensorActionsProvider).saveTodo(t.copyWith(isCompleted: v ?? false)),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Text(
                  t.titlePl,
                  style: context.text.titleSmall?.copyWith(
                    decoration: t.isCompleted ? TextDecoration.lineThrough : null,
                    color: t.isCompleted ? context.colors.onSurfaceVariant : null,
                  ),
                ),
                if (t.descriptionPl.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(t.descriptionPl, style: context.text.bodySmall, maxLines: 3, overflow: TextOverflow.ellipsis),
                  ),
                const SizedBox(height: 6),
                Wrap(spacing: 6, runSpacing: 4, children: [
                  StatusBadge(label: t.priority.pl, color: pColor, dense: true),
                  if (t.dueDate != null)
                    StatusBadge(
                      label: S.inDays(t.dueDate!, now),
                      color: overdue ? context.status.critical : context.colors.onSurfaceVariant,
                      icon: Icons.event,
                      dense: true,
                    ),
                  if (t.estimatedCostPln != null)
                    StatusBadge(label: t.estimatedCostPln!, color: context.colors.secondary, icon: Icons.payments_outlined, dense: true),
                ]),
                if (t.diyEsp32TipPl != null && !t.isCompleted)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Icon(Icons.memory, size: 14, color: context.colors.primary),
                      const SizedBox(width: 4),
                      Expanded(child: Text(t.diyEsp32TipPl!, style: context.text.labelSmall)),
                    ]),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Add or edit a to-do item.
Future<void> showTodoEditor(BuildContext context, String aquariumId, {SensorTodoItem? existing}) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _TodoEditor(aquariumId: aquariumId, existing: existing),
    );

class _TodoEditor extends ConsumerStatefulWidget {
  const _TodoEditor({required this.aquariumId, this.existing});
  final String aquariumId;
  final SensorTodoItem? existing;

  @override
  ConsumerState<_TodoEditor> createState() => _TodoEditorState();
}

class _TodoEditorState extends ConsumerState<_TodoEditor> {
  late final _title = TextEditingController(text: widget.existing?.titlePl ?? '');
  late final _desc = TextEditingController(text: widget.existing?.descriptionPl ?? '');
  late TodoCategory _category = widget.existing?.category ?? TodoCategory.maintenance;
  late TodoPriority _priority = widget.existing?.priority ?? TodoPriority.medium;
  late DateTime? _due = widget.existing?.dueDate;

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_title.text.trim().isEmpty) {
      showSnack(context, S.fieldRequired);
      return;
    }
    final e = widget.existing;
    final item = SensorTodoItem(
      id: e?.id ?? ref.read(idGeneratorProvider)(),
      aquariumId: widget.aquariumId,
      titlePl: _title.text.trim(),
      descriptionPl: _desc.text.trim(),
      category: _category,
      priority: _priority,
      isCompleted: e?.isCompleted ?? false,
      dueDate: _due,
      linkedSensorId: e?.linkedSensorId,
      estimatedCostPln: e?.estimatedCostPln,
      diyEsp32TipPl: e?.diyEsp32TipPl,
    );
    await ref.read(waterSensorActionsProvider).saveTodo(item);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final now = ref.read(clockProvider)();
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.existing == null ? S.addTask : S.editTask, style: context.text.titleLarge),
            const SizedBox(height: 14),
            TextField(
              key: const Key('todo_title'),
              controller: _title,
              decoration: const InputDecoration(labelText: S.taskTitle, border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _desc,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(labelText: S.taskDescription, border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<TodoCategory>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: S.category, border: OutlineInputBorder()),
              items: [for (final c in TodoCategory.values) DropdownMenuItem(value: c, child: Text(c.pl))],
              onChanged: (v) => setState(() => _category = v ?? _category),
            ),
            const SizedBox(height: 10),
            Text(S.priority, style: context.text.labelLarge),
            const SizedBox(height: 6),
            SegmentedButton<TodoPriority>(
              showSelectedIcon: false,
              segments: [for (final p in TodoPriority.values) ButtonSegment(value: p, label: Text(p.pl))],
              selected: {_priority},
              onSelectionChanged: (s) => setState(() => _priority = s.first),
            ),
            const SizedBox(height: 10),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event),
              title: const Text(S.dueDate),
              subtitle: Text(_due == null ? S.noDueDate : S.date(_due!)),
              trailing: _due == null
                  ? null
                  : IconButton(icon: const Icon(Icons.clear), onPressed: () => setState(() => _due = null)),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _due ?? now.add(const Duration(days: 7)),
                  firstDate: now.subtract(const Duration(days: 365)),
                  lastDate: now.add(const Duration(days: 730)),
                );
                if (picked != null) setState(() => _due = picked);
              },
            ),
            if (widget.existing?.estimatedCostPln != null)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.payments_outlined),
                title: const Text(S.estimatedCost),
                subtitle: Text(widget.existing!.estimatedCostPln!),
              ),
            if (widget.existing?.diyEsp32TipPl != null)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.memory),
                title: const Text(S.diyTip),
                subtitle: Text(widget.existing!.diyEsp32TipPl!),
              ),
            const SizedBox(height: 12),
            Row(children: [
              if (widget.existing != null)
                TextButton.icon(
                  onPressed: () async {
                    await ref.read(waterSensorActionsProvider).deleteTodo(widget.existing!);
                    if (context.mounted) Navigator.pop(context);
                  },
                  icon: Icon(Icons.delete_outline, color: context.status.critical),
                  label: Text(S.delete, style: TextStyle(color: context.status.critical)),
                ),
              const Spacer(),
              FilledButton.icon(
                key: const Key('todo_save'),
                onPressed: _save,
                icon: const Icon(Icons.save),
                label: const Text(S.save),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/domain/models.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

const _uuid = Uuid();

/// Feature 9B: Interactive Sensor To-Do & Hardware Checklist
/// Grouped by category with PLN cost estimates and DIY ESP32 / Home Assistant tips.
class SensorTodoPanel extends ConsumerStatefulWidget {
  const SensorTodoPanel({super.key, required this.bundle});

  final TankBundle bundle;

  @override
  ConsumerState<SensorTodoPanel> createState() => _SensorTodoPanelState();
}

class _SensorTodoPanelState extends ConsumerState<SensorTodoPanel> {
  bool _showCompleted = true;

  @override
  Widget build(BuildContext context) {
    final allTodos = widget.bundle.sensorTodos;
    final pendingCount = allTodos.where((t) => !t.isCompleted).length;
    final visible = _showCompleted
        ? allTodos
        : allTodos.where((t) => !t.isCompleted).toList();

    final grouped = <SensorTodoCategory, List<SensorTodoItem>>{};
    for (final item in visible) {
      grouped.putIfAbsent(item.category, () => []).add(item);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SizedBox(
              width: 44,
              height: 44,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: allTodos.isEmpty
                        ? 1
                        : (allTodos.length - pendingCount) / allTodos.length,
                    strokeWidth: 4,
                    color: AppColors.healthy,
                    backgroundColor: AppColors.healthy.withValues(alpha: 0.15),
                  ),
                  Center(
                    child: Text(
                      '${allTodos.length - pendingCount}/${allTodos.length}',
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Zadania', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                  Text('$pendingCount do zrobienia', style: Theme.of(context).textTheme.labelSmall),
                ],
              ),
            ),
            IconButton(
              tooltip: _showCompleted ? 'Ukryj ukończone' : 'Pokaż ukończone',
              isSelected: _showCompleted,
              onPressed: () => setState(() => _showCompleted = !_showCompleted),
              icon: const Icon(Icons.visibility_off_outlined),
              selectedIcon: const Icon(Icons.visibility_rounded),
            ),
            FilledButton.tonalIcon(
              style: FilledButton.styleFrom(visualDensity: VisualDensity.compact),
              onPressed: () => _showAddTodoDialog(context),
              icon: const Icon(Icons.add_task_rounded, size: 16),
              label: const Text('Zadanie'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (visible.isEmpty)
          const GlassCard(
            child: Text('Wszystkie zadania sensorowe są ukończone!'),
          )
        else
          ...grouped.entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.sensorTodoCategoryLabel(entry.key),
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppColors.primaryTeal,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 8),
                  ...entry.value.map((todo) {
                    final prioColor = switch (todo.priority) {
                      TodoPriority.high => AppColors.critical,
                      TodoPriority.medium => AppColors.warning,
                      TodoPriority.low => AppColors.secondaryCyan,
                    };

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: GlassCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Checkbox(
                              value: todo.isCompleted,
                              onChanged: (_) => ref
                                  .read(appActionsProvider)
                                  .toggleSensorTodo(todo),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          todo.titlePl,
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            decoration: todo.isCompleted
                                                ? TextDecoration.lineThrough
                                                : null,
                                          ),
                                        ),
                                      ),
                                      StatusBadge(
                                        label: AppStrings.priorityLabel(
                                          todo.priority,
                                        ),
                                        color: prioColor,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    todo.descriptionPl,
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                  if (todo.dueDate != null &&
                                      !todo.isCompleted) ...[
                                    const SizedBox(height: 6),
                                    Builder(
                                      builder: (_) {
                                        final days = todo.dueDate!
                                            .difference(DateTime.now())
                                            .inDays;
                                        final overdue =
                                            todo.dueDate!.isBefore(DateTime.now());
                                        return StatusBadge(
                                          label: overdue
                                              ? 'Po terminie (${days.abs()} dni)!'
                                              : (days == 0
                                                  ? 'Termin: dzisiaj'
                                                  : 'Termin za $days dni'),
                                          color: overdue
                                              ? AppColors.critical
                                              : AppColors.warning,
                                          icon: Icons.schedule_rounded,
                                        );
                                      },
                                    ),
                                  ],
                                  if (todo.estimatedCostPln != null) ...[
                                    const SizedBox(height: 6),
                                    StatusBadge(
                                      label:
                                          'Orientacyjny koszt: ${todo.estimatedCostPln}',
                                      color: AppColors.secondaryCyan,
                                      icon: Icons.payments_outlined,
                                    ),
                                  ],
                                  if (todo.diyEsp32TipPl != null) ...[
                                    const SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryTeal
                                            .withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Icon(
                                            Icons.memory_rounded,
                                            size: 14,
                                            color: AppColors.primaryTeal,
                                          ),
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              todo.diyEsp32TipPl!,
                                              style:
                                                  const TextStyle(fontSize: 11.5),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Usuń zadanie',
                              icon: const Icon(Icons.delete_outline_rounded,
                                  size: 18),
                              onPressed: () => ref
                                  .read(appActionsProvider)
                                  .deleteSensorTodo(todo.id),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            );
          }),
      ],
    );
  }

  Future<void> _showAddTodoDialog(BuildContext context) async {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final costCtrl = TextEditingController();
    var category = SensorTodoCategory.maintenance;
    var priority = TodoPriority.medium;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Nowe zadanie na To-Do sensorów'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Tytuł zadania (np. Wyczyść czujnik ATO)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Opis / wskazówki'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<SensorTodoCategory>(
                  initialValue: category,
                  decoration: const InputDecoration(labelText: 'Kategoria'),
                  items: SensorTodoCategory.values
                      .map(
                        (c) => DropdownMenuItem(
                          value: c,
                          child: Text(AppStrings.sensorTodoCategoryLabel(c)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => category = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<TodoPriority>(
                  initialValue: priority,
                  decoration: const InputDecoration(labelText: 'Priorytet'),
                  items: TodoPriority.values
                      .map(
                        (p) => DropdownMenuItem(
                          value: p,
                          child: Text(AppStrings.priorityLabel(p)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => priority = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: costCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Szacowany koszt w zł (opcjonalnie)',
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
              child: const Text(AppStrings.add),
            ),
          ],
        ),
      ),
    );

    if (saved != true || titleCtrl.text.trim().isEmpty) return;
    await ref.read(appActionsProvider).addSensorTodo(
          SensorTodoItem(
            id: 'todo_${_uuid.v4()}',
            aquariumId: widget.bundle.aquarium.id,
            titlePl: titleCtrl.text.trim(),
            descriptionPl: descCtrl.text.trim().isEmpty
                ? 'Zadanie dodane ręcznie przez akwarystę.'
                : descCtrl.text.trim(),
            category: category,
            priority: priority,
            estimatedCostPln:
                costCtrl.text.trim().isEmpty ? null : costCtrl.text.trim(),
          ),
        );
  }
}

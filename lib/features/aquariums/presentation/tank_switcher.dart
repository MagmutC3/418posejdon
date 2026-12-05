import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';

/// Active aquarium pill in the top bar; opens the quick multi-tank selector.
class TankSwitcherPill extends ConsumerWidget {
  const TankSwitcherPill({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = ref.watch(selectedAquariumProvider);
    final score = a == null ? null : ref.watch(healthScoreProvider(a.id));
    return Align(
      alignment: Alignment.centerLeft,
      child: Material(
        color: context.status.surface2,
        shape: StadiumBorder(side: BorderSide(color: context.status.border)),
        child: InkWell(
          key: const Key('tank_switcher'),
          customBorder: const StadiumBorder(),
          onTap: () => showTankSelector(context),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                StatusDot(score == null ? context.status.unknown : context.status.forScore(score.total)),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    a?.name ?? S.selectTank,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.expand_more, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> showTankSelector(BuildContext context) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => const _TankSelectorSheet(),
    );

class _TankSelectorSheet extends ConsumerWidget {
  const _TankSelectorSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tanks = ref.watch(aquariumsProvider).value ?? const <Aquarium>[];
    final selected = ref.watch(selectedAquariumProvider)?.id;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(S.selectTank, style: context.text.titleLarge),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.5),
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final a in tanks)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _TankRow(aquarium: a, selected: a.id == selected),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      context.go(Routes.tanks);
                    },
                    icon: const Icon(Icons.grid_view),
                    label: const Text(S.allTanks),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      context.push(Routes.newTank);
                    },
                    icon: const Icon(Icons.add),
                    label: const Text(S.addTank),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TankRow extends ConsumerWidget {
  const _TankRow({required this.aquarium, required this.selected});
  final Aquarium aquarium;
  final bool selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final score = ref.watch(healthScoreProvider(aquarium.id));
    final alerts = ref.watch(activeAlertsForTankProvider(aquarium.id)).length;
    return GlassCard(
      key: Key('tank_row_${aquarium.id}'),
      padding: const EdgeInsets.all(12),
      borderColor: selected ? context.colors.primary : null,
      onTap: () {
        ref.read(selectedAquariumIdProvider.notifier).select(aquarium.id);
        Navigator.pop(context);
      },
      child: Row(
        children: [
          ArcGauge(
            value: (score?.total ?? 0) / 100,
            color: score == null ? context.status.unknown : context.status.forScore(score.total),
            size: 44,
            stroke: 5,
            center: Text('${score?.total ?? '–'}', style: context.text.labelMedium?.copyWith(fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(aquarium.name, style: context.text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                Text('${aquarium.tankType.pl} • ${aquarium.volumeLiters.round()} l',
                    style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
              ],
            ),
          ),
          if (alerts > 0) StatusBadge(label: S.alertsCount(alerts), color: AquaColors.warning, dense: true),
          if (selected) ...[const SizedBox(width: 6), Icon(Icons.check_circle, color: context.colors.primary)],
        ],
      ),
    );
  }
}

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
import 'journal_sheets.dart';

/// "Dziennik i kontekst": tank profile, quick logs and the event timeline the
/// AI advisor uses for correlation.
class JournalView extends ConsumerWidget {
  const JournalView({super.key, required this.aquarium});
  final Aquarium aquarium;

  static const _quick = [
    ContextCategory.waterChange,
    ContextCategory.feedingChange,
    ContextCategory.medication,
    ContextCategory.fertilization,
    ContextCategory.equipmentChange,
    ContextCategory.powerOutage,
    ContextCategory.manualObservation,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logs = ref.watch(contextLogsProvider(aquarium.id)).value ?? const <UserContextLog>[];
    final sorted = [...logs]..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    final now = ref.watch(clockProvider)();
    final a = aquarium;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        SectionHeader(
          S.tankProfile,
          icon: Icons.info_outline,
          trailing: TextButton.icon(
            onPressed: () => context.push(Routes.editTank(a.id)),
            icon: const Icon(Icons.edit, size: 18),
            label: const Text(S.edit),
          ),
        ),
        GlassCard(
          child: Column(children: [
            _ProfileRow(S.tankType, a.tankType.pl),
            _ProfileRow(S.volumeNet, S.litersFmt(a.volumeLiters)),
            _ProfileRow(S.dimensions, '${a.lengthCm.round()} × ${a.widthCm.round()} × ${a.heightCm.round()}'),
            _ProfileRow(S.setupDate, '${S.date(a.setupDate)} (${S.ago(a.setupDate, now)})'),
            _ProfileRow(S.cycling, a.cyclingStatus.pl),
            _ProfileRow(S.filter, a.filterDescription),
            _ProfileRow(S.heater, '${a.heaterWattage} W'),
            _ProfileRow(S.co2, a.co2Enabled ? S.yes : S.no),
            _ProfileRow(S.lighting, '${a.lightingHoursPerDay.toStringAsFixed(a.lightingHoursPerDay % 1 == 0 ? 0 : 1)} h'),
            _ProfileRow(S.substrate, a.substrateType),
            _ProfileRow(S.plants, a.plantDensity.pl),
            _ProfileRow(S.waterSource, a.waterSource.pl),
            _ProfileRow(S.feeding, a.feedingSchedule),
          ]),
        ),
        const SectionHeader(S.quickLog, icon: Icons.bolt),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final c in _quick)
              ActionChip(
                key: Key('quicklog_${c.name}'),
                avatar: Icon(contextCategoryIcon(c), size: 18),
                label: Text(c.pl),
                onPressed: () => showQuickLogSheet(context, a, c),
              ),
          ],
        ),
        SectionHeader('${S.timeline} (${sorted.length})', icon: Icons.timeline),
        if (sorted.isEmpty) const GlassCard(child: Text(S.noLogs)),
        for (var i = 0; i < sorted.length; i++)
          _TimelineEntry(log: sorted[i], now: now, isLast: i == sorted.length - 1),
      ],
    );
  }
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(
          width: 130,
          child: Text(label, style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
        ),
        Expanded(child: Text(value.isEmpty ? '—' : value, style: context.text.bodyMedium)),
      ]),
    );
  }
}

class _TimelineEntry extends ConsumerWidget {
  const _TimelineEntry({required this.log, required this.now, required this.isLast});
  final UserContextLog log;
  final DateTime now;
  final bool isLast;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ai = log.category == ContextCategory.aiFollowupAnswer;
    final color = ai ? context.status.aiActive : context.colors.primary;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 36,
            child: Column(children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: color.withValues(alpha: 0.15),
                child: Icon(contextCategoryIcon(log.category), size: 15, color: color),
              ),
              if (!isLast) Expanded(child: Container(width: 2, color: context.status.border)),
            ]),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Expanded(child: Text(log.titlePl, style: context.text.titleSmall)),
                    SizedBox(
                      height: 28,
                      width: 28,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        iconSize: 18,
                        tooltip: S.delete,
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () async {
                          final ok = await confirmDialog(
                            context,
                            title: S.deleteLog,
                            message: S.deleteLogConfirm,
                            confirmLabel: S.delete,
                            destructive: true,
                          );
                          if (ok) await ref.read(contextActionsProvider).deleteLog(log);
                        },
                      ),
                    ),
                  ]),
                  Text('${log.category.pl} • ${S.dateTime(log.timestamp)} (${S.ago(log.timestamp, now)})',
                      style: context.text.labelSmall?.copyWith(color: context.colors.onSurfaceVariant)),
                  if (log.detailsPl.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(log.detailsPl, style: context.text.bodySmall),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

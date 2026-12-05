import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/domain/models.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

const _uuid = Uuid();

/// Feature 10: Tank Profile Context & Quick Event Logger ("Dziennik kontekstu").
class ContextJournalPanel extends ConsumerWidget {
  const ContextJournalPanel({super.key, required this.bundle});

  final TankBundle bundle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tank = bundle.aquarium;
    final logs = bundle.contextLogs;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tank Profile Summary
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.info_outline_rounded,
                      size: 18, color: AppColors.primaryTeal),
                  SizedBox(width: 8),
                  Text(
                    'Profil biologiczny zbiornika (Kontekst AI)',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _profileRow('Typ zbiornika', AppStrings.tankTypeLabel(tank.tankType)),
              _profileRow(
                  'Cykl azotowy', AppStrings.cyclingStatusLabel(tank.cyclingStatus)),
              _profileRow('Wymiary / Litraż',
                  '${tank.lengthCm.round()}×${tank.widthCm.round()}×${tank.heightCm.round()} cm (${tank.volumeLiters.round()} L)'),
              _profileRow('Filtracja', tank.filterDescription),
              _profileRow('Źródło wody', AppStrings.waterSourceLabel(tank.waterSource)),
              _profileRow('Rośliny / CO₂',
                  '${AppStrings.plantDensityLabel(tank.plantDensity)} • CO₂: ${tank.co2Enabled ? "Włączone" : "Brak"}'),
              _profileRow('Karmienie', tank.feedingSchedule),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // 1-Tap Quick Event Logger Chips
        const SectionHeader(title: 'Szybkie logowanie zdarzeń (1 kliknięcie)'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _quickChip(
              context,
              ref,
              ContextCategory.waterChange,
              Icons.water_drop_outlined,
              'Podmiana wody',
            ),
            _quickChip(
              context,
              ref,
              ContextCategory.newInhabitant,
              Icons.pets_outlined,
              'Nowe ryby / rośliny',
            ),
            _quickChip(
              context,
              ref,
              ContextCategory.medication,
              Icons.medical_services_outlined,
              'Podano lek / nawóz',
            ),
            _quickChip(
              context,
              ref,
              ContextCategory.feedingChange,
              Icons.restaurant_outlined,
              'Zmiana karmienia',
            ),
            _quickChip(
              context,
              ref,
              ContextCategory.equipmentChange,
              Icons.build_outlined,
              'Czyszczenie filtra',
            ),
            _quickChip(
              context,
              ref,
              ContextCategory.powerOutage,
              Icons.power_off_outlined,
              'Przerwa w prądzie',
            ),
            _quickChip(
              context,
              ref,
              ContextCategory.manualObservation,
              Icons.note_add_outlined,
              'Własna obserwacja',
            ),
          ],
        ),
        const SizedBox(height: 16),

        // History Timeline
        SectionHeader(title: 'Dziennik zdarzeń (${logs.length})'),
        const SizedBox(height: 8),
        if (logs.isEmpty)
          const GlassCard(
            child: Text('Brak wpisów w dzienniku dla tego akwarium.'),
          )
        else
          ...logs.map((log) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        StatusBadge(
                          label: AppStrings.contextCategoryLabel(log.category),
                          color: AppColors.secondaryCyan,
                        ),
                        const Spacer(),
                        Text(
                          formatTimeAgoPl(log.timestamp),
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      log.titlePl,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    if (log.detailsPl.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        log.detailsPl,
                        style: Theme.of(context).textTheme.bodySmall,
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

  Widget _profileRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 118,
            child: Text(
              '$label:',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _quickChip(
    BuildContext context,
    WidgetRef ref,
    ContextCategory category,
    IconData icon,
    String label,
  ) {
    return ActionChip(
      avatar: Icon(icon, size: 16, color: AppColors.primaryTeal),
      label: Text(label),
      onPressed: () => _openLogDialog(context, ref, category, label),
    );
  }

  Future<void> _openLogDialog(
    BuildContext context,
    WidgetRef ref,
    ContextCategory category,
    String defaultTitle,
  ) async {
    final titleCtrl = TextEditingController(text: defaultTitle);
    final detailsCtrl = TextEditingController();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Dodaj wpis: $defaultTitle'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Tytuł zdarzenia'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: detailsCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Szczegóły (np. litry, preparat, zachowanie ryb)',
              ),
            ),
          ],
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
    );

    if (saved != true || titleCtrl.text.trim().isEmpty) return;
    await ref.read(appActionsProvider).addContextLog(
          UserContextLog(
            id: 'ctx_${_uuid.v4()}',
            aquariumId: bundle.aquarium.id,
            timestamp: DateTime.now(),
            category: category,
            titlePl: titleCtrl.text.trim(),
            detailsPl: detailsCtrl.text.trim(),
          ),
        );
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Zapisano zdarzenie w dzienniku kontekstu AI.'),
        ),
      );
    }
  }
}

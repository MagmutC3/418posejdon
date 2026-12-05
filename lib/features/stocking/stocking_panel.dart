import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/domain/models.dart';
import '../../core/domain/stocking_calculator.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';
import 'fish_names_sheet.dart';

/// Feature 7: Suggested Aquarium Stocking, Bioload & Swimming Zone Analyzer,
/// Compatibility Checker, and Interactive "Symulator przed zakupem" (What-If Planner).
class StockingPanel extends ConsumerStatefulWidget {
  const StockingPanel({super.key, required this.bundle});

  final TankBundle bundle;

  @override
  ConsumerState<StockingPanel> createState() => _StockingPanelState();
}

class _StockingPanelState extends ConsumerState<StockingPanel> {
  FishSpecies? _whatIfSpecies;
  int _whatIfQty = 6;

  @override
  Widget build(BuildContext context) {
    final catalog = ref.watch(speciesCatalogProvider).asData?.value ?? const [];
    final speciesById = ref.watch(speciesMapProvider);
    final report = widget.bundle.stockingReport;

    final bioloadColor = report.bioloadPct > 95
        ? AppColors.critical
        : (report.bioloadPct > 80 ? AppColors.warning : AppColors.healthy);

    final suggestions = StockingCalculator.suggestCompatibleSpecies(
      aquarium: widget.bundle.aquarium,
      currentInhabitants: widget.bundle.inhabitants,
      catalog: catalog,
      latestWater: widget.bundle.latestWater,
    );

    // Compute What-If Preview if a species is selected
    StockingReport? whatIfReport;
    if (_whatIfSpecies != null) {
      final simulated = [
        ...widget.bundle.inhabitants,
        TankInhabitant(
          id: 'whatif_preview',
          aquariumId: widget.bundle.aquarium.id,
          speciesId: _whatIfSpecies!.id,
          quantity: _whatIfQty,
          addedAt: DateTime.now(),
          discoverySource: DiscoverySource.manual,
          healthState: InhabitantHealthState.healthy,
        ),
      ];
      whatIfReport = StockingCalculator.evaluate(
        aquarium: widget.bundle.aquarium,
        inhabitants: simulated,
        speciesById: speciesById,
        latestWater: widget.bundle.latestWater,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Bioload & Swimming Zone Balance Card
        GlassCard(
          child: Row(
            children: [
              ArcScoreGauge(
                value: report.bioloadPct.clamp(0, 100),
                maxValue: 100,
                color: bioloadColor,
                centerLabel: '${report.bioloadPct.toStringAsFixed(0)}%',
                subLabel: 'Obciąż.',
                size: 96,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Obciążenie biologiczne i strefy',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                    ),
                    const SizedBox(height: 8),
                    _zoneBar('Góra', report.zones.topCount, report.zones.total,
                        AppColors.secondaryCyan),
                    const SizedBox(height: 4),
                    _zoneBar('Środek', report.zones.middleCount,
                        report.zones.total, AppColors.primaryTeal),
                    const SizedBox(height: 4),
                    _zoneBar('Dół', report.zones.bottomCount,
                        report.zones.total, const Color(0xFFA78BFA)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),

        // Compatibility Warnings
        if (report.warnings.isNotEmpty) ...[
          ...report.warnings.map(
            (w) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                borderColor: severityColor(w.severity).withValues(alpha: 0.7),
                padding: const EdgeInsets.all(11),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      size: 18,
                      color: severityColor(w.severity),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            w.titlePl,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            w.detailPl,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],

        // 2. Current Inhabitants List
        const SizedBox(height: 6),
        SectionHeader(
          title: 'Obecna obsada akwarium (${report.totalAnimals} szt.)',
        ),
        const SizedBox(height: 8),
        if (widget.bundle.inhabitants.isEmpty)
          const GlassCard(
            child: Text(
              'Brak mieszkańców w zbiorniku — wybierz gatunki z poniższych propozycji lub zeskanuj kamerą.',
            ),
          )
        else
          ...widget.bundle.inhabitants.map((inh) {
            final sp = speciesById[inh.speciesId];
            if (sp == null) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  sp.polishName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              if (inh.discoverySource ==
                                  DiscoverySource.videoAutoDetected) ...[
                                const SizedBox(width: 6),
                                const StatusBadge(
                                  label: 'Auto-ID',
                                  color: AppColors.secondaryCyan,
                                ),
                              ],
                            ],
                          ),
                          Text(
                            '${sp.scientificName} • ${AppStrings.swimmingZoneLabel(sp.swimmingZone)}',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                          if (inh.fishNames.any((n) => n.trim().isNotEmpty))
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Wrap(
                                spacing: 4,
                                runSpacing: 4,
                                children: [
                                  for (var i = 0; i < inh.quantity; i++)
                                    if (inh.nameAt(i) != null)
                                      StatusBadge(
                                        label: inh.nameAt(i)!,
                                        color: AppColors.secondaryCyan,
                                      ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    IconButton(
                      key: Key('name_fish_${inh.id}'),
                      tooltip: 'Nadaj imiona',
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.badge_outlined),
                      onPressed: () => showFishNamesSheet(
                        context,
                        inhabitant: inh,
                        speciesNamePl: sp.polishName,
                      ),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: () => ref
                          .read(appActionsProvider)
                          .setInhabitantQuantity(inh, inh.quantity - 1),
                    ),
                    Text(
                      '${inh.quantity}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: () => ref
                          .read(appActionsProvider)
                          .setInhabitantQuantity(inh, inh.quantity + 1),
                    ),
                  ],
                ),
              ),
            );
          }),

        // 3. What-If Pre-Purchase Simulator ("Symulator przed zakupem")
        const SizedBox(height: 14),
        GlassCard(
          borderColor: AppColors.secondaryCyan.withValues(alpha: 0.5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.calculate_outlined,
                      size: 18, color: AppColors.secondaryCyan),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Symulator przed zakupem (Sprawdź zgodność)',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<FishSpecies>(
                isExpanded: true,
                initialValue: _whatIfSpecies,
                decoration: const InputDecoration(
                  labelText: 'Wybierz gatunek z katalogu (27 gatunków)',
                ),
                items: catalog
                    .map(
                      (s) => DropdownMenuItem(
                        value: s,
                        child: Text(
                          '${s.polishName} (${s.minTankLiters.round()}L+)',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  setState(() {
                    _whatIfSpecies = v;
                    if (v != null) _whatIfQty = v.minSchoolSize;
                  });
                },
              ),
              if (_whatIfSpecies != null && whatIfReport != null) ...[
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text('Planowana liczba: $_whatIfQty szt.'),
                    Expanded(
                      child: Slider(
                        value: _whatIfQty.toDouble(),
                        min: 1,
                        max: 20,
                        divisions: 19,
                        onChanged: (v) =>
                            setState(() => _whatIfQty = v.round()),
                      ),
                    ),
                  ],
                ),
                Text(
                  'Nowe obciążenie biologiczne: ${whatIfReport.bioloadPct.toStringAsFixed(0)}% '
                  '(zmiana +${(whatIfReport.bioloadPct - report.bioloadPct).toStringAsFixed(1)}%)',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: whatIfReport.hasCriticalConflict
                        ? AppColors.critical
                        : AppColors.primaryTeal,
                  ),
                ),
                if (whatIfReport.warnings.length > report.warnings.length) ...[
                  const SizedBox(height: 6),
                  ...whatIfReport.warnings
                      .skip(report.warnings.length)
                      .map(
                        (w) => Text(
                          '⚠ ${w.titlePl}: ${w.detailPl}',
                          style: TextStyle(
                            fontSize: 12,
                            color: severityColor(w.severity),
                          ),
                        ),
                      ),
                ] else ...[
                  const SizedBox(height: 4),
                  const Text(
                    '✓ Brak konfliktów — gatunek bezpieczny dla tego zbiornika!',
                    style: TextStyle(
                      color: AppColors.healthy,
                      fontWeight: FontWeight.w600,
                      fontSize: 12.5,
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () async {
                      final sp = _whatIfSpecies!;
                      await ref
                          .read(appActionsProvider)
                          .addOrUpdateInhabitant(
                            aquariumId: widget.bundle.aquarium.id,
                            speciesId: sp.id,
                            quantity: _whatIfQty,
                          );
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Dodano ${sp.polishName} ($_whatIfQty szt.) do obsady.',
                            ),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Dodaj do obsady'),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),

        // 4. Smart Recommendations ("Sugerowane dla tego zbiornika")
        SectionHeader(
          title: 'Sugerowane dla tego zbiornika (${suggestions.length})',
        ),
        const SizedBox(height: 8),
        if (suggestions.isEmpty)
          const GlassCard(
            child: Text(
              'Brak dodatkowych rekomendacji (zbiornik ma pełne obciążenie lub specyficzne wymagania).',
            ),
          )
        else
          ...suggestions.take(6).map((match) {
            final sp = match.species;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                sp.polishName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                '${sp.scientificName} • ${AppStrings.swimmingZoneLabel(sp.swimmingZone)}',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                        StatusBadge(
                          label: 'Dopasowanie ${match.fitScore}%',
                          color: AppColors.healthy,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Dlaczego pasuje: ${match.whyFitsPl}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.primaryTeal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      sp.compatibilityNotesPl,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        StatusBadge(
                          label:
                              'Zalecana grupa: ${match.recommendedQuantity} szt.',
                          color: AppColors.secondaryCyan,
                        ),
                        StatusBadge(
                          label:
                              '+${match.projectedBioloadIncreasePct.toStringAsFixed(0)}% obciąż.',
                          color: AppColors.warning,
                        ),
                        FilledButton.tonal(
                          style: FilledButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                          ),
                          onPressed: () async {
                            await ref
                                .read(appActionsProvider)
                                .addOrUpdateInhabitant(
                                  aquariumId: widget.bundle.aquarium.id,
                                  speciesId: sp.id,
                                  quantity: match.recommendedQuantity,
                                );
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Dodano ${sp.polishName} (${match.recommendedQuantity} szt.) do zbiornika!',
                                  ),
                                ),
                              );
                            }
                          },
                          child: const Text('Dodaj'),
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

  Widget _zoneBar(String label, int count, int total, Color color) {
    final pct = total == 0 ? 0.0 : (count / total).clamp(0.0, 1.0);
    return Row(
      children: [
        SizedBox(
          width: 48,
          child: Text(label, style: const TextStyle(fontSize: 11.5)),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 7,
              backgroundColor: color.withValues(alpha: 0.14),
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 28,
          child: Text(
            '$count',
            textAlign: TextAlign.end,
            style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

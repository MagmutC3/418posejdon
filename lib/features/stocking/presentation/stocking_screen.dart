import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../advisor/presentation/recommendation_detail_screen.dart';
import '../../aquariums/application/tank_actions.dart';
import '../../context_journal/presentation/journal_view.dart';
import '../../video_monitoring/presentation/aquarium_painters.dart';
import '../domain/stocking_engine.dart';

/// "Obsada i Doradca": AI advisor, suggested stocking, context journal.
class StockingScreen extends ConsumerStatefulWidget {
  const StockingScreen({super.key, this.segment});
  final int? segment;

  @override
  ConsumerState<StockingScreen> createState() => _StockingScreenState();
}

class _StockingScreenState extends ConsumerState<StockingScreen> {
  int _seg = 0;

  @override
  void initState() {
    super.initState();
    _seg = (widget.segment ?? 0).clamp(0, 2);
  }

  @override
  void didUpdateWidget(covariant StockingScreen old) {
    super.didUpdateWidget(old);
    if (widget.segment != null && widget.segment != old.segment) _seg = widget.segment!.clamp(0, 2);
  }

  @override
  Widget build(BuildContext context) {
    final a = ref.watch(selectedAquariumProvider);
    if (a == null) return const EmptyState(icon: Icons.set_meal_outlined, message: S.noTanks);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<int>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: 0, label: Text(S.segAdvisor), icon: Icon(Icons.auto_awesome)),
                ButtonSegment(value: 1, label: Text(S.segSuggestedShort), icon: Icon(Icons.set_meal_outlined)),
                ButtonSegment(value: 2, label: Text(S.segJournalShort), icon: Icon(Icons.menu_book_outlined)),
              ],
              selected: {_seg},
              onSelectionChanged: (s) => setState(() => _seg = s.first),
            ),
          ),
        ),
        Expanded(
          child: switch (_seg) {
            0 => _AdvisorView(aquarium: a),
            1 => _SuggestedView(aquarium: a),
            _ => JournalView(aquarium: a),
          },
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Advisor

class _AdvisorView extends ConsumerStatefulWidget {
  const _AdvisorView({required this.aquarium});
  final Aquarium aquarium;

  @override
  ConsumerState<_AdvisorView> createState() => _AdvisorViewState();
}

class _AdvisorViewState extends ConsumerState<_AdvisorView> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final recs = ref.watch(recommendationsProvider(widget.aquarium.id)).value ?? const <AdvisorRecommendation>[];
    final open = recs.where((r) => r.status != RecommendationStatus.resolved).toList()
      ..sort((a, b) {
        final s = b.severity.index.compareTo(a.severity.index);
        return s != 0 ? s : b.createdAt.compareTo(a.createdAt);
      });
    final resolved = recs.where((r) => r.status == RecommendationStatus.resolved).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        GlassCard(
          color: context.status.aiActive.withValues(alpha: 0.06),
          child: Row(children: [
            Icon(Icons.psychology_outlined, color: context.status.aiActive, size: 30),
            const SizedBox(width: 12),
            Expanded(child: Text(S.advisorIntro, style: context.text.bodySmall)),
            IconButton(
              key: const Key('refresh_advisor'),
              tooltip: S.refreshAdvisor,
              onPressed: _busy
                  ? null
                  : () async {
                      setState(() => _busy = true);
                      await ref.read(analysisServiceProvider).evaluate(widget.aquarium.id, push: false);
                      if (mounted) setState(() => _busy = false);
                    },
              icon: _busy
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.refresh),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        if (open.isEmpty)
          GlassCard(
            child: Row(children: [
              Icon(Icons.verified, color: context.status.healthy),
              const SizedBox(width: 10),
              const Expanded(child: Text(S.noRecommendations)),
            ]),
          ),
        for (final r in open) ...[
          RecommendationCard(rec: r),
          const SizedBox(height: 10),
        ],
        if (resolved.isNotEmpty)
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('${S.resolvedPlans} (${resolved.length})', style: context.text.titleSmall),
            children: [
              for (final r in resolved) ...[
                RecommendationCard(rec: r),
                const SizedBox(height: 8),
              ],
            ],
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Suggested stocking

class _SuggestedView extends ConsumerWidget {
  const _SuggestedView({required this.aquarium});
  final Aquarium aquarium;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final report = ref.watch(stockingReportProvider(aquarium.id));
    final stock = ref.watch(stockProvider(aquarium.id));
    final inhabitants = ref.watch(inhabitantsProvider(aquarium.id)).value ?? const <TankInhabitant>[];
    final speciesMap = ref.watch(speciesMapProvider);
    final catalog = ref.watch(speciesCatalogProvider).value ?? const <FishSpecies>[];
    final latest = ref.watch(latestReadingProvider(aquarium.id)).value;
    if (report == null) return const Center(child: CircularProgressIndicator());
    final quarantine = aquarium.tankType == TankType.quarantine;
    final suggestions = quarantine ? const <StockingSuggestion>[] : StockingEngine.suggest(aquarium, stock, catalog, latest: latest);
    final bioColor = report.bioloadPct > 100
        ? context.status.critical
        : (report.bioloadPct > 80 ? context.status.warning : context.status.healthy);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        GlassCard(
          child: Row(children: [
            ArcGauge(
              value: (report.bioloadPct / 100).clamp(0, 1),
              color: bioColor,
              size: 104,
              center: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(S.pct(report.bioloadPct),
                    key: const Key('bioload_value'),
                    style: context.text.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: bioColor)),
                Text(S.bioloadShort, style: context.text.labelSmall),
              ]),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(S.zoneBalance, style: context.text.titleSmall),
                const SizedBox(height: 8),
                _ZoneBar(label: SwimmingZone.top.pl, value: report.zones.top),
                _ZoneBar(label: SwimmingZone.middle.pl, value: report.zones.middle),
                _ZoneBar(label: SwimmingZone.bottom.pl, value: report.zones.bottom),
                const SizedBox(height: 4),
                Text(S.individuals(report.totalIndividuals), style: context.text.labelSmall),
              ]),
            ),
          ]),
        ),
        SectionHeader(S.compatibility, icon: Icons.handshake_outlined),
        GlassCard(
          borderColor: report.issues.isEmpty ? null : context.status.forSeverity(report.worstSeverity).withValues(alpha: 0.6),
          child: report.issues.isEmpty
              ? Row(children: [
                  Icon(Icons.verified, color: context.status.healthy),
                  const SizedBox(width: 10),
                  const Expanded(child: Text(S.noIssues)),
                ])
              : Column(children: [
                  for (final i in report.issues)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Icon(
                          i.severity == Severity.critical ? Icons.error_outline : Icons.warning_amber_rounded,
                          size: 18,
                          color: context.status.forSeverity(i.severity),
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(i.messagePl, style: context.text.bodySmall)),
                      ]),
                    ),
                ]),
        ),
        SectionHeader(
          S.currentStock,
          icon: Icons.set_meal,
          trailing: TextButton.icon(
            key: const Key('open_catalog'),
            onPressed: () => showCatalogSheet(context, aquarium),
            icon: const Icon(Icons.menu_book, size: 18),
            label: const Text(S.catalog),
          ),
        ),
        if (inhabitants.isEmpty)
          const GlassCard(child: Text(S.emptyStock))
        else
          GlassCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(children: [
              for (final i in inhabitants)
                if (speciesMap[i.speciesId] case final sp?) _InhabitantRow(inhabitant: i, species: sp),
            ]),
          ),
        SectionHeader(S.suggestedForTank, icon: Icons.auto_awesome),
        if (quarantine)
          const GlassCard(child: Text(S.quarantineNoSuggestions))
        else if (suggestions.isEmpty)
          const GlassCard(child: Text(S.noSuggestions))
        else
          for (final s in suggestions) ...[
            _SuggestionCard(aquarium: aquarium, suggestion: s),
            const SizedBox(height: 10),
          ],
      ],
    );
  }
}

class _ZoneBar extends StatelessWidget {
  const _ZoneBar({required this.label, required this.value});
  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(children: [
        SizedBox(width: 74, child: Text(label, style: context.text.labelSmall, overflow: TextOverflow.ellipsis)),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value.clamp(0, 1),
              minHeight: 7,
              color: context.colors.secondary,
              backgroundColor: context.status.border,
            ),
          ),
        ),
        SizedBox(width: 40, child: Text(S.pct(value * 100), textAlign: TextAlign.end, style: context.text.labelSmall)),
      ]),
    );
  }
}

class _InhabitantRow extends ConsumerWidget {
  const _InhabitantRow({required this.inhabitant, required this.species});
  final TankInhabitant inhabitant;
  final FishSpecies species;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final i = inhabitant;
    final actions = ref.read(tankActionsProvider);
    final healthColor = switch (i.healthState) {
      HealthState.healthy => context.status.healthy,
      HealthState.watch => context.status.warning,
      HealthState.sick => context.status.critical,
      HealthState.quarantined => context.colors.secondary,
    };
    return ListTile(
      key: Key('inhabitant_${species.id}'),
      leading: CircleAvatar(radius: 16, backgroundColor: speciesColor(species.id), child: Text('${i.quantity}', style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w800))),
      title: Text(species.polishName),
      subtitle: Row(children: [
        StatusDot(healthColor, size: 7),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            [i.healthState.pl, if (i.discoverySource == DiscoverySource.videoAutoDetected) S.autoDetected].join(' • '),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ]),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        IconButton(
          visualDensity: VisualDensity.compact,
          icon: const Icon(Icons.remove_circle_outline),
          onPressed: () async {
            if (i.quantity <= 1) {
              final ok = await confirmDialog(
                context,
                title: S.removeFromStock,
                message: S.removeSpeciesConfirm(species.polishName),
                confirmLabel: S.delete,
                destructive: true,
              );
              if (ok) await actions.removeInhabitant(i);
            } else {
              await actions.updateInhabitant(i.copyWith(quantity: i.quantity - 1));
            }
          },
        ),
        IconButton(
          visualDensity: VisualDensity.compact,
          icon: const Icon(Icons.add_circle_outline),
          onPressed: () => actions.updateInhabitant(i.copyWith(quantity: i.quantity + 1)),
        ),
      ]),
      onTap: () => _editHealth(context, ref),
    );
  }

  Future<void> _editHealth(BuildContext context, WidgetRef ref) async {
    final picked = await showModalBottomSheet<HealthState>(
      context: context,
      showDragHandle: true,
      builder: (c) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(species.polishName, style: c.text.titleMedium),
          ),
          for (final h in HealthState.values)
            ListTile(
              leading: Icon(h == inhabitant.healthState ? Icons.radio_button_checked : Icons.radio_button_unchecked),
              title: Text(h.pl),
              onTap: () => Navigator.pop(c, h),
            ),
        ]),
      ),
    );
    if (picked != null && picked != inhabitant.healthState) {
      await ref.read(tankActionsProvider).updateInhabitant(inhabitant.copyWith(healthState: picked));
    }
  }
}

class _SuggestionCard extends ConsumerWidget {
  const _SuggestionCard({required this.aquarium, required this.suggestion});
  final Aquarium aquarium;
  final StockingSuggestion suggestion;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = suggestion;
    return GlassCard(
      key: Key('suggestion_${s.species.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            CircleAvatar(radius: 14, backgroundColor: speciesColor(s.species.id)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.species.polishName, style: context.text.titleSmall),
                Text(s.species.scientificName, style: context.text.bodySmall?.copyWith(fontStyle: FontStyle.italic)),
              ]),
            ),
            StatusBadge(label: S.bioloadImpact(s.bioloadImpactPct), color: context.colors.secondary, icon: Icons.scale, dense: true),
          ]),
          const SizedBox(height: 8),
          Text(s.quantityLabelPl, style: context.text.labelLarge),
          const SizedBox(height: 4),
          for (final r in s.reasonsPl.take(3))
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.check, size: 14, color: context.status.healthy),
              const SizedBox(width: 4),
              Expanded(child: Text(r, style: context.text.bodySmall)),
            ]),
          const SizedBox(height: 8),
          Row(children: [
            OutlinedButton.icon(
              onPressed: () => showWhatIfSheet(context, aquarium, s.species, initialQty: s.qtyMin),
              icon: const Icon(Icons.science_outlined, size: 18),
              label: const Text(S.whatIfShort),
            ),
            const Spacer(),
            FilledButton.icon(
              key: Key('add_suggestion_${s.species.id}'),
              onPressed: () async {
                await ref.read(tankActionsProvider).addInhabitant(aquarium.id, s.species, s.qtyMin);
                if (context.mounted) showSnack(context, S.addedToTank(s.species.polishName));
              },
              icon: const Icon(Icons.add, size: 18),
              label: const Text(S.addToStock),
            ),
          ]),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// What-if simulator & catalog

Future<void> showWhatIfSheet(BuildContext context, Aquarium aquarium, FishSpecies species, {int? initialQty}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _WhatIfSheet(aquarium: aquarium, species: species, initialQty: initialQty),
    );

class _WhatIfSheet extends ConsumerStatefulWidget {
  const _WhatIfSheet({required this.aquarium, required this.species, this.initialQty});
  final Aquarium aquarium;
  final FishSpecies species;
  final int? initialQty;

  @override
  ConsumerState<_WhatIfSheet> createState() => _WhatIfSheetState();
}

class _WhatIfSheetState extends ConsumerState<_WhatIfSheet> {
  late int _qty = widget.initialQty ?? (widget.species.isSchooling ? widget.species.minSchoolSize : 1);

  @override
  Widget build(BuildContext context) {
    final sp = widget.species;
    final stock = ref.watch(stockProvider(widget.aquarium.id));
    final r = StockingEngine.whatIf(widget.aquarium, stock, sp, _qty);
    final safe = r.isSafe;
    final c = safe ? context.status.healthy : context.status.forSeverity(r.newIssues.fold(Severity.info, (s, i) => s.max(i.severity)));
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(S.whatIf, style: context.text.titleLarge),
            Text(S.whatIfHint, style: context.text.bodySmall),
            const SizedBox(height: 14),
            Row(children: [
              CircleAvatar(radius: 16, backgroundColor: speciesColor(sp.id)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(sp.polishName, style: context.text.titleMedium),
                  Text(sp.scientificName, style: context.text.bodySmall?.copyWith(fontStyle: FontStyle.italic)),
                ]),
              ),
            ]),
            const SizedBox(height: 10),
            Wrap(spacing: 6, runSpacing: 6, children: [
              StatusBadge(label: '${sp.tempMinC.toStringAsFixed(0)}–${sp.tempMaxC.toStringAsFixed(0)}°C', color: context.colors.secondary, dense: true),
              StatusBadge(label: 'pH ${sp.phMin}–${sp.phMax}', color: context.colors.secondary, dense: true),
              StatusBadge(label: '${S.minTank} ${sp.minTankLiters} l', color: context.colors.secondary, dense: true),
              StatusBadge(label: sp.temperament.pl, color: context.colors.secondary, dense: true),
              StatusBadge(label: sp.swimmingZone.pl, color: context.colors.secondary, dense: true),
            ]),
            if (sp.compatibilityNotesPl.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(sp.compatibilityNotesPl, style: context.text.bodySmall),
            ],
            const SizedBox(height: 14),
            Row(children: [
              Text(S.quantity, style: context.text.labelLarge),
              const Spacer(),
              IconButton(onPressed: _qty > 1 ? () => setState(() => _qty--) : null, icon: const Icon(Icons.remove_circle_outline)),
              Text('$_qty', key: const Key('whatif_qty'), style: context.text.titleLarge),
              IconButton(onPressed: () => setState(() => _qty++), icon: const Icon(Icons.add_circle_outline)),
            ]),
            const SizedBox(height: 8),
            GlassCard(
              borderColor: c.withValues(alpha: 0.6),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Text(S.bioload, style: context.text.labelLarge),
                  const Spacer(),
                  Text('${S.pct(r.before.bioloadPct)} → ', style: context.text.titleSmall),
                  Text(S.pct(r.after.bioloadPct),
                      style: context.text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: r.after.bioloadPct > 100 ? context.status.critical : null,
                      )),
                ]),
                const SizedBox(height: 10),
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(safe ? Icons.verified : Icons.warning_amber_rounded, color: c, size: 18),
                  const SizedBox(width: 6),
                  Expanded(child: Text(safe ? S.whatIfSafe : S.whatIfUnsafe, key: const Key('whatif_verdict'), style: context.text.bodyMedium)),
                ]),
                for (final i in r.newIssues)
                  Padding(
                    padding: const EdgeInsets.only(left: 24, top: 4),
                    child: Text('• ${i.messagePl}', style: context.text.bodySmall),
                  ),
              ]),
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              key: const Key('whatif_add'),
              style: safe ? null : FilledButton.styleFrom(backgroundColor: context.status.warning),
              onPressed: () async {
                await ref.read(tankActionsProvider).addInhabitant(widget.aquarium.id, sp, _qty);
                if (!context.mounted) return;
                Navigator.pop(context);
                showSnack(context, S.addedToTank(sp.polishName));
              },
              icon: const Icon(Icons.add),
              label: Text(safe ? S.addToStock : S.addAnyway),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> showCatalogSheet(BuildContext context, Aquarium aquarium) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        maxChildSize: 0.95,
        builder: (c, scroll) => _CatalogSheet(aquarium: aquarium, scroll: scroll),
      ),
    );

class _CatalogSheet extends ConsumerStatefulWidget {
  const _CatalogSheet({required this.aquarium, required this.scroll});
  final Aquarium aquarium;
  final ScrollController scroll;

  @override
  ConsumerState<_CatalogSheet> createState() => _CatalogSheetState();
}

class _CatalogSheetState extends ConsumerState<_CatalogSheet> {
  String _q = '';
  SpeciesCategory? _cat;

  @override
  Widget build(BuildContext context) {
    final catalog = ref.watch(speciesCatalogProvider).value ?? const <FishSpecies>[];
    final present = ref.watch(stockProvider(widget.aquarium.id)).map((e) => e.species.id).toSet();
    final q = _q.toLowerCase();
    final list = catalog
        .where((s) => _cat == null || s.category == _cat)
        .where((s) => q.isEmpty || s.polishName.toLowerCase().contains(q) || s.scientificName.toLowerCase().contains(q))
        .toList()
      ..sort((a, b) {
        final wa = (a.waterType == WaterType.marine) == widget.aquarium.isMarine ? 0 : 1;
        final wb = (b.waterType == WaterType.marine) == widget.aquarium.isMarine ? 0 : 1;
        return wa != wb ? wa.compareTo(wb) : a.polishName.compareTo(b.polishName);
      });
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: TextField(
          key: const Key('catalog_search'),
          decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: S.searchSpecies, border: OutlineInputBorder(), isDense: true),
          onChanged: (v) => setState(() => _q = v),
        ),
      ),
      SizedBox(
        height: 40,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            ChoiceChip(label: const Text(S.filterAll), selected: _cat == null, onSelected: (_) => setState(() => _cat = null)),
            for (final c in SpeciesCategory.values) ...[
              const SizedBox(width: 6),
              ChoiceChip(label: Text(c.pl), selected: _cat == c, onSelected: (_) => setState(() => _cat = c)),
            ],
          ],
        ),
      ),
      Expanded(
        child: ListView.builder(
          controller: widget.scroll,
          itemCount: list.length,
          itemBuilder: (context, i) {
            final s = list[i];
            final inTank = present.contains(s.id);
            return ListTile(
              key: Key('catalog_${s.id}'),
              leading: CircleAvatar(radius: 14, backgroundColor: speciesColor(s.id)),
              title: Text(s.polishName),
              subtitle: Text('${s.scientificName} • ${s.category.pl} • ${s.waterType.pl}', maxLines: 1, overflow: TextOverflow.ellipsis),
              trailing: inTank
                  ? StatusBadge(label: S.inYourTank, color: context.status.healthy, dense: true)
                  : const Icon(Icons.chevron_right),
              onTap: () => showWhatIfSheet(context, widget.aquarium, s),
            );
          },
        ),
      ),
    ]);
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../context_journal/context_journal_panel.dart';
import '../stocking/stocking_panel.dart';
import 'advisor_panel.dart';

enum AdvisorStockingSegment { advisor, stocking, journal }

/// Tab 4 ("Obsada i Doradca"): Segmented shell combining AI Advisor (Feature 5),
/// Suggested Stocking & What-If Planner (Feature 7), and Context Journal (Feature 10).
class AdvisorScreen extends ConsumerStatefulWidget {
  const AdvisorScreen({super.key, this.initialSegment});

  final String? initialSegment;

  @override
  ConsumerState<AdvisorScreen> createState() => _AdvisorScreenState();
}

class _AdvisorScreenState extends ConsumerState<AdvisorScreen> {
  late AdvisorStockingSegment _segment;

  @override
  void initState() {
    super.initState();
    _segment = _parse(widget.initialSegment);
  }

  AdvisorStockingSegment _parse(String? raw) => switch (raw) {
        'stocking' => AdvisorStockingSegment.stocking,
        'journal' => AdvisorStockingSegment.journal,
        _ => AdvisorStockingSegment.advisor,
      };

  @override
  Widget build(BuildContext context) {
    final bundleAsync = ref.watch(activeTankBundleProvider);

    return bundleAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Błąd ładowania Doradcy AI: $e')),
      data: (bundle) {
        if (bundle == null) {
          return const Center(child: Text('Wybierz akwarium.'));
        }

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            SegmentedButton<AdvisorStockingSegment>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(
                  value: AdvisorStockingSegment.advisor,
                  label: Text(AppStrings.segAdvisor),
                ),
                ButtonSegment(
                  value: AdvisorStockingSegment.stocking,
                  label: Text(AppStrings.segStocking),
                ),
                ButtonSegment(
                  value: AdvisorStockingSegment.journal,
                  label: Text(AppStrings.segContextJournal),
                ),
              ],
              selected: {_segment},
              onSelectionChanged: (s) => setState(() => _segment = s.first),
            ),
            const SizedBox(height: 14),
            switch (_segment) {
              AdvisorStockingSegment.advisor => AdvisorPanel(bundle: bundle),
              AdvisorStockingSegment.stocking => StockingPanel(bundle: bundle),
              AdvisorStockingSegment.journal =>
                ContextJournalPanel(bundle: bundle),
            },
          ],
        );
      },
    );
  }
}

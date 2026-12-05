import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

/// Interactive Demo & Simulation Panel ("Tryb Demo i Symulacja")
/// Allows triggering all 6 end-to-end prototype scenarios on demand.
class DemoSimulatorScreen extends ConsumerStatefulWidget {
  const DemoSimulatorScreen({super.key});

  @override
  ConsumerState<DemoSimulatorScreen> createState() =>
      _DemoSimulatorScreenState();
}

class _DemoSimulatorScreenState extends ConsumerState<DemoSimulatorScreen> {
  bool _busy = false;
  String? _lastFeedback;

  Future<void> _runScenario(
    Future<String> Function() action, {
    String? navigateTo,
  }) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final msg = await action();
      if (!mounted) return;
      setState(() => _lastFeedback = msg);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(msg),
          action: navigateTo == null
              ? null
              : SnackBarAction(
                  label: 'Otwórz',
                  onPressed: () {
                    if (mounted) context.go(navigateTo);
                  },
                ),
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeTank = ref.watch(activeAquariumProvider);
    final tankId = activeTank?.id;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.demoTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GlassCard(
            borderColor: AppColors.primaryTeal.withValues(alpha: 0.6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.science_rounded, color: AppColors.primaryTeal),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Aktywny zbiornik: ${activeTank?.name ?? "—"}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  AppStrings.demoSubtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (_lastFeedback != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.primaryTeal.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      _lastFeedback!,
                      style: const TextStyle(
                        color: AppColors.primaryTeal,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SectionHeader(title: 'Scenariusze testowe (1 kliknięcie)'),
          const SizedBox(height: 10),
          _ScenarioTile(
            icon: Icons.warning_amber_rounded,
            color: AppColors.critical,
            title: 'Zasymuluj skok amoniaku (NH₃ → 1.2 mg/L)',
            subtitle:
                'Wstrzykuje krytyczny odczyt, obniża Indeks Zdrowia, wysyła powiadomienie push i wylicza podmianę w litrach.',
            busy: _busy,
            onPressed: tankId == null
                ? null
                : () => _runScenario(
                      () => ref
                          .read(appActionsProvider)
                          .triggerAmmoniaSpikeScenario(tankId),
                      navigateTo: '/advisor',
                    ),
          ),
          const SizedBox(height: 10),
          _ScenarioTile(
            icon: Icons.biotech_rounded,
            color: AppColors.critical,
            title: 'Zasymuluj wykrycie ospy rybiej na wideo (89%)',
            subtitle:
                'Dodaje ramkę detekcji choroby w Wideo 24/7, alarm i plan leczenia (z ostrzeżeniem dla krewetek i ślimaków!).',
            busy: _busy,
            onPressed: tankId == null
                ? null
                : () => _runScenario(
                      () => ref
                          .read(appActionsProvider)
                          .triggerIchDetectionScenario(tankId),
                      navigateTo: '/video',
                    ),
          ),
          const SizedBox(height: 10),
          _ScenarioTile(
            icon: Icons.auto_awesome_rounded,
            color: AppColors.secondaryCyan,
            title: 'Zasymuluj nowe ryby na kamerze (Auto-ID)',
            subtitle:
                'Wykrywa gatunek Razbora Klinowa (6 szt.) na wideo i wyświetla baner automatycznego dodania do obsady.',
            busy: _busy,
            onPressed: tankId == null
                ? null
                : () => _runScenario(
                      () => ref
                          .read(appActionsProvider)
                          .triggerAutoSpeciesDiscoveryScenario(tankId),
                      navigateTo: '/video',
                    ),
          ),
          const SizedBox(height: 10),
          _ScenarioTile(
            icon: Icons.air_rounded,
            color: AppColors.critical,
            title: 'Zasymuluj przyduchę (pływanie przy tafli)',
            subtitle:
                'Podnosi anomalię behawioralną (68% przy powierzchni), wysyła alarm i plan natychmiastowego napowietrzania.',
            busy: _busy,
            onPressed: tankId == null
                ? null
                : () => _runScenario(
                      () => ref
                          .read(appActionsProvider)
                          .triggerSurfaceGaspingScenario(tankId),
                      navigateTo: '/advisor',
                    ),
          ),
          const SizedBox(height: 10),
          _ScenarioTile(
            icon: Icons.sensors_off_rounded,
            color: AppColors.warning,
            title: 'Zasymuluj rozłączenie sensora temperatury',
            subtitle:
                'Zmienia status sondy temperatury na Offline i generuje ostrzeżenie w Centrum Powiadomień.',
            busy: _busy,
            onPressed: tankId == null
                ? null
                : () => _runScenario(
                      () => ref
                          .read(appActionsProvider)
                          .triggerSensorDisconnectScenario(tankId),
                      navigateTo: '/water',
                    ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.warning,
              side: const BorderSide(color: AppColors.warning),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: _busy
                ? null
                : () => _runScenario(
                      () => ref.read(appActionsProvider).resetDemoData(),
                    ),
            icon: const Icon(Icons.restart_alt_rounded),
            label: const Text('Resetuj dane demo (przywróć 3 zbiorniki startowe)'),
          ),
        ],
      ),
    );
  }
}

class _ScenarioTile extends StatelessWidget {
  const _ScenarioTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.busy,
    required this.onPressed,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final bool busy;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: busy ? null : onPressed,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.play_arrow_rounded,
            color: color,
          ),
        ],
      ),
    );
  }
}

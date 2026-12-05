import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/domain/models.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';
import '../video_monitoring/widgets/disease_detail_sheet.dart';
import '../video_monitoring/widgets/simulated_tank_canvas.dart';

/// Interactive Demo & Simulation Panel ("Tryb Demo i Symulacja")
/// Features a live 60 FPS owner camera showcase at the top so every scenario
/// reacts visually in real time, plus 1-tap triggers for all 6 end-to-end scenarios.
class DemoSimulatorScreen extends ConsumerStatefulWidget {
  const DemoSimulatorScreen({super.key});

  @override
  ConsumerState<DemoSimulatorScreen> createState() =>
      _DemoSimulatorScreenState();
}

class _DemoSimulatorScreenState extends ConsumerState<DemoSimulatorScreen> {
  bool _busy = false;
  bool _showHud = true;
  String? _lastFeedback;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(liveMonitoringProvider.notifier).ensureRunning();
      }
    });
  }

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
    final tanks = ref.watch(aquariumsProvider).asData?.value ?? const <Aquarium>[];
    final activeTank = ref.watch(activeAquariumProvider);
    final monitoring = ref.watch(liveMonitoringProvider);
    final tankId = activeTank?.id;

    return PosejdonBackdrop(
      tankType: activeTank?.tankType,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text(AppStrings.demoTitle),
          actions: [
            TextButton.icon(
              onPressed: () => context.go('/video'),
              icon: const Icon(Icons.videocam_rounded, size: 17),
              label: const Text('Pełny widok'),
            ),
            const SizedBox(width: 6),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
          children: [
            // 1. Quick Tank Switcher Strip right inside Demo mode
            if (tanks.isNotEmpty) ...[
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: tanks.map((t) {
                    final selected = t.id == tankId;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(t.name),
                        selected: selected,
                        onSelected: (_) {
                          ref
                              .read(selectedAquariumIdProvider.notifier)
                              .select(t.id);
                          ref
                              .read(liveMonitoringProvider.notifier)
                              .runOnDemandFrameScan();
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 12),
            ],

            // 2. Live 60 FPS Owner Camera Showcase Card
            GlassCard(
              padding: EdgeInsets.zero,
              radius: 24,
              borderColor: AppColors.oceanBlue.withValues(alpha: 0.35),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9.5,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        SimulatedTankCanvas(
                          tankType: activeTank?.tankType ?? TankType.planted,
                          detections: monitoring.status.latestDetections,
                          showHud: _showHud,
                          showSpecies: true,
                          showDiseases: true,
                          showBehavior: true,
                          showCameraChrome: true,
                          onTapDetection: tankId == null
                              ? null
                              : (d) {
                                  if (d.hasDisease) {
                                    showDiseaseDetailSheet(
                                      context: context,
                                      ref: ref,
                                      aquariumId: tankId,
                                      detection: d,
                                    );
                                  }
                                },
                        ),
                        // Top frosted viewfinder bar
                        Positioned(
                          top: 10,
                          left: 10,
                          right: 10,
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            alignment: WrapAlignment.spaceBetween,
                            children: [
                              const StatusBadge(
                                label: 'LIVE • 60 FPS • 1080p',
                                color: AppColors.primaryTeal,
                                pulsing: true,
                                frostedDark: true,
                              ),
                              StatusBadge(
                                label:
                                    'Obiekty: ${monitoring.status.latestDetections.length}',
                                color: AppColors.secondaryCyan,
                                frostedDark: true,
                              ),
                            ],
                          ),
                        ),
                        // Bottom controls: HUD AI toggle + Fullscreen
                        Positioned(
                          left: 10,
                          right: 10,
                          bottom: 10,
                          child: Row(
                            children: [
                              Material(
                                color: const Color(0xBD071626),
                                shape: StadiumBorder(
                                  side: BorderSide(
                                    color: Colors.white.withValues(alpha: 0.25),
                                  ),
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: InkWell(
                                  onTap: () =>
                                      setState(() => _showHud = !_showHud),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          _showHud
                                              ? Icons.visibility_rounded
                                              : Icons.visibility_off_rounded,
                                          size: 14,
                                          color: _showHud
                                              ? AppColors.primaryTeal
                                              : Colors.white70,
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          _showHud ? 'HUD AI: WŁ.' : 'Czysty podgląd',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Material(
                                color: AppColors.oceanBlue.withValues(alpha: 0.92),
                                shape: const StadiumBorder(),
                                clipBehavior: Clip.antiAlias,
                                child: InkWell(
                                  onTap: () => context.go('/video'),
                                  child: const Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 11,
                                      vertical: 5,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.open_in_full_rounded,
                                          size: 13,
                                          color: Colors.white,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          'Kamera 24/7',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Podgląd właściciela: ${activeTank?.name ?? "—"}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14.5,
                                ),
                              ),
                            ),
                            if (activeTank?.closerMonitoringEnabled == true)
                              const StatusBadge(
                                label: 'Priorytet',
                                color: AppColors.warning,
                                icon: Icons.star_rounded,
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Płynny podgląd 60 kl./s z aktywnym śledzeniem gatunków i objawów. Kliknij dowolny scenariusz poniżej, aby zobaczyć reakcję kamery i alertów na żywo.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        if (_lastFeedback != null) ...[
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.oceanBlue.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color:
                                    AppColors.oceanBlue.withValues(alpha: 0.25),
                              ),
                            ),
                            child: Text(
                              _lastFeedback!,
                              style: const TextStyle(
                                color: AppColors.oceanBlue,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            const SectionHeader(title: 'Scenariusze testowe (1 kliknięcie)'),
            const SizedBox(height: 10),
            _ScenarioTile(
              icon: Icons.biotech_rounded,
              colors: const [Color(0xFFF87171), AppColors.critical],
              title: 'Wykrycie możliwej ospy rybiej na kamerze (89%)',
              subtitle:
                  'Dodaje białe punkty i ramkę obserwacji na żywo 60 FPS + klatkę dowodową i bezpieczne kroki weryfikacji.',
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
              icon: Icons.air_rounded,
              colors: const [Color(0xFFFB923C), Color(0xFFEA580C)],
              title: 'Przyducha — ryby pływają przy tafli (68%)',
              subtitle:
                  'Ryby na podglądzie 60 FPS natychmiast podpływają pod powierzchnię, rośnie stres i generuje się plan napowietrzania.',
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
              icon: Icons.auto_awesome_rounded,
              colors: const [AppColors.secondaryCyan, AppColors.oceanBlue],
              title: 'Nowe ryby na kamerze (Auto-ID gatunku)',
              subtitle:
                  'Na wideo pojawia się Razbora Klinowa (6 szt.) z banerem potwierdzenia dodania do obsady.',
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
              icon: Icons.warning_amber_rounded,
              colors: const [Color(0xFFEF4444), Color(0xFFB91C1C)],
              title: 'Skok amoniaku (NH₃ → 1.2 mg/L)',
              subtitle:
                  'Wstrzykuje krytyczny odczyt, obniża Indeks Zdrowia i uruchamia ostrożny plan weryfikacji + podmiany wody.',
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
              icon: Icons.wifi_off_rounded,
              colors: const [Color(0xFFFBBF24), Color(0xFFD97706)],
              title: 'Przerwa łączności sensora temperatury (Story 6)',
              subtitle:
                  'Oznacza sondę jako Offline i pokazuje baner problemu łączności (oddzielony od awarii akwarium).',
              busy: _busy,
              onPressed: tankId == null
                  ? null
                  : () => _runScenario(
                        () => ref
                            .read(appActionsProvider)
                            .triggerSensorDisconnectScenario(tankId),
                        navigateTo: '/water?tab=sensors',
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
              label:
                  const Text('Resetuj dane demo (przywróć 4 zbiorniki startowe)'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScenarioTile extends StatelessWidget {
  const _ScenarioTile({
    required this.icon,
    required this.colors,
    required this.title,
    required this.subtitle,
    required this.busy,
    required this.onPressed,
  });

  final IconData icon;
  final List<Color> colors;
  final String title;
  final String subtitle;
  final bool busy;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 20,
      onTap: busy ? null : onPressed,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: colors,
              ),
              boxShadow: [
                BoxShadow(
                  color: colors.last.withValues(alpha: 0.28),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 21),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: colors.last.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.play_arrow_rounded,
              color: colors.last,
              size: 19,
            ),
          ),
        ],
      ),
    );
  }
}

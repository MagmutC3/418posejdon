import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/app_router.dart';

import '../../../core/di/providers.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../aquariums/presentation/tank_switcher.dart';
import '../application/demo_service.dart';

/// "Tryb Demo i Symulacja": one-tap emergencies that drive the full pipeline.
class DemoScreen extends ConsumerStatefulWidget {
  const DemoScreen({super.key});

  @override
  ConsumerState<DemoScreen> createState() => _DemoScreenState();
}

class _DemoScreenState extends ConsumerState<DemoScreen> {
  String? _running;
  String? _lastRoute;

  Future<void> _run(String key, Future<DemoResult> Function(String aq) action) async {
    final aq = ref.read(selectedAquariumProvider)?.id;
    if (aq == null || _running != null) return;
    setState(() => _running = key);
    try {
      final r = await action(aq);
      if (!mounted) return;
      setState(() => _lastRoute = r.route);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
          content: const Text(S.demoDone),
          action: SnackBarAction(label: S.demoGoTo, onPressed: () => ref.read(routerProvider).go(r.route)),
        ));
    } finally {
      if (mounted) setState(() => _running = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final demo = ref.read(demoServiceProvider);
    final a = ref.watch(selectedAquariumProvider);
    ref.watch(scenarioProvider);
    final active = a == null ? const <String>[] : demo.activeScenarioLabels(a.id);

    Widget scenario(String key, IconData icon, Color color, String title, String desc, Future<DemoResult> Function(String) f) {
      final busy = _running == key;
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: GlassCard(
          key: Key('demo_$key'),
          onTap: _running == null ? () => _run(key, f) : null,
          child: Row(children: [
            CircleAvatar(radius: 22, backgroundColor: color.withValues(alpha: 0.15), child: Icon(icon, color: color)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: context.text.titleSmall),
                const SizedBox(height: 2),
                Text(desc, style: context.text.bodySmall),
              ]),
            ),
            const SizedBox(width: 8),
            busy
                ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
                : Icon(Icons.play_circle_fill, color: color, size: 30),
          ]),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text(S.demoMode)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          GlassCard(
            color: context.status.aiActive.withValues(alpha: 0.06),
            child: Text(S.demoIntro, style: context.text.bodyMedium),
          ),
          const SizedBox(height: 12),
          Text(S.demoTarget, style: context.text.labelLarge),
          const SizedBox(height: 6),
          const TankSwitcherPill(),
          if (_lastRoute != null)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                key: const Key('demo_goto'),
                onPressed: () => ref.read(routerProvider).go(_lastRoute!),
                icon: const Icon(Icons.arrow_forward),
                label: const Text(S.demoGoToResult),
              ),
            ),
          const SizedBox(height: 10),
          scenario('ammonia', Icons.science, context.status.critical, S.demoAmmonia, S.demoAmmoniaDesc, demo.ammoniaSpike),
          scenario('ich', Icons.coronavirus_outlined, context.status.critical, S.demoIch, S.demoIchDesc, demo.ichOnVideo),
          scenario('newfish', Icons.set_meal, context.colors.secondary, S.demoNewFish, S.demoNewFishDesc, demo.newFishOnCamera),
          scenario('gasping', Icons.air, context.status.warning, S.demoGasping, S.demoGaspingDesc, demo.surfaceGasping),
          scenario('sensor', Icons.sensors_off, context.status.warning, S.demoSensor, S.demoSensorDesc, demo.temperatureSensorOffline),
          if (active.isNotEmpty && a != null)
            GlassCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(S.demoActiveScenarios, style: context.text.titleSmall),
                const SizedBox(height: 6),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  for (final l in active) StatusBadge(label: l, color: context.status.aiActive, dense: true),
                ]),
                const SizedBox(height: 6),
                TextButton.icon(
                  onPressed: () => setState(() => demo.clearVideoScenarios(a.id)),
                  icon: const Icon(Icons.videocam_off_outlined),
                  label: const Text(S.demoClearScenarios),
                ),
              ]),
            ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            key: const Key('demo_reset'),
            style: OutlinedButton.styleFrom(foregroundColor: context.status.critical),
            onPressed: _running != null
                ? null
                : () async {
                    final ok = await confirmDialog(
                      context,
                      title: S.demoReset,
                      message: S.demoResetConfirm,
                      confirmLabel: S.demoReset,
                      destructive: true,
                    );
                    if (!ok) return;
                    setState(() => _running = 'reset');
                    await demo.reset();
                    if (!context.mounted) return;
                    setState(() {
                      _running = null;
                      _lastRoute = null;
                    });
                    showSnack(context, S.demoResetDone);
                    context.pop();
                  },
            icon: const Icon(Icons.restart_alt),
            label: const Text(S.demoReset),
          ),
          const SizedBox(height: 4),
          Text(S.demoResetDesc, textAlign: TextAlign.center, style: context.text.bodySmall),
        ],
      ),
    );
  }
}

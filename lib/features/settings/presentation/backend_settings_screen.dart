import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../aquariums/application/tank_actions.dart';

/// Phase 2 backend connection: data mode, base URL, API key, RTSP per tank.
class BackendSettingsScreen extends ConsumerStatefulWidget {
  const BackendSettingsScreen({super.key});

  @override
  ConsumerState<BackendSettingsScreen> createState() => _BackendSettingsScreenState();
}

class _BackendSettingsScreenState extends ConsumerState<BackendSettingsScreen> {
  late final _url = TextEditingController(text: ref.read(settingsProvider).backendUrl);
  late final _key = TextEditingController(text: ref.read(settingsProvider).apiKey);
  late DataMode _mode = ref.read(settingsProvider).dataMode;
  final _rtsp = <String, TextEditingController>{};
  bool _obscure = true;

  @override
  void dispose() {
    _url.dispose();
    _key.dispose();
    for (final c in _rtsp.values) {
      c.dispose();
    }
    super.dispose();
  }

  TextEditingController _rtspFor(Aquarium a) => _rtsp.putIfAbsent(a.id, () => TextEditingController(text: a.rtspUrl ?? ''));

  Future<void> _save(List<Aquarium> tanks) async {
    final url = _url.text.trim();
    if (url.isNotEmpty && Uri.tryParse(url)?.hasScheme != true) {
      showSnack(context, S.invalidUrl);
      return;
    }
    ref.read(settingsProvider.notifier).modify((s) => s.copyWith(dataMode: _mode, backendUrl: url, apiKey: _key.text.trim()));
    final actions = ref.read(tankActionsProvider);
    for (final t in tanks) {
      final c = _rtsp[t.id];
      if (c == null) continue;
      final v = c.text.trim();
      if (v != (t.rtspUrl ?? '')) await actions.updateTank(t.copyWith(rtspUrl: v));
    }
    if (mounted) showSnack(context, S.saved);
  }

  @override
  Widget build(BuildContext context) {
    final tanks = ref.watch(aquariumsProvider).value ?? const <Aquarium>[];
    final configured = _url.text.trim().isNotEmpty;
    return Scaffold(
      appBar: AppBar(title: const Text(S.backendTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          GlassCard(
            color: context.status.aiActive.withValues(alpha: 0.06),
            child: Text(S.backendHint, style: context.text.bodySmall),
          ),
          const SectionHeader(S.dataMode, icon: Icons.swap_horiz),
          SegmentedButton<DataMode>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: DataMode.prototype, label: Text(S.dataPrototype), icon: Icon(Icons.phone_iphone)),
              ButtonSegment(value: DataMode.backend, label: Text(S.dataBackend), icon: Icon(Icons.cloud_outlined)),
            ],
            selected: {_mode},
            onSelectionChanged: (s) => setState(() => _mode = s.first),
          ),
          if (_mode == DataMode.backend && !configured)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: StatusBadge(label: S.backendNotConfigured, color: context.status.warning, icon: Icons.info_outline),
            ),
          const SizedBox(height: 14),
          TextField(
            key: const Key('backend_url'),
            controller: _url,
            keyboardType: TextInputType.url,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(labelText: S.backendUrl, hintText: 'https://api.aquasense.example', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _key,
            obscureText: _obscure,
            decoration: InputDecoration(
              labelText: S.apiKey,
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                onPressed: () => setState(() => _obscure = !_obscure),
              ),
            ),
          ),
          const SectionHeader(S.rtspPerTank, icon: Icons.videocam_outlined),
          for (final t in tanks) ...[
            TextField(
              controller: _rtspFor(t),
              keyboardType: TextInputType.url,
              decoration: InputDecoration(labelText: t.name, hintText: 'rtsp://user:pass@192.168.1.50:554/stream1', border: const OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 8),
          FilledButton.icon(
            key: const Key('backend_save'),
            onPressed: () => _save(tanks),
            icon: const Icon(Icons.save),
            label: const Text(S.save),
          ),
          const SizedBox(height: 16),
          Text(S.backendEndpoints, style: context.text.labelSmall?.copyWith(color: context.colors.onSurfaceVariant)),
        ],
      ),
    );
  }
}

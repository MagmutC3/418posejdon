import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../aquariums/application/tank_actions.dart';
import '../domain/threshold_calculator.dart';

/// Opens the manual (drop test) reading sheet.
Future<void> showManualReadingSheet(BuildContext context, Aquarium aquarium) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _ReadingSheet(aquarium: aquarium, source: ReadingSource.manual),
    );

/// Opens the test-strip scan flow: photo → mock color-card read → editable values.
Future<void> showTestStripSheet(BuildContext context, Aquarium aquarium) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _ReadingSheet(aquarium: aquarium, source: ReadingSource.testStrip),
    );

const _stripParams = [WaterParam.ph, WaterParam.nh3, WaterParam.no2, WaterParam.no3, WaterParam.gh, WaterParam.kh];

class _ReadingSheet extends ConsumerStatefulWidget {
  const _ReadingSheet({required this.aquarium, required this.source});
  final Aquarium aquarium;
  final ReadingSource source;

  @override
  ConsumerState<_ReadingSheet> createState() => _ReadingSheetState();
}

class _ReadingSheetState extends ConsumerState<_ReadingSheet> {
  final _controllers = <WaterParam, TextEditingController>{};
  Uint8List? _photo;
  bool _scanned = false;
  bool _saving = false;

  bool get _isStrip => widget.source == ReadingSource.testStrip;

  List<WaterParam> get _params {
    if (_isStrip) return _stripParams;
    return ThresholdCalculator.visibleParams(widget.aquarium).where((p) => p != WaterParam.co2 || widget.aquarium.co2Enabled).toList();
  }

  TextEditingController _c(WaterParam p) => _controllers.putIfAbsent(p, TextEditingController.new);

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _scan({required bool fromCamera}) async {
    final bytes = await ref.read(mediaPickerProvider).pickImage(fromCamera: fromCamera);
    if (!mounted) return;
    final latest = ref.read(latestReadingProvider(widget.aquarium.id)).value;
    // Prototype "color card" read: values close to the latest known reading,
    // shifted deterministically by the photo so different photos differ.
    final seed = bytes == null || bytes.isEmpty ? 7 : bytes.length % 97;
    double jitter(double v, double step) => v + ((seed % 5) - 2) * step;
    final mock = <WaterParam, double>{
      WaterParam.ph: jitter(latest?.ph ?? 7.0, 0.1),
      WaterParam.nh3: (latest?.nh3MgL ?? 0.0).clamp(0, 8).toDouble(),
      WaterParam.no2: (latest?.no2MgL ?? 0.0).clamp(0, 8).toDouble(),
      WaterParam.no3: jitter(latest?.no3MgL ?? 10, 2.5).clamp(0, 200).toDouble(),
      WaterParam.gh: jitter(latest?.ghDgh ?? 8, 1).clamp(0, 30).toDouble(),
      WaterParam.kh: jitter(latest?.khDkh ?? 5, 1).clamp(0, 20).toDouble(),
    };
    setState(() {
      _photo = bytes;
      _scanned = true;
      for (final e in mock.entries) {
        _c(e.key).text = e.key.format(e.value);
      }
    });
  }

  Future<void> _save() async {
    final values = <WaterParam, double?>{};
    for (final p in _params) {
      final raw = _c(p).text.trim().replaceAll(',', '.');
      if (raw.isEmpty) continue;
      final v = double.tryParse(raw);
      if (v == null) {
        showSnack(context, '${p.short}: ${S.invalidNumber}');
        return;
      }
      values[p] = v;
    }
    if (values.isEmpty) {
      showSnack(context, S.readingEmpty);
      return;
    }
    setState(() => _saving = true);
    await ref.read(waterSensorActionsProvider).addReading(widget.aquarium.id, values, widget.source);
    if (!mounted) return;
    Navigator.of(context).pop();
    showSnack(context, S.readingSaved);
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + bottom),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_isStrip ? S.scanTestStrip : S.addManualReading, style: context.text.titleLarge),
            const SizedBox(height: 6),
            Text(_isStrip ? S.stripHint : S.manualHint, style: context.text.bodySmall),
            const SizedBox(height: 14),
            if (_isStrip && !_scanned) ...[
              _StripCard(),
              const SizedBox(height: 14),
              Row(children: [
                Expanded(
                  child: FilledButton.icon(
                    key: const Key('strip_camera'),
                    onPressed: () => _scan(fromCamera: true),
                    icon: const Icon(Icons.photo_camera),
                    label: const Text(S.scanFromCamera),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _scan(fromCamera: false),
                    icon: const Icon(Icons.photo_library_outlined),
                    label: const Text(S.scanFromGallery),
                  ),
                ),
              ]),
            ] else ...[
              if (_isStrip)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(children: [
                    if (_photo != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.memory(_photo!, width: 56, height: 56, fit: BoxFit.cover),
                      )
                    else
                      Icon(Icons.science_outlined, size: 40, color: context.colors.primary),
                    const SizedBox(width: 12),
                    Expanded(child: Text(S.stripReading, style: context.text.titleSmall)),
                    const PulsingAiBadge(label: 'AI'),
                  ]),
                ),
              LayoutBuilder(builder: (context, c) {
                final w = (c.maxWidth - 12) / 2;
                return Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    for (final p in _params)
                      SizedBox(
                        width: w,
                        child: TextField(
                          key: Key('reading_${p.name}'),
                          controller: _c(p),
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: InputDecoration(
                            labelText: p.short,
                            suffixText: p.unit,
                            isDense: true,
                            border: const OutlineInputBorder(),
                          ),
                        ),
                      ),
                  ],
                );
              }),
              const SizedBox(height: 16),
              FilledButton.icon(
                key: const Key('reading_save'),
                onPressed: _saving ? null : _save,
                icon: const Icon(Icons.save),
                label: const Text(S.save),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Illustration of a 6-pad test strip next to its color card.
class _StripCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const pads = [Color(0xFFF59E0B), Color(0xFFFDE68A), Color(0xFFFBCFE8), Color(0xFFF472B6), Color(0xFF86EFAC), Color(0xFF7DD3FC)];
    return GlassCard(
      child: Row(children: [
        Container(
          width: 26,
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
          child: Column(children: [
            for (final c in pads)
              Container(height: 16, margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 4), color: c),
          ]),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final p in _stripParams)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 1),
                  child: Text('• ${p.pl}', style: context.text.bodySmall),
                ),
            ],
          ),
        ),
      ]),
    );
  }
}

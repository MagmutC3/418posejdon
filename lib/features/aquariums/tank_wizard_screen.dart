import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../core/domain/models.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

const _uuid = Uuid();

/// Feature 8: Guided Tank Creation & Edit Wizard with automatic liter calculation,
/// closer monitoring priority toggle (Story 1), and automatic tailored Sensor To-Do generation.
class TankWizardScreen extends ConsumerStatefulWidget {
  const TankWizardScreen({super.key, this.existingAquarium});

  final Aquarium? existingAquarium;

  @override
  ConsumerState<TankWizardScreen> createState() => _TankWizardScreenState();
}

class _TankWizardScreenState extends ConsumerState<TankWizardScreen> {
  final _nameCtrl = TextEditingController();
  final _lengthCtrl = TextEditingController(text: '80');
  final _widthCtrl = TextEditingController(text: '35');
  final _heightCtrl = TextEditingController(text: '45');
  final _filterCtrl = TextEditingController(text: 'Filtr kubełkowy 1000 l/h');
  final _heaterCtrl = TextEditingController(text: '150');
  final _substrateCtrl = TextEditingController(text: 'Piasek kwarcowy / podłoże aktywne');
  final _feedingCtrl = TextEditingController(text: '1× dziennie wieczorem');
  final _rtspCtrl = TextEditingController(text: 'rtsp://192.168.1.45:554/stream1');

  TankType _tankType = TankType.planted;
  CyclingStatus _cyclingStatus = CyclingStatus.cycling;
  PlantDensity _plantDensity = PlantDensity.medium;
  WaterSource _waterSource = WaterSource.tap;
  bool _co2Enabled = false;
  bool _is24x7MonitoringEnabled = true;
  bool _closerMonitoringEnabled = false;
  double _lightingHours = 8.0;

  @override
  void initState() {
    super.initState();
    final e = widget.existingAquarium;
    if (e != null) {
      _nameCtrl.text = e.name;
      _lengthCtrl.text = e.lengthCm.toStringAsFixed(0);
      _widthCtrl.text = e.widthCm.toStringAsFixed(0);
      _heightCtrl.text = e.heightCm.toStringAsFixed(0);
      _filterCtrl.text = e.filterDescription;
      _heaterCtrl.text = e.heaterWattage.toString();
      _substrateCtrl.text = e.substrateType;
      _feedingCtrl.text = e.feedingSchedule;
      _rtspCtrl.text = e.rtspUrl ?? '';
      _tankType = e.tankType;
      _cyclingStatus = e.cyclingStatus;
      _plantDensity = e.plantDensity;
      _waterSource = e.waterSource;
      _co2Enabled = e.co2Enabled;
      _is24x7MonitoringEnabled = e.is24x7MonitoringEnabled;
      _closerMonitoringEnabled = e.closerMonitoringEnabled;
      _lightingHours = e.lightingHoursPerDay;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _lengthCtrl.dispose();
    _widthCtrl.dispose();
    _heightCtrl.dispose();
    _filterCtrl.dispose();
    _heaterCtrl.dispose();
    _substrateCtrl.dispose();
    _feedingCtrl.dispose();
    _rtspCtrl.dispose();
    super.dispose();
  }

  double get _computedLiters {
    final l = double.tryParse(_lengthCtrl.text) ?? 60;
    final w = double.tryParse(_widthCtrl.text) ?? 30;
    final h = double.tryParse(_heightCtrl.text) ?? 35;
    return double.parse(((l * w * h) / 1000.0).toStringAsFixed(1));
  }

  Future<void> _save() async {
    final name = _nameCtrl.text.trim().isEmpty
        ? 'Nowe Akwarium ${_computedLiters.round()}L'
        : _nameCtrl.text.trim();
    final l = double.tryParse(_lengthCtrl.text) ?? 60;
    final w = double.tryParse(_widthCtrl.text) ?? 30;
    final h = double.tryParse(_heightCtrl.text) ?? 35;
    final heater = int.tryParse(_heaterCtrl.text) ?? 100;
    final existing = widget.existingAquarium;
    final now = DateTime.now();

    final tank = Aquarium(
      id: existing?.id ?? 'tank_${_uuid.v4()}',
      name: name,
      tankType: _tankType,
      volumeLiters: _computedLiters,
      lengthCm: l,
      widthCm: w,
      heightCm: h,
      setupDate: existing?.setupDate ?? now,
      cyclingStatus: _cyclingStatus,
      filterDescription: _filterCtrl.text.trim(),
      heaterWattage: heater,
      co2Enabled: _co2Enabled,
      lightingHoursPerDay: _lightingHours,
      substrateType: _substrateCtrl.text.trim(),
      plantDensity: _plantDensity,
      waterSource: _waterSource,
      feedingSchedule: _feedingCtrl.text.trim(),
      cameraSourceMode: existing?.cameraSourceMode ?? CameraSourceMode.simulated,
      rtspUrl: _rtspCtrl.text.trim().isEmpty ? null : _rtspCtrl.text.trim(),
      is24x7MonitoringEnabled: _is24x7MonitoringEnabled,
      closerMonitoringEnabled: _closerMonitoringEnabled,
      createdAt: existing?.createdAt ?? now,
    );

    if (existing == null) {
      await ref
          .read(appActionsProvider)
          .createAquariumWithInitialTodos(tank);
    } else {
      await ref.read(appActionsProvider).updateAquarium(tank);
    }

    if (mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            existing == null
                ? 'Utworzono "${tank.name}" (${tank.volumeLiters.round()} L) i wygenerowano listę To-Do sensorów!'
                : 'Zaktualizowano ustawienia "${tank.name}".',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existingAquarium != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edytuj akwarium' : 'Kreator nowego akwarium'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (!isEdit) ...[
            GlassCard(
              borderColor: AppColors.secondaryCyan.withValues(alpha: 0.6),
              onTap: () => context.push('/aquariums/assistant'),
              child: Row(
                children: [
                  const Icon(
                    Icons.school_rounded,
                    color: AppColors.secondaryCyan,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Pierwsze akwarium? Uruchom Asystenta startowego i opisz swój plan własnymi słowami.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '1. Podstawowe informacje i wymiary',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nazwa akwarium (np. Krewetkarium 45L)',
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<TankType>(
                  initialValue: _tankType,
                  decoration: const InputDecoration(labelText: 'Typ zbiornika'),
                  items: TankType.values
                      .map(
                        (t) => DropdownMenuItem(
                          value: t,
                          child: Text(AppStrings.tankTypeLabel(t)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _tankType = v);
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _lengthCtrl,
                        keyboardType: TextInputType.number,
                        decoration:
                            const InputDecoration(labelText: 'Długość (cm)'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _widthCtrl,
                        keyboardType: TextInputType.number,
                        decoration:
                            const InputDecoration(labelText: 'Szer. (cm)'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _heightCtrl,
                        keyboardType: TextInputType.number,
                        decoration:
                            const InputDecoration(labelText: 'Wys. (cm)'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                StatusBadge(
                  label:
                      'Obliczony litraż brutto: ${_computedLiters.toStringAsFixed(0)} L',
                  color: AppColors.primaryTeal,
                  icon: Icons.straighten_rounded,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '2. Biologia, sprzęt i kontekst AI',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<CyclingStatus>(
                  initialValue: _cyclingStatus,
                  decoration: const InputDecoration(
                    labelText: 'Status cyklu azotowego',
                  ),
                  items: CyclingStatus.values
                      .map(
                        (c) => DropdownMenuItem(
                          value: c,
                          child: Text(AppStrings.cyclingStatusLabel(c)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _cyclingStatus = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<WaterSource>(
                  initialValue: _waterSource,
                  decoration: const InputDecoration(labelText: 'Źródło wody'),
                  items: WaterSource.values
                      .map(
                        (w) => DropdownMenuItem(
                          value: w,
                          child: Text(AppStrings.waterSourceLabel(w)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _waterSource = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<PlantDensity>(
                  initialValue: _plantDensity,
                  decoration: const InputDecoration(labelText: 'Gęstość roślin'),
                  items: PlantDensity.values
                      .map(
                        (p) => DropdownMenuItem(
                          value: p,
                          child: Text(AppStrings.plantDensityLabel(p)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _plantDensity = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _filterCtrl,
                  decoration: const InputDecoration(labelText: 'Opis filtra'),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _heaterCtrl,
                        keyboardType: TextInputType.number,
                        decoration:
                            const InputDecoration(labelText: 'Grzałka (W)'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('CO₂', style: TextStyle(fontSize: 13)),
                        value: _co2Enabled,
                        onChanged: (v) => setState(() => _co2Enabled = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text('Czas oświetlenia: ${_lightingHours.toStringAsFixed(1)} h/dobę'),
                Slider(
                  value: _lightingHours,
                  min: 4,
                  max: 12,
                  divisions: 16,
                  onChanged: (v) => setState(() => _lightingHours = v),
                ),
                TextField(
                  controller: _feedingCtrl,
                  decoration:
                      const InputDecoration(labelText: 'Harmonogram karmienia'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _rtspCtrl,
                  decoration: const InputDecoration(
                    labelText: 'URL strumienia RTP / RTSP (np. rtp://... lub rtsp://...)',
                  ),
                ),
                const SizedBox(height: 8),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Włącz monitoring kamery 24/7',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    'Wyłączenie zostanie wyraźnie oznaczone — brak alertów nie oznacza braku problemów.',
                    style: TextStyle(fontSize: 11.5),
                  ),
                  value: _is24x7MonitoringEnabled,
                  onChanged: (v) =>
                      setState(() => _is24x7MonitoringEnabled = v),
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Zwiększony priorytet monitoringu (bliższa obserwacja)',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    'Wyróżnia alerty dla wrażliwych lub cennych zbiorników (np. morskich, szpitalnych).',
                    style: TextStyle(fontSize: 11.5),
                  ),
                  value: _closerMonitoringEnabled,
                  onChanged: (v) =>
                      setState(() => _closerMonitoringEnabled = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: _save,
            icon: const Icon(Icons.check_rounded),
            label: Text(
              isEdit
                  ? 'Zapisz zmiany'
                  : 'Utwórz akwarium i wygeneruj To-Do sensorów',
            ),
          ),
        ],
      ),
    );
  }
}

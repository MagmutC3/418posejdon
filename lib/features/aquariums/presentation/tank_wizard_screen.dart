import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../application/tank_actions.dart';

/// Guided multi-step tank creation (and editing) wizard.
class TankWizardScreen extends ConsumerStatefulWidget {
  const TankWizardScreen({super.key, this.editAquariumId});
  final String? editAquariumId;

  @override
  ConsumerState<TankWizardScreen> createState() => _TankWizardScreenState();
}

class _TankWizardScreenState extends ConsumerState<TankWizardScreen> {
  static const _steps = 4;
  int _step = 0;
  bool _saving = false;
  bool _loaded = false;
  final _forms = List.generate(_steps, (_) => GlobalKey<FormState>());

  final _name = TextEditingController();
  final _l = TextEditingController(text: '80');
  final _w = TextEditingController(text: '35');
  final _h = TextEditingController(text: '40');
  final _net = TextEditingController();
  final _filter = TextEditingController(text: 'Filtr kubełkowy');
  final _heater = TextEditingController(text: '100');
  final _substrate = TextEditingController(text: 'Piasek');
  final _feeding = TextEditingController(text: '1 raz dziennie');
  final _rtsp = TextEditingController();

  TankType _type = TankType.planted;
  CyclingStatus _cycling = CyclingStatus.mature;
  DateTime _setup = DateTime.now();
  bool _co2 = false;
  double _light = 8;
  PlantDensity _plants = PlantDensity.medium;
  WaterSource _water = WaterSource.tap;
  bool _monitoring = true;
  Aquarium? _editing;

  bool get _isEdit => widget.editAquariumId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      final a = ref.read(aquariumByIdProvider(widget.editAquariumId!));
      if (a != null) {
        _load(a);
        _loaded = true;
      }
    } else {
      _recalc();
    }
    for (final c in [_l, _w, _h]) {
      c.addListener(_recalc);
    }
  }

  void _load(Aquarium a) {
    _editing = a;
    _name.text = a.name;
    _l.text = a.lengthCm.toStringAsFixed(0);
    _w.text = a.widthCm.toStringAsFixed(0);
    _h.text = a.heightCm.toStringAsFixed(0);
    _net.text = a.volumeLiters.toStringAsFixed(0);
    _filter.text = a.filterDescription;
    _heater.text = '${a.heaterWattage}';
    _substrate.text = a.substrateType;
    _feeding.text = a.feedingSchedule;
    _rtsp.text = a.rtspUrl ?? '';
    _type = a.tankType;
    _cycling = a.cyclingStatus;
    _setup = a.setupDate;
    _co2 = a.co2Enabled;
    _light = a.lightingHoursPerDay;
    _plants = a.plantDensity;
    _water = a.waterSource;
    _monitoring = a.is24x7MonitoringEnabled;
  }

  double? _num(TextEditingController c) => double.tryParse(c.text.replaceAll(',', '.'));
  double get _gross => Aquarium.volumeFromDimensions(_num(_l) ?? 0, _num(_w) ?? 0, _num(_h) ?? 0);

  void _recalc() {
    // Net volume ≈ 90% of gross (glass, substrate, decor).
    final net = (_gross * 0.9).roundToDouble();
    if (!_isEdit || _loaded) _net.text = net.toStringAsFixed(0);
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    for (final c in [_name, _l, _w, _h, _net, _filter, _heater, _substrate, _feeding, _rtsp]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _required(String? v) => (v == null || v.trim().isEmpty) ? S.fieldRequired : null;
  String? _positive(String? v) {
    final d = double.tryParse((v ?? '').replaceAll(',', '.'));
    return (d == null || d <= 0) ? S.invalidNumber : null;
  }

  Aquarium _draft() => Aquarium(
        id: _editing?.id ?? '',
        name: _name.text.trim(),
        tankType: _type,
        volumeLiters: _num(_net) ?? _gross,
        lengthCm: _num(_l) ?? 0,
        widthCm: _num(_w) ?? 0,
        heightCm: _num(_h) ?? 0,
        setupDate: _setup,
        cyclingStatus: _cycling,
        filterDescription: _filter.text.trim(),
        heaterWattage: int.tryParse(_heater.text) ?? 0,
        co2Enabled: _co2,
        lightingHoursPerDay: _light,
        substrateType: _substrate.text.trim(),
        plantDensity: _plants,
        waterSource: _water,
        feedingSchedule: _feeding.text.trim(),
        cameraSourceMode: _editing?.cameraSourceMode ?? CameraSourceMode.simulated,
        rtspUrl: _rtsp.text.trim().isEmpty ? null : _rtsp.text.trim(),
        is24x7MonitoringEnabled: _monitoring,
        createdAt: _editing?.createdAt ?? DateTime.now(),
      );

  Future<void> _next() async {
    if (!(_forms[_step].currentState?.validate() ?? true)) return;
    if (_step < _steps - 1) {
      setState(() => _step++);
      return;
    }
    setState(() => _saving = true);
    final actions = ref.read(tankActionsProvider);
    if (_isEdit) {
      await actions.updateTank(_draft());
      if (mounted) {
        showSnack(context, S.saved);
        context.pop();
      }
    } else {
      await actions.createTank(_draft());
      if (mounted) {
        showSnack(context, S.tankCreated);
        context.go(Routes.waterSeg(2));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isEdit && !_loaded) {
      final a = ref.watch(aquariumByIdProvider(widget.editAquariumId!));
      if (a != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || _loaded) return;
          setState(() {
            _load(a);
            _loaded = true;
          });
        });
      }
    }
    final titles = [S.tankType, S.dimensions, S.equipment, S.summary];
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? S.editTank : S.addTank)),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${S.stepOf(_step + 1, _steps)} • ${titles[_step]}',
                      style: context.text.labelLarge?.copyWith(color: context.colors.primary)),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(value: (_step + 1) / _steps, borderRadius: BorderRadius.circular(4)),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Form(key: _forms[_step], child: _buildStep(context)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  if (_step > 0)
                    Expanded(
                      child: OutlinedButton(onPressed: () => setState(() => _step--), child: const Text(S.back)),
                    ),
                  if (_step > 0) const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      key: const Key('wizard_next'),
                      onPressed: _saving ? null : _next,
                      child: Text(_step == _steps - 1 ? (_isEdit ? S.save : S.addTank) : S.next),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(BuildContext context) => switch (_step) {
        0 => _stepBasics(context),
        1 => _stepDimensions(context),
        2 => _stepEquipment(context),
        _ => _stepSummary(context),
      };

  Widget _stepBasics(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            key: const Key('tank_name_field'),
            controller: _name,
            decoration: const InputDecoration(labelText: S.tankName, hintText: S.tankNameHint),
            validator: _required,
          ),
          const SizedBox(height: 18),
          Text(S.tankType, style: context.text.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in TankType.values)
                ChoiceChip(
                  label: Text(t.pl),
                  selected: _type == t,
                  onSelected: (_) => setState(() {
                    _type = t;
                    if (t == TankType.quarantine) {
                      _filter.text = 'Filtr gąbkowy';
                      _plants = PlantDensity.none;
                    }
                    if (t == TankType.planted) _co2 = true;
                  }),
                ),
            ],
          ),
          const SizedBox(height: 18),
          Text(S.cycling, style: context.text.titleSmall),
          const SizedBox(height: 8),
          SegmentedButton<CyclingStatus>(
            segments: [for (final c in CyclingStatus.values) ButtonSegment(value: c, label: Text(c.short))],
            selected: {_cycling},
            onSelectionChanged: (s) => setState(() => _cycling = s.first),
          ),
          const SizedBox(height: 18),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event),
            title: const Text(S.setupDate),
            subtitle: Text(S.date(_setup)),
            trailing: const Icon(Icons.edit_calendar),
            onTap: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: _setup,
                firstDate: DateTime(2000),
                lastDate: DateTime.now(),
              );
              if (d != null) setState(() => _setup = d);
            },
          ),
        ],
      );

  Widget _stepDimensions(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: _numField(_l, '${S.length} (cm)')),
              const SizedBox(width: 10),
              Expanded(child: _numField(_w, '${S.width} (cm)')),
              const SizedBox(width: 10),
              Expanded(child: _numField(_h, '${S.height} (cm)')),
            ],
          ),
          const SizedBox(height: 18),
          GlassCard(
            child: Row(
              children: [
                Icon(Icons.water, color: context.colors.primary, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(S.volumeAuto, style: context.text.labelMedium),
                      Text('${_gross.toStringAsFixed(0)} l brutto', style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                      Text(S.netVolumeNote, style: context.text.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _numField(_net, S.volumeNet),
        ],
      );

  Widget _stepEquipment(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(controller: _filter, decoration: const InputDecoration(labelText: S.filter), validator: _required),
          const SizedBox(height: 12),
          _numField(_heater, S.heater),
          const SizedBox(height: 4),
          SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text(S.co2), value: _co2, onChanged: (v) => setState(() => _co2 = v)),
          Text('${S.lighting}: ${_light.toStringAsFixed(0)} h', style: context.text.titleSmall),
          Slider(value: _light, min: 0, max: 14, divisions: 14, label: '${_light.round()} h', onChanged: (v) => setState(() => _light = v)),
          TextFormField(controller: _substrate, decoration: const InputDecoration(labelText: S.substrate)),
          const SizedBox(height: 14),
          Text(S.plants, style: context.text.titleSmall),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            children: [
              for (final p in PlantDensity.values)
                ChoiceChip(label: Text(p.pl), selected: _plants == p, onSelected: (_) => setState(() => _plants = p)),
            ],
          ),
          const SizedBox(height: 14),
          Text(S.waterSource, style: context.text.titleSmall),
          RadioGroup<WaterSource>(
            groupValue: _water,
            onChanged: (v) => setState(() => _water = v ?? _water),
            child: Column(
              children: [
                for (final w in WaterSource.values)
                  RadioListTile<WaterSource>(contentPadding: EdgeInsets.zero, value: w, title: Text(w.pl)),
              ],
            ),
          ),
          TextFormField(controller: _feeding, decoration: const InputDecoration(labelText: S.feeding)),
          const SizedBox(height: 6),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text(S.monitoring247),
            value: _monitoring,
            onChanged: (v) => setState(() => _monitoring = v),
          ),
          TextFormField(
            controller: _rtsp,
            decoration: const InputDecoration(labelText: '${S.rtspUrl} (${S.optional})', hintText: 'rtsp://192.168.1.50:554/stream1'),
          ),
        ],
      );

  Widget _stepSummary(BuildContext context) {
    final d = _draft();
    Widget row(String k, String v) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 130, child: Text(k, style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant))),
              Expanded(child: Text(v, style: context.text.bodyMedium)),
            ],
          ),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(d.name, style: context.text.titleLarge),
              const SizedBox(height: 8),
              row(S.tankType, d.tankType.pl),
              row(S.dimensions, '${d.lengthCm.round()} × ${d.widthCm.round()} × ${d.heightCm.round()} cm'),
              row(S.volumeNet, '${d.volumeLiters.round()} l'),
              row(S.filter, d.filterDescription),
              row(S.heater, '${d.heaterWattage} W'),
              row(S.co2, d.co2Enabled ? S.yes : S.no),
              row(S.lighting, '${d.lightingHoursPerDay.round()} h'),
              row(S.plants, d.plantDensity.pl),
              row(S.waterSource, d.waterSource.pl),
              row(S.feeding, d.feedingSchedule),
              row(S.cycling, d.cyclingStatus.pl),
              row(S.monitoring247, d.is24x7MonitoringEnabled ? S.yes : S.no),
            ],
          ),
        ),
        if (!_isEdit) ...[
          const SizedBox(height: 14),
          GlassCard(
            color: context.colors.primary.withValues(alpha: 0.08),
            child: Row(
              children: [
                Icon(Icons.auto_awesome, color: context.colors.primary),
                const SizedBox(width: 12),
                const Expanded(child: Text(S.wizardSensorsNote)),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _numField(TextEditingController c, String label) => TextFormField(
        controller: c,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(labelText: label),
        validator: _positive,
      );
}

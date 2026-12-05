import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/adapters/remote_stubs/remote_contracts.dart';
import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../aquariums/application/tank_actions.dart';

/// Connected sensors with status, calibration countdown and Phase 2 config.
class SensorsView extends ConsumerWidget {
  const SensorsView({super.key, required this.aquarium});
  final Aquarium aquarium;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sensors = ref.watch(sensorsProvider(aquarium.id)).value ?? const <SensorDevice>[];
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        SectionHeader(
          '${S.connectedSensors} (${sensors.length})',
          icon: Icons.sensors,
          trailing: TextButton.icon(
            key: const Key('add_sensor'),
            onPressed: () => _addSensor(context, ref),
            icon: const Icon(Icons.add, size: 18),
            label: const Text(S.addSensor),
          ),
        ),
        if (sensors.isEmpty) const EmptyState(icon: Icons.sensors_off, message: S.noSensors),
        for (final s in sensors) ...[
          SensorCard(sensor: s),
          const SizedBox(height: 10),
        ],
      ],
    );
  }

  Future<void> _addSensor(BuildContext context, WidgetRef ref) async {
    var type = SensorType.temperature;
    final name = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, setState) => AlertDialog(
          title: const Text(S.addSensor),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            DropdownButtonFormField<SensorType>(
              initialValue: type,
              decoration: const InputDecoration(labelText: S.sensorType),
              items: [for (final t in SensorType.values) DropdownMenuItem(value: t, child: Text(t.pl))],
              onChanged: (v) => setState(() => type = v ?? type),
            ),
            const SizedBox(height: 8),
            TextField(controller: name, decoration: const InputDecoration(labelText: S.sensorName)),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text(S.cancel)),
            FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text(S.add)),
          ],
        ),
      ),
    );
    if (ok == true) {
      await ref.read(waterSensorActionsProvider).addSensor(aquarium.id, type, name.text.trim(), aquarium.tankType);
    }
    name.dispose();
  }
}

IconData sensorIcon(SensorType t) => switch (t) {
      SensorType.temperature => Icons.thermostat,
      SensorType.phProbe => Icons.science_outlined,
      SensorType.tdsEc => Icons.grain,
      SensorType.waterLevel => Icons.height,
      SensorType.leakDetector => Icons.water_damage_outlined,
      SensorType.ipCamera => Icons.videocam_outlined,
      SensorType.smartFeeder => Icons.restaurant,
      SensorType.heaterController => Icons.local_fire_department_outlined,
      SensorType.filterFlow => Icons.cyclone,
    };

class SensorCard extends ConsumerWidget {
  const SensorCard({super.key, required this.sensor});
  final SensorDevice sensor;

  Color _statusColor(BuildContext context) => switch (sensor.status) {
        SensorStatus.online => context.status.healthy,
        SensorStatus.offline => context.status.critical,
        SensorStatus.needsCalibration || SensorStatus.lowBattery => context.status.warning,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = sensor;
    final now = ref.watch(clockProvider)();
    final color = _statusColor(context);
    final due = s.nextCalibrationDue;
    final overdue = due != null && due.isBefore(now);
    final valueText = s.currentValue == null
        ? '—'
        : '${s.currentValue!.toStringAsFixed(s.currentValue!.abs() >= 100 ? 0 : (s.sensorType == SensorType.phProbe ? 2 : 1))} ${s.unit}';
    return GlassCard(
      key: Key('sensor_${s.id}'),
      borderColor: s.status == SensorStatus.online ? null : color.withValues(alpha: 0.7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: color.withValues(alpha: 0.15),
              child: Icon(sensorIcon(s.sensorType), color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.namePl, style: context.text.titleSmall),
                Text(s.sensorType.pl, style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
              ]),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(valueText, style: context.text.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              StatusBadge(label: s.status.pl, color: color, dense: true),
            ]),
            PopupMenuButton<String>(
              onSelected: (v) async {
                switch (v) {
                  case 'config':
                    await showSensorConfigSheet(context, s);
                  case 'delete':
                    final ok = await confirmDialog(
                      context,
                      title: S.removeSensor,
                      message: S.removeSensorConfirm(s.namePl),
                      confirmLabel: S.delete,
                      destructive: true,
                    );
                    if (ok) await ref.read(waterSensorActionsProvider).deleteSensor(s);
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'config', child: Text(S.endpointConfig)),
                PopupMenuItem(value: 'delete', child: Text(S.removeSensor)),
              ],
            ),
          ]),
          const SizedBox(height: 10),
          Wrap(spacing: 14, runSpacing: 6, children: [
            _Meta(icon: Icons.link, label: S.connection, value: s.connectionMode.pl),
            _Meta(icon: Icons.schedule, label: S.lastSeen, value: S.ago(s.lastUpdatedAt, now)),
            if (s.batteryPct != null)
              _Meta(
                icon: s.batteryPct! < 20 ? Icons.battery_alert : Icons.battery_std,
                label: S.battery,
                value: S.pct(s.batteryPct!),
                color: s.batteryPct! < 20 ? context.status.warning : null,
              ),
            if (due != null)
              _Meta(
                icon: Icons.tune,
                label: S.nextCalibration,
                value: S.inDays(due, now),
                color: overdue ? context.status.warning : null,
              ),
          ]),
          if (s.status == SensorStatus.offline || (s.needsCalibrationSupport && (overdue || s.status == SensorStatus.needsCalibration)))
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(children: [
                if (s.status == SensorStatus.offline)
                  FilledButton.tonalIcon(
                    key: Key('reconnect_${s.id}'),
                    onPressed: () async {
                      await ref.read(waterSensorActionsProvider).reconnect(s);
                      if (context.mounted) showSnack(context, S.reconnected);
                    },
                    icon: const Icon(Icons.wifi_find),
                    label: const Text(S.reconnect),
                  ),
                if (s.status != SensorStatus.offline)
                  FilledButton.icon(
                    key: Key('calibrate_${s.id}'),
                    onPressed: () => showCalibrationSheet(context, s),
                    icon: const Icon(Icons.tune),
                    label: const Text(S.calibrateNow),
                  ),
              ]),
            )
          else if (s.needsCalibrationSupport)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => showCalibrationSheet(context, s),
                icon: const Icon(Icons.tune, size: 18),
                label: const Text(S.calibrateNow),
              ),
            ),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.label, required this.value, this.color});
  final IconData icon;
  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? context.colors.onSurfaceVariant;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 14, color: c),
      const SizedBox(width: 4),
      Text('$label: ', style: context.text.labelSmall?.copyWith(color: context.colors.onSurfaceVariant)),
      Flexible(
        child: Text(value,
            overflow: TextOverflow.ellipsis, style: context.text.labelSmall?.copyWith(color: color, fontWeight: FontWeight.w700)),
      ),
    ]);
  }
}

/// Guided calibration checklist; completes when all steps are ticked.
Future<void> showCalibrationSheet(BuildContext context, SensorDevice sensor) => showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => _CalibrationSheet(sensor: sensor),
    );

class _CalibrationSheet extends ConsumerStatefulWidget {
  const _CalibrationSheet({required this.sensor});
  final SensorDevice sensor;

  @override
  ConsumerState<_CalibrationSheet> createState() => _CalibrationSheetState();
}

class _CalibrationSheetState extends ConsumerState<_CalibrationSheet> {
  late final List<String> _steps = S.calibrationStepsFor(widget.sensor.sensorType);
  late final List<bool> _done = List.filled(_steps.length, false);
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    final all = _done.every((d) => d);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('${S.calibrateNow}: ${widget.sensor.namePl}', style: context.text.titleLarge),
          const SizedBox(height: 8),
          for (var i = 0; i < _steps.length; i++)
            CheckboxListTile(
              key: Key('cal_step_$i'),
              contentPadding: EdgeInsets.zero,
              value: _done[i],
              title: Text(S.stepOf(i + 1, _steps.length), style: context.text.labelMedium),
              subtitle: Text(_steps[i], style: context.text.bodyMedium),
              onChanged: (v) => setState(() => _done[i] = v ?? false),
            ),
          const SizedBox(height: 12),
          FilledButton.icon(
            key: const Key('cal_finish'),
            onPressed: !all || _saving
                ? null
                : () async {
                    setState(() => _saving = true);
                    await ref.read(waterSensorActionsProvider).calibrate(widget.sensor);
                    if (!context.mounted) return;
                    Navigator.pop(context);
                    showSnack(context, S.calibrationDone);
                  },
            icon: const Icon(Icons.check),
            label: const Text(S.finishCalibration),
          ),
        ],
      ),
    );
  }
}

/// Phase 2 connection settings (MQTT topic, RTSP/HTTP endpoint).
Future<void> showSensorConfigSheet(BuildContext context, SensorDevice sensor) => showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => _SensorConfigSheet(sensor: sensor),
    );

class _SensorConfigSheet extends ConsumerStatefulWidget {
  const _SensorConfigSheet({required this.sensor});
  final SensorDevice sensor;

  @override
  ConsumerState<_SensorConfigSheet> createState() => _SensorConfigSheetState();
}

class _SensorConfigSheetState extends ConsumerState<_SensorConfigSheet> {
  late final _name = TextEditingController(text: widget.sensor.namePl);
  late final _topic = TextEditingController(
    text: widget.sensor.mqttTopicPlaceholder ?? MqttSensorPayload.topicFor(widget.sensor.aquariumId, widget.sensor.sensorType),
  );
  late final _url = TextEditingController(text: widget.sensor.endpointUrl ?? '');
  late ConnectionMode _mode = widget.sensor.connectionMode;

  @override
  void dispose() {
    _name.dispose();
    _topic.dispose();
    _url.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(S.endpointConfig, style: context.text.titleLarge),
            const SizedBox(height: 6),
            Text(S.endpointHint, style: context.text.bodySmall),
            const SizedBox(height: 14),
            TextField(controller: _name, decoration: const InputDecoration(labelText: S.sensorName, border: OutlineInputBorder())),
            const SizedBox(height: 10),
            DropdownButtonFormField<ConnectionMode>(
              initialValue: _mode,
              decoration: const InputDecoration(labelText: S.connection, border: OutlineInputBorder()),
              items: [for (final m in ConnectionMode.values) DropdownMenuItem(value: m, child: Text(m.pl))],
              onChanged: (v) => setState(() => _mode = v ?? _mode),
            ),
            const SizedBox(height: 10),
            TextField(controller: _topic, decoration: const InputDecoration(labelText: S.mqttTopic, border: OutlineInputBorder())),
            const SizedBox(height: 10),
            TextField(
              controller: _url,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(labelText: S.endpointUrl, hintText: 'rtsp://192.168.1.20:554/stream', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () async {
                await ref.read(waterSensorActionsProvider).saveSensor(widget.sensor.copyWith(
                      namePl: _name.text.trim().isEmpty ? null : _name.text.trim(),
                      connectionMode: _mode,
                      mqttTopicPlaceholder: _topic.text.trim(),
                      endpointUrl: _url.text.trim(),
                    ));
                if (!context.mounted) return;
                Navigator.pop(context);
                showSnack(context, S.saved);
              },
              icon: const Icon(Icons.save),
              label: const Text(S.save),
            ),
          ],
        ),
      ),
    );
  }
}

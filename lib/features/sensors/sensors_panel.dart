import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/domain/models.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

const _uuid = Uuid();

/// Feature 9A: Connected Sensors Live Telemetry & Calibration Panel.
class SensorsPanel extends ConsumerWidget {
  const SensorsPanel({super.key, required this.bundle});

  final TankBundle bundle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sensors = bundle.sensors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Podłączone sensory (${sensors.length})',
          trailing: Wrap(
            spacing: 6,
            children: [
              IconButton(
                tooltip: 'Odśwież odczyty sensorów',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.refresh_rounded, size: 20),
                onPressed: () async {
                  await ref
                      .read(appActionsProvider)
                      .refreshSimulatedSensors(bundle.aquarium.id);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Zaktualizowano odczyty podłączonych sensorów.'),
                    ),
                  );
                },
              ),
              FilledButton.tonalIcon(
                style: FilledButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                ),
                onPressed: () => _showAddSensorDialog(context, ref),
                icon: const Icon(Icons.add_rounded, size: 16),
                label: const Text('Dodaj sensor'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        if (sensors.isEmpty)
          const GlassCard(
            child: Text(
              'Brak podłączonych sensorów. Dodaj czujnik symulowany lub skonfiguruj temat MQTT (ESP32).',
            ),
          )
        else
          ...sensors.map((sensor) {
            final statusColor = switch (sensor.status) {
              SensorStatus.online => AppColors.healthy,
              SensorStatus.offline => AppColors.critical,
              SensorStatus.needsCalibration => AppColors.warning,
              SensorStatus.lowBattery => AppColors.warning,
            };

            final needsCal = sensor.status == SensorStatus.needsCalibration ||
                (sensor.nextCalibrationDue != null &&
                    sensor.nextCalibrationDue!.isBefore(DateTime.now()));
            final staleMinutes =
                DateTime.now().difference(sensor.lastUpdatedAt).inMinutes;
            final hasOutage =
                sensor.status == SensorStatus.offline || staleMinutes >= 15;
            final ackedIds = ref.watch(acknowledgedOutageDevicesProvider);
            final isAcked = ackedIds.contains(sensor.id);

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlassCard(
                borderColor: !hasOutage && sensor.status == SensorStatus.online
                    ? null
                    : (hasOutage ? AppColors.critical : statusColor)
                        .withValues(alpha: 0.65),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            sensor.namePl,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        StatusBadge(
                          label: hasOutage &&
                                  sensor.status == SensorStatus.online
                              ? 'Brak sygnału (${staleMinutes}m)'
                              : AppStrings.sensorStatusLabel(sensor.status),
                          color: hasOutage ? AppColors.critical : statusColor,
                          pulsing: !hasOutage &&
                              sensor.status == SensorStatus.online,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        if (sensor.currentValue != null)
                          Text(
                            '${sensor.currentValue!.toStringAsFixed(sensor.sensorType == SensorType.phProbe ? 2 : 1)} ${sensor.unit}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primaryTeal,
                            ),
                          ),
                        const Spacer(),
                        StatusBadge(
                          label: AppStrings.sensorConnectionLabel(
                            sensor.connectionMode,
                          ),
                          color: AppColors.secondaryCyan,
                        ),
                        if (sensor.batteryPct != null) ...[
                          const SizedBox(width: 6),
                          Text(
                            '🔋 ${sensor.batteryPct}%',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Ostatni sygnał: ${formatTimeAgoPl(sensor.lastUpdatedAt)} • '
                      'Typ: ${AppStrings.sensorTypeLabel(sensor.sensorType)}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (hasOutage) ...[
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.critical.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColors.critical.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.wifi_off_rounded,
                                  size: 16,
                                  color: AppColors.critical,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    'Problem łączności urządzenia (nie awaria akwarium)',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.critical,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Urządzenie w „${bundle.aquarium.name}” przestało raportować (${formatTimeAgoPl(sensor.lastUpdatedAt)}). Brak danych nie oznacza, że parametry są w normie — sprawdź zasilanie/Wi-Fi lub wykonaj test ręczny.',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                if (!isAcked)
                                  OutlinedButton.icon(
                                    style: OutlinedButton.styleFrom(
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    onPressed: () {
                                      ref
                                          .read(appActionsProvider)
                                          .acknowledgeDeviceOutage(sensor.id);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Potwierdzono przerwę urządzenia „${sensor.namePl}”.',
                                          ),
                                        ),
                                      );
                                    },
                                    icon: const Icon(Icons.check_rounded, size: 15),
                                    label: const Text('Potwierdź przerwę'),
                                  )
                                else
                                  const StatusBadge(
                                    label: 'Przerwa potwierdzona',
                                    color: AppColors.secondaryCyan,
                                  ),
                                FilledButton.tonalIcon(
                                  style: FilledButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  onPressed: () async {
                                    await ref
                                        .read(appActionsProvider)
                                        .reconnectSensor(sensor);
                                    if (!context.mounted) return;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Przywrócono łączność z „${sensor.namePl}” — dane znów spływają.',
                                        ),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.wifi_rounded, size: 15),
                                  label: const Text('Przywróć łączność'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                    if (sensor.mqttTopicPlaceholder.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Endpoint Etap 2: ${sensor.mqttTopicPlaceholder}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontFamily: 'monospace',
                              fontSize: 10.5,
                            ),
                      ),
                    ],
                    if (sensor.nextCalibrationDue != null) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            needsCal
                                ? Icons.warning_amber_rounded
                                : Icons.verified_outlined,
                            size: 15,
                            color: needsCal
                                ? AppColors.warning
                                : AppColors.healthy,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              needsCal
                                  ? 'Wymagana kalibracja sondy!'
                                  : 'Następna kalibracja za ${sensor.nextCalibrationDue!.difference(DateTime.now()).inDays} dni',
                              style: TextStyle(
                                fontSize: 12,
                                color: needsCal
                                    ? AppColors.warning
                                    : AppColors.healthy,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          FilledButton.tonal(
                            style: FilledButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                            ),
                            onPressed: () async {
                              await ref
                                  .read(appActionsProvider)
                                  .calibrateSensor(sensor.id);
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Skalibrowano "${sensor.namePl}"! Następna kalibracja za 30 dni.',
                                  ),
                                ),
                              );
                            },
                            child: const Text('Kalibruj teraz'),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Future<void> _showAddSensorDialog(BuildContext context, WidgetRef ref) async {
    final nameCtrl = TextEditingController();
    final topicCtrl = TextEditingController(
      text: 'aquasense/${bundle.aquarium.id}/sensors/temperature',
    );
    var selectedType = SensorType.temperature;
    var selectedMode = SensorConnectionMode.simulated;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Dodaj nowy sensor'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nazwa czujnika (np. Sonda pH ESP32)',
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<SensorType>(
                  initialValue: selectedType,
                  decoration: const InputDecoration(labelText: 'Typ sensora'),
                  items: SensorType.values
                      .map(
                        (t) => DropdownMenuItem(
                          value: t,
                          child: Text(AppStrings.sensorTypeLabel(t)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) {
                      setDialogState(() {
                        selectedType = v;
                        topicCtrl.text =
                            'aquasense/${bundle.aquarium.id}/sensors/${v.name}';
                      });
                    }
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<SensorConnectionMode>(
                  initialValue: selectedMode,
                  decoration:
                      const InputDecoration(labelText: 'Tryb połączenia'),
                  items: SensorConnectionMode.values
                      .map(
                        (m) => DropdownMenuItem(
                          value: m,
                          child: Text(AppStrings.sensorConnectionLabel(m)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => selectedMode = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: topicCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Temat MQTT / URL RTSP (Etap 2)',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text(AppStrings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text(AppStrings.add),
            ),
          ],
        ),
      ),
    );

    if (saved != true) return;
    final unit = switch (selectedType) {
      SensorType.temperature || SensorType.heaterController => '°C',
      SensorType.phProbe => 'pH',
      SensorType.tdsEc => 'ppm',
      SensorType.filterFlow => 'l/h',
      SensorType.ipCamera => 'kl./2s',
      _ => 'OK',
    };
    final now = DateTime.now();
    await ref.read(appActionsProvider).addSensor(
          SensorDevice(
            id: 'sen_${_uuid.v4()}',
            aquariumId: bundle.aquarium.id,
            namePl: nameCtrl.text.trim().isEmpty
                ? AppStrings.sensorTypeLabel(selectedType)
                : nameCtrl.text.trim(),
            sensorType: selectedType,
            connectionMode: selectedMode,
            status: SensorStatus.online,
            currentValue: selectedType == SensorType.phProbe ? 7.0 : 24.5,
            unit: unit,
            batteryPct: 100,
            lastUpdatedAt: now,
            lastCalibratedAt:
                selectedType == SensorType.phProbe ? now : null,
            nextCalibrationDue: selectedType == SensorType.phProbe
                ? now.add(const Duration(days: 30))
                : null,
            mqttTopicPlaceholder: topicCtrl.text.trim(),
          ),
        );
  }
}

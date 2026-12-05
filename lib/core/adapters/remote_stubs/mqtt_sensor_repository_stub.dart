import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../domain/models.dart';
import '../../localization/app_strings.dart';
import '../../ports/sensor_telemetry_repository.dart';

/// Typed MQTT payload contract for ESP32 / Home Assistant IoT aquarium sensors.
/// Topic format: `aquasense/{tankId}/sensors/{sensorType}`
class MqttSensorPayload {
  const MqttSensorPayload({
    required this.tankId,
    required this.sensorType,
    required this.value,
    required this.unit,
    required this.recordedAt,
    this.batteryPct,
    this.rssiDbm,
  });

  final String tankId;
  final SensorType sensorType;
  final double value;
  final String unit;
  final DateTime recordedAt;
  final int? batteryPct;
  final int? rssiDbm;

  String get topic => 'aquasense/$tankId/sensors/${sensorType.name}';

  factory MqttSensorPayload.fromJson(Map<String, dynamic> json) {
    return MqttSensorPayload(
      tankId: json['tankId'] as String,
      sensorType: SensorType.values.byName(json['sensorType'] as String),
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
      recordedAt: DateTime.parse(json['recordedAt'] as String),
      batteryPct: json['batteryPct'] as int?,
      rssiDbm: json['rssiDbm'] as int?,
    );
  }
}

/// Phase 2 MQTT/Backend IoT Sensor Repository.
/// Fetches live MQTT-ingested sensors from `GET <backendBaseUrl>/api/v1/tanks/{id}/sensors`
/// and falls back cleanly to local [fallback] when offline or unconfigured.
class MqttSensorRepositoryStub implements SensorTelemetryRepository {
  MqttSensorRepositoryStub({
    required this.config,
    required this.fallback,
    http.Client? httpClient,
  }) : _client = httpClient ?? http.Client();

  final AppBackendConfig config;
  final SensorTelemetryRepository fallback;
  final http.Client _client;

  @override
  Future<List<SensorDevice>> fetchSensors(String aquariumId) async {
    final localSensors = await fallback.fetchSensors(aquariumId);
    if (!config.useProductionBackend || config.backendBaseUrl.isEmpty) {
      return localSensors;
    }

    try {
      final uri = Uri.parse(
        '${config.backendBaseUrl}/api/v1/tanks/$aquariumId/sensors',
      );
      final resp = await _client.get(
        uri,
        headers: {
          if (config.effectiveAuthToken.isNotEmpty)
            'Authorization': 'Bearer ${config.effectiveAuthToken}',
        },
      ).timeout(const Duration(seconds: 5));

      if (resp.statusCode == 200) {
        final rawList = jsonDecode(resp.body) as List<dynamic>;
        if (rawList.isEmpty) return localSensors;
        return rawList.map((entry) {
          final map = entry as Map<String, dynamic>;
          final type = SensorType.values.byName(map['sensorType'] as String);
          final status = SensorStatus.values.byName(
            map['status'] as String? ?? 'online',
          );
          return SensorDevice(
            id: 'mqtt_${aquariumId}_${type.name}',
            aquariumId: aquariumId,
            namePl: '${AppStrings.sensorTypeLabel(type)} (MQTT)',
            sensorType: type,
            connectionMode: SensorConnectionMode.mqtt,
            status: status,
            currentValue: (map['value'] as num?)?.toDouble(),
            unit: map['unit'] as String? ?? '',
            batteryPct: map['batteryPct'] as int?,
            lastUpdatedAt: DateTime.parse(map['recordedAt'] as String),
            mqttTopicPlaceholder: map['mqttTopic'] as String? ?? '',
          );
        }).toList();
      }
    } catch (_) {
      // Offline-safe fallback to local SQLite sensors
    }
    return localSensors;
  }

  @override
  Future<void> saveSensor(SensorDevice sensor) {
    return fallback.saveSensor(sensor);
  }

  @override
  Future<void> calibrateSensor(String sensorId) {
    return fallback.calibrateSensor(sensorId);
  }

  @override
  Stream<WaterReading> watchLiveWaterTelemetry({
    required String aquariumId,
    required WaterReading seedReading,
  }) {
    return fallback.watchLiveWaterTelemetry(
      aquariumId: aquariumId,
      seedReading: seedReading,
    );
  }
}

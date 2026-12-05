import '../domain/models.dart';

/// Abstract port for sensor telemetry ingestion & calibration (Phase 1 Simulated vs Phase 2 MQTT/BLE).
abstract interface class SensorTelemetryRepository {
  Future<List<SensorDevice>> fetchSensors(String aquariumId);

  Future<void> saveSensor(SensorDevice sensor);

  Future<void> calibrateSensor(String sensorId);

  /// Emits periodic live telemetry snapshots for the active aquarium.
  Stream<WaterReading> watchLiveWaterTelemetry({
    required String aquariumId,
    required WaterReading seedReading,
  });
}

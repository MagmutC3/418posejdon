import '../domain/entities.dart';

/// Port: live sensor telemetry.
///
/// Phase 1: `SimulatedSensorRepository` writes noisy readings into SQLite.
/// Phase 2: `MqttSensorRepositoryStub` subscribes to
/// `aquasense/{tankId}/sensors/{sensorType}` (ESP32 / Home Assistant).
abstract interface class SensorTelemetryRepository {
  bool get isRunning;

  /// Starts ingesting telemetry for all aquariums.
  Future<void> start();
  Future<void> stop();

  /// Forces a single ingestion cycle (used by tests and "Odśwież").
  Future<List<WaterReading>> tick();
}

import 'dart:async';
import 'dart:math' as math;

import '../../database/app_database.dart';
import '../../domain/models.dart';
import '../../ports/sensor_telemetry_repository.dart';

/// Phase 1 SensorTelemetryRepository backed by Drift SQLite with realistic telemetry simulation.
class SimulatedSensorRepository implements SensorTelemetryRepository {
  SimulatedSensorRepository(this._db);

  final AppDatabase _db;

  @override
  Future<List<SensorDevice>> fetchSensors(String aquariumId) {
    return _db.getSensors(aquariumId);
  }

  @override
  Future<void> saveSensor(SensorDevice sensor) {
    return _db.upsertSensor(sensor);
  }

  @override
  Future<void> calibrateSensor(String sensorId) async {
    final tanks = await _db.getAllAquariums();
    for (final tank in tanks) {
      final sensors = await _db.getSensors(tank.id);
      for (final s in sensors) {
        if (s.id == sensorId) {
          final now = DateTime.now();
          await _db.upsertSensor(
            s.copyWith(
              status: SensorStatus.online,
              lastUpdatedAt: now,
              lastCalibratedAt: now,
              nextCalibrationDue: now.add(const Duration(days: 30)),
            ),
          );
          // Also mark any linked calibration To-Do as completed
          final todos = await _db.getSensorTodos(tank.id);
          for (final todo in todos) {
            if (todo.linkedSensorId == sensorId &&
                todo.category == SensorTodoCategory.calibration &&
                !todo.isCompleted) {
              await _db.upsertSensorTodo(todo.copyWith(isCompleted: true));
            }
          }
          return;
        }
      }
    }
  }

  @override
  Stream<WaterReading> watchLiveWaterTelemetry({
    required String aquariumId,
    required WaterReading seedReading,
  }) {
    final rng = math.Random(aquariumId.hashCode);
    var tick = 0;
    return Stream.periodic(const Duration(seconds: 15), (_) {
      tick++;
      final deltaT = (rng.nextDouble() - 0.5) * 0.14;
      final deltaPh = (rng.nextDouble() - 0.5) * 0.04;
      return seedReading.copyWith(
        id: 'live_${aquariumId}_$tick',
        recordedAt: DateTime.now(),
        source: ReadingSource.sensor,
        tempC: double.parse((seedReading.tempC + deltaT).toStringAsFixed(1)),
        ph: double.parse((seedReading.ph + deltaPh).toStringAsFixed(2)),
      );
    });
  }
}

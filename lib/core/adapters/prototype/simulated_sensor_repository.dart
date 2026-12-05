import 'dart:async';
import 'dart:math' as math;

import '../../database/app_database.dart';
import '../../domain/entities.dart';
import '../../domain/enums.dart';
import '../../ports/sensor_telemetry_repository.dart';

/// Simulated live telemetry: every [liveInterval] it nudges live sensor values
/// (temperature, pH, TDS) and every [readingEvery] ticks it stores a new
/// water reading and triggers analysis. Offline sensors are left untouched.
class SimulatedSensorRepository implements SensorTelemetryRepository {
  SimulatedSensorRepository({
    required this.db,
    required this.now,
    required this.newId,
    required this.onNewReadings,
    this.liveInterval = const Duration(seconds: 5),
    this.readingEvery = 60,
    int seed = 7,
  }) : _rnd = math.Random(seed);

  final AppDatabase db;
  final DateTime Function() now;
  final String Function() newId;
  final Future<void> Function(List<String> aquariumIds) onNewReadings;
  final Duration liveInterval;
  final int readingEvery;
  final math.Random _rnd;

  Timer? _timer;
  int _ticks = 0;

  @override
  bool get isRunning => _timer != null;

  @override
  Future<void> start() async {
    _timer ??= Timer.periodic(liveInterval, (_) => _onTick());
  }

  @override
  Future<void> stop() async {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> _onTick() async {
    _ticks++;
    try {
      if (_ticks % readingEvery == 0) {
        await tick();
      } else {
        await _nudgeSensors();
      }
    } catch (_) {
      // Database may be closing (e.g. during reset) – skip this tick.
    }
  }

  double _j(double amp) => (_rnd.nextDouble() * 2 - 1) * amp;

  Future<void> _nudgeSensors() async {
    final t = now();
    for (final s in await db.sensorDao.getAll()) {
      if (s.status == SensorStatus.offline || s.connectionMode != ConnectionMode.simulated) continue;
      final v = s.currentValue;
      double? next;
      switch (s.sensorType) {
        case SensorType.temperature:
          next = v == null ? null : v + _j(0.03);
        case SensorType.phProbe:
          next = v == null ? null : v + _j(0.01);
        case SensorType.tdsEc:
          next = v == null ? null : v + _j(0.8);
        case SensorType.filterFlow:
          next = v == null ? null : v + _j(5);
        default:
          next = v;
      }
      var status = s.status;
      if (status == SensorStatus.online && s.nextCalibrationDue != null && s.nextCalibrationDue!.isBefore(t)) {
        status = SensorStatus.needsCalibration;
      }
      await db.sensorDao.upsert(s.copyWith(currentValue: next, lastUpdatedAt: t, status: status));
    }
  }

  /// Stores one new reading per aquarium derived from the latest reading and
  /// live sensor values, then triggers analysis.
  @override
  Future<List<WaterReading>> tick() async {
    final t = now();
    final out = <WaterReading>[];
    for (final a in await db.aquariumDao.getAll()) {
      final last = await db.waterDao.getLatest(a.id);
      if (last == null) continue;
      final sensors = await db.sensorDao.getFor(a.id);
      double? live(SensorType type) {
        final s = sensors.where((x) => x.sensorType == type && x.status != SensorStatus.offline).firstOrNull;
        return s?.currentValue;
      }

      final tempOffline = sensors.any((s) => s.sensorType == SensorType.temperature && s.status == SensorStatus.offline);
      double? n(double? v, double amp, {double min = 0}) => v == null ? null : math.max(min, v + _j(amp));
      final r = last.withValues(
        id: newId(),
        recordedAt: t,
        source: ReadingSource.sensor,
        values: {
          WaterParam.temp: tempOffline ? last.tempC : (live(SensorType.temperature) ?? n(last.tempC, 0.05)),
          WaterParam.ph: live(SensorType.phProbe) ?? n(last.ph, 0.02),
          WaterParam.tds: live(SensorType.tdsEc) ?? n(last.tdsPpm, 1),
          WaterParam.nh3: n(last.nh3MgL, 0.002),
          WaterParam.no2: n(last.no2MgL, 0.003),
          WaterParam.no3: n(last.no3MgL, 0.1),
          WaterParam.o2: n(last.dissolvedO2MgL, 0.08),
          WaterParam.co2: n(last.co2Ppm, 0.5),
        },
      );
      await db.waterDao.insert(r);
      out.add(r);
    }
    if (out.isNotEmpty) await onNewReadings(out.map((r) => r.aquariumId).toList());
    return out;
  }
}

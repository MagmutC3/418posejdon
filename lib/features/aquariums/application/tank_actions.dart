import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../sensors/domain/sensor_templates.dart';

/// Use cases for aquariums and their inhabitants.
class TankActions {
  TankActions(this.ref);
  final Ref ref;

  DateTime get _now => ref.read(clockProvider)();
  String _id() => ref.read(idGeneratorProvider)();

  Future<Aquarium> createTank(Aquarium draft) async {
    final db = ref.read(databaseProvider);
    final now = _now;
    final a = Aquarium(
      id: _id(),
      name: draft.name,
      tankType: draft.tankType,
      volumeLiters: draft.volumeLiters,
      lengthCm: draft.lengthCm,
      widthCm: draft.widthCm,
      heightCm: draft.heightCm,
      setupDate: draft.setupDate,
      cyclingStatus: draft.cyclingStatus,
      filterDescription: draft.filterDescription,
      heaterWattage: draft.heaterWattage,
      co2Enabled: draft.co2Enabled,
      lightingHoursPerDay: draft.lightingHoursPerDay,
      substrateType: draft.substrateType,
      plantDensity: draft.plantDensity,
      waterSource: draft.waterSource,
      feedingSchedule: draft.feedingSchedule,
      cameraSourceMode: draft.cameraSourceMode,
      rtspUrl: draft.rtspUrl,
      is24x7MonitoringEnabled: draft.is24x7MonitoringEnabled,
      createdAt: now,
    );
    await db.aquariumDao.upsert(a);

    // Default simulated sensors + tailored sensor to-do list.
    for (final type in SensorTemplates.defaultSensorTypes(a.tankType)) {
      await db.sensorDao.upsert(SensorTemplates.newSensor(
        id: _id(),
        aquariumId: a.id,
        type: type,
        now: now,
        value: SensorTemplates.defaultValue(type, a.tankType),
        mode: type == SensorType.ipCamera ? ConnectionMode.rtsp : ConnectionMode.simulated,
      ).copyWith(endpointUrl: type == SensorType.ipCamera ? a.rtspUrl : null));
    }
    await db.sensorTodoDao.insertAll(SensorTemplates.todosFor(
      aquariumId: a.id,
      type: a.tankType,
      co2Enabled: a.co2Enabled,
      now: now,
      newId: _id,
    ));

    // Baseline reading so the dashboard has values immediately.
    final marine = a.isMarine;
    await db.waterDao.insert(WaterReading(
      id: _id(),
      aquariumId: a.id,
      recordedAt: now,
      source: ReadingSource.sensor,
      tempC: marine ? 25.5 : 24.5,
      ph: marine ? 8.2 : 7.0,
      nh3MgL: a.cyclingStatus == CyclingStatus.cycling ? 0.5 : 0.0,
      no2MgL: a.cyclingStatus == CyclingStatus.cycling ? 0.3 : 0.01,
      no3MgL: marine ? 5 : 10,
      ghDgh: marine ? null : 8,
      khDkh: marine ? 8.5 : 4,
      tdsPpm: marine ? null : 220,
      salinityPpt: marine ? 34 : null,
      dissolvedO2MgL: 7.5,
      co2Ppm: a.co2Enabled ? 20 : 6,
    ));

    ref.read(selectedAquariumIdProvider.notifier).select(a.id);
    await ref.read(analysisServiceProvider).evaluate(a.id, push: false);
    return a;
  }

  Future<void> updateTank(Aquarium a) async {
    await ref.read(databaseProvider).aquariumDao.upsert(a);
    await ref.read(analysisServiceProvider).evaluate(a.id, push: false);
  }

  Future<void> deleteTank(String id) async {
    final db = ref.read(databaseProvider);
    await db.aquariumDao.deleteById(id);
    final remaining = await db.aquariumDao.getAll();
    if (remaining.isNotEmpty) ref.read(selectedAquariumIdProvider.notifier).select(remaining.first.id);
  }

  /// Adds (or increases) a species in a tank, logs context and re-runs analysis.
  Future<void> addInhabitant(
    String aquariumId,
    FishSpecies species,
    int quantity, {
    DiscoverySource source = DiscoverySource.manual,
    double? confidence,
  }) async {
    final db = ref.read(databaseProvider);
    final existing = (await db.inhabitantDao.getFor(aquariumId)).where((i) => i.speciesId == species.id).firstOrNull;
    final now = _now;
    if (existing != null) {
      await db.inhabitantDao.upsert(existing.copyWith(quantity: existing.quantity + quantity));
    } else {
      await db.inhabitantDao.upsert(TankInhabitant(
        id: _id(),
        aquariumId: aquariumId,
        speciesId: species.id,
        quantity: quantity,
        addedAt: now,
        discoverySource: source,
        detectionConfidence: confidence,
        healthState: HealthState.healthy,
      ));
    }
    await db.contextDao.insert(UserContextLog(
      id: _id(),
      aquariumId: aquariumId,
      timestamp: now,
      category: ContextCategory.newInhabitant,
      titlePl: 'Dodano: ${species.polishName} ($quantity szt.)',
      detailsPl: source == DiscoverySource.videoAutoDetected
          ? 'Gatunek wykryty automatycznie na wideo (pewność ${((confidence ?? 0) * 100).round()}%).'
          : 'Dodano ręcznie do obsady.',
      metadataJson: jsonEncode({'speciesId': species.id, 'quantity': quantity, 'source': source.name}),
    ));
    await ref.read(analysisServiceProvider).evaluate(aquariumId, push: false);
  }

  Future<void> updateInhabitant(TankInhabitant i) async {
    await ref.read(databaseProvider).inhabitantDao.upsert(i);
    await ref.read(analysisServiceProvider).evaluate(i.aquariumId, push: false);
  }

  Future<void> removeInhabitant(TankInhabitant i) async {
    await ref.read(databaseProvider).inhabitantDao.deleteById(i.id);
    await ref.read(analysisServiceProvider).evaluate(i.aquariumId, push: false);
  }
}

final tankActionsProvider = Provider<TankActions>(TankActions.new);

/// Use cases for the context journal.
class ContextActions {
  ContextActions(this.ref);
  final Ref ref;

  Future<void> log(String aquariumId, ContextCategory category, String title, String details, {Map<String, dynamic>? meta}) async {
    await ref.read(databaseProvider).contextDao.insert(UserContextLog(
      id: ref.read(idGeneratorProvider)(),
      aquariumId: aquariumId,
      timestamp: ref.read(clockProvider)(),
      category: category,
      titlePl: title.isEmpty ? category.pl : title,
      detailsPl: details,
      metadataJson: meta == null ? null : jsonEncode(meta),
    ));
    await ref.read(analysisServiceProvider).evaluate(aquariumId, push: false);
  }

  /// Logs a water change and applies its dilution effect to the water model.
  Future<void> logWaterChange(String aquariumId, double pct, {String details = ''}) async {
    final db = ref.read(databaseProvider);
    final a = await db.aquariumDao.getById(aquariumId);
    if (a == null) return;
    final liters = a.volumeLiters * pct / 100;
    final now = ref.read(clockProvider)();
    await db.contextDao.insert(UserContextLog(
      id: ref.read(idGeneratorProvider)(),
      aquariumId: aquariumId,
      timestamp: now,
      category: ContextCategory.waterChange,
      titlePl: 'Podmiana wody ${pct.round()}% (${liters.toStringAsFixed(liters < 10 ? 1 : 0)} l)',
      detailsPl: details,
      metadataJson: jsonEncode({'pct': pct, 'liters': liters}),
    ));
    final last = await db.waterDao.getLatest(aquariumId);
    if (last != null) {
      final keep = 1 - pct / 100;
      double? dilute(double? v, double fresh) => v == null ? null : v * keep + fresh * (pct / 100);
      await db.waterDao.insert(last.withValues(
        id: ref.read(idGeneratorProvider)(),
        recordedAt: now.add(const Duration(seconds: 1)),
        source: ReadingSource.sensor,
        values: {
          WaterParam.nh3: dilute(last.nh3MgL, 0),
          WaterParam.no2: dilute(last.no2MgL, 0),
          WaterParam.no3: dilute(last.no3MgL, 4),
          WaterParam.tds: dilute(last.tdsPpm, a.waterSource == WaterSource.tap ? 230 : 160),
          WaterParam.o2: last.dissolvedO2MgL == null ? null : (last.dissolvedO2MgL! + 1.5 * pct / 50).clamp(0, 9.5),
        },
      ));
    }
    await ref.read(analysisServiceProvider).evaluate(aquariumId, push: false);
  }

  Future<void> answerQuestion(String aquariumId, ContextQuestion q, String answer) => log(
        aquariumId,
        ContextCategory.aiFollowupAnswer,
        q.questionPl,
        answer,
        meta: {'questionId': q.id, 'answer': answer},
      );

  Future<void> deleteLog(UserContextLog l) async {
    await ref.read(databaseProvider).contextDao.deleteById(l.id);
    await ref.read(analysisServiceProvider).evaluate(l.aquariumId, push: false);
  }
}

final contextActionsProvider = Provider<ContextActions>(ContextActions.new);

/// Use cases for water readings, sensors and sensor to-dos.
class WaterSensorActions {
  WaterSensorActions(this.ref);
  final Ref ref;

  Future<void> addReading(String aquariumId, Map<WaterParam, double?> values, ReadingSource source) async {
    final db = ref.read(databaseProvider);
    final now = ref.read(clockProvider)();
    final last = await db.waterDao.getLatest(aquariumId);
    final base = last ??
        WaterReading(id: '', aquariumId: aquariumId, recordedAt: now, source: source);
    // Merge: provided values override, missing values carry over from the last reading.
    await db.waterDao.insert(base.withValues(
      id: ref.read(idGeneratorProvider)(),
      recordedAt: now,
      source: source,
      values: {for (final e in values.entries) if (e.value != null) e.key: e.value},
    ));
    await ref.read(analysisServiceProvider).evaluate(aquariumId);
  }

  Future<void> calibrate(SensorDevice s) async {
    final now = ref.read(clockProvider)();
    final interval = SensorTemplates.calibrationInterval(s.sensorType) ?? const Duration(days: 90);
    await ref.read(databaseProvider).sensorDao.upsert(s.copyWith(
          status: (s.batteryPct ?? 100) < 20 ? SensorStatus.lowBattery : SensorStatus.online,
          lastCalibratedAt: now,
          nextCalibrationDue: now.add(interval),
          lastUpdatedAt: now,
        ));
    // Clear related calibration alerts and complete calibration to-dos.
    final db = ref.read(databaseProvider);
    for (final a in await db.alertDao.getAll()) {
      if (a.dedupKey == 'sensor_cal:${s.id}' && !a.isAcknowledged) {
        await db.alertDao.upsert(a.copyWith(isRead: true, isAcknowledged: true));
      }
    }
    final todos = await db.sensorTodoDao.watchFor(s.aquariumId).first;
    for (final t in todos) {
      final matches = t.linkedSensorId == s.id ||
          (t.category == TodoCategory.calibration && s.sensorType == SensorType.phProbe && t.titlePl.contains('pH'));
      if (matches && !t.isCompleted) await db.sensorTodoDao.upsert(t.copyWith(isCompleted: true));
    }
    await ref.read(analysisServiceProvider).evaluate(s.aquariumId, push: false);
  }

  Future<void> reconnect(SensorDevice s) async {
    await ref.read(databaseProvider).sensorDao.upsert(s.copyWith(
          status: SensorStatus.online,
          lastUpdatedAt: ref.read(clockProvider)(),
        ));
    final db = ref.read(databaseProvider);
    for (final a in await db.alertDao.getAll()) {
      if (a.dedupKey == 'sensor_offline:${s.id}' && !a.isAcknowledged) {
        await db.alertDao.upsert(a.copyWith(isRead: true, isAcknowledged: true));
      }
    }
    await ref.read(analysisServiceProvider).evaluate(s.aquariumId, push: false);
  }

  Future<void> saveSensor(SensorDevice s) => ref.read(databaseProvider).sensorDao.upsert(s);

  Future<void> addSensor(String aquariumId, SensorType type, String name, TankType tankType) =>
      ref.read(databaseProvider).sensorDao.upsert(SensorTemplates.newSensor(
            id: ref.read(idGeneratorProvider)(),
            aquariumId: aquariumId,
            type: type,
            now: ref.read(clockProvider)(),
            name: name.isEmpty ? null : name,
            value: SensorTemplates.defaultValue(type, tankType),
            battery: type == SensorType.leakDetector ? 100 : null,
          ));

  Future<void> deleteSensor(SensorDevice s) => ref.read(databaseProvider).sensorDao.deleteById(s.id);

  Future<void> saveTodo(SensorTodoItem t) => ref.read(databaseProvider).sensorTodoDao.upsert(t);
  Future<void> deleteTodo(SensorTodoItem t) => ref.read(databaseProvider).sensorTodoDao.deleteById(t.id);
}

final waterSensorActionsProvider = Provider<WaterSensorActions>(WaterSensorActions.new);

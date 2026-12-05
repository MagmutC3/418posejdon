import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../domain/models.dart';
import 'seed_data.dart';

part 'app_database.g.dart';

// ---------------------------------------------------------------------------
// Drift SQLite Tables
// ---------------------------------------------------------------------------

class AquariumsTable extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get tankType => text()();
  RealColumn get volumeLiters => real()();
  RealColumn get lengthCm => real()();
  RealColumn get widthCm => real()();
  RealColumn get heightCm => real()();
  DateTimeColumn get setupDate => dateTime()();
  TextColumn get cyclingStatus => text()();
  TextColumn get filterDescription => text()();
  IntColumn get heaterWattage => integer()();
  BoolColumn get co2Enabled => boolean()();
  RealColumn get lightingHoursPerDay => real()();
  TextColumn get substrateType => text()();
  TextColumn get plantDensity => text()();
  TextColumn get waterSource => text()();
  TextColumn get feedingSchedule => text()();
  TextColumn get cameraSourceMode => text()();
  TextColumn get rtspUrl => text().nullable()();
  BoolColumn get is24x7MonitoringEnabled => boolean()();
  BoolColumn get closerMonitoringEnabled =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class FishSpeciesTable extends Table {
  TextColumn get id => text()();
  TextColumn get polishName => text()();
  TextColumn get scientificName => text()();
  TextColumn get category => text()();
  TextColumn get waterType => text()();
  RealColumn get minTankLiters => real()();
  RealColumn get tempMinC => real()();
  RealColumn get tempMaxC => real()();
  RealColumn get phMin => real()();
  RealColumn get phMax => real()();
  RealColumn get ghMin => real()();
  RealColumn get ghMax => real()();
  TextColumn get temperament => text()();
  TextColumn get swimmingZone => text()();
  IntColumn get minSchoolSize => integer()();
  RealColumn get maxLengthCm => real()();
  RealColumn get bioloadScore => real()();
  TextColumn get careDifficulty => text()();
  TextColumn get diet => text()();
  BoolColumn get invertebrateSafe => boolean()();
  BoolColumn get plantSafe => boolean()();
  TextColumn get compatibilityNotesPl => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class TankInhabitantsTable extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text()();
  TextColumn get speciesId => text()();
  IntColumn get quantity => integer()();
  DateTimeColumn get addedAt => dateTime()();
  TextColumn get discoverySource => text()();
  RealColumn get detectionConfidence => real().nullable()();
  TextColumn get healthState => text()();
  TextColumn get notes => text().withDefault(const Constant(''))();

  /// JSON list of individual fish names (schema v3).
  TextColumn get fishNamesJson => text().withDefault(const Constant('[]'))();

  @override
  Set<Column> get primaryKey => {id};
}

class WaterReadingsTable extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text()();
  DateTimeColumn get recordedAt => dateTime()();
  TextColumn get source => text()();
  RealColumn get tempC => real()();
  RealColumn get ph => real()();
  RealColumn get nh3MgL => real()();
  RealColumn get no2MgL => real()();
  RealColumn get no3MgL => real()();
  RealColumn get ghDgh => real()();
  RealColumn get khDkh => real()();
  RealColumn get tdsPpm => real()();
  RealColumn get salinityPpt => real().withDefault(const Constant(0.0))();
  RealColumn get dissolvedO2MgL => real()();
  RealColumn get co2Ppm => real().withDefault(const Constant(0.0))();

  @override
  Set<Column> get primaryKey => {id};
}

class VideoEventLogsTable extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text()();
  DateTimeColumn get timestamp => dateTime()();
  TextColumn get eventType => text()();
  TextColumn get severity => text()();
  TextColumn get titlePl => text()();
  TextColumn get summaryPl => text()();
  RealColumn get confidence => real()();
  TextColumn get snapshotRef => text().withDefault(const Constant(''))();
  TextColumn get detectionsJson => text().withDefault(const Constant('[]'))();
  BoolColumn get isReviewed => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class BehaviorSnapshotsTable extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text()();
  DateTimeColumn get timestamp => dateTime()();
  RealColumn get activityIndex => real()();
  RealColumn get baselineActivityIndex => real()();
  RealColumn get surfaceTimePct => real()();
  RealColumn get hidingTimePct => real()();
  IntColumn get aggressionEventsCount => integer()();
  IntColumn get flashingEventsCount => integer()();
  RealColumn get schoolingCohesion => real()();
  RealColumn get anomalyScore => real()();

  @override
  Set<Column> get primaryKey => {id};
}

class AdvisorRecommendationsTable extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get titlePl => text()();
  TextColumn get severity => text()();
  TextColumn get correlatedTriggersJson => text()();
  TextColumn get rootCauseExplanationPl => text()();
  TextColumn get stepsJson => text()();
  TextColumn get safetyWarningsJson => text()();
  RealColumn get suggestedWaterChangePct => real().nullable()();
  RealColumn get suggestedWaterChangeLiters => real().nullable()();
  TextColumn get followUpQuestionsJson => text()();
  TextColumn get status => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class SensorDevicesTable extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text()();
  TextColumn get namePl => text()();
  TextColumn get sensorType => text()();
  TextColumn get connectionMode => text()();
  TextColumn get status => text()();
  RealColumn get currentValue => real().nullable()();
  TextColumn get unit => text()();
  IntColumn get batteryPct => integer().nullable()();
  DateTimeColumn get lastUpdatedAt => dateTime()();
  DateTimeColumn get lastCalibratedAt => dateTime().nullable()();
  DateTimeColumn get nextCalibrationDue => dateTime().nullable()();
  TextColumn get mqttTopicPlaceholder =>
      text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

class SensorTodoItemsTable extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text()();
  TextColumn get titlePl => text()();
  TextColumn get descriptionPl => text()();
  TextColumn get category => text()();
  TextColumn get priority => text()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get dueDate => dateTime().nullable()();
  TextColumn get linkedSensorId => text().nullable()();
  TextColumn get estimatedCostPln => text().nullable()();
  TextColumn get diyEsp32TipPl => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class UserContextLogsTable extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text()();
  DateTimeColumn get timestamp => dateTime()();
  TextColumn get category => text()();
  TextColumn get titlePl => text()();
  TextColumn get detailsPl => text()();
  TextColumn get metadataJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column> get primaryKey => {id};
}

class AlertNotificationsTable extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get tier => text()();
  TextColumn get sourceModule => text()();
  TextColumn get titlePl => text()();
  TextColumn get messagePl => text()();
  TextColumn get deepLinkRoute => text()();
  BoolColumn get isRead => boolean().withDefault(const Constant(false))();
  BoolColumn get isAcknowledged =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get snoozedUntil => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class CareRemindersTable extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text()();
  TextColumn get titlePl => text()();
  TextColumn get notesPl => text().withDefault(const Constant(''))();
  TextColumn get category => text()();
  IntColumn get intervalDays => integer()();
  DateTimeColumn get nextDueAt => dateTime()();
  DateTimeColumn get lastCompletedAt => dateTime().nullable()();
  DateTimeColumn get snoozedUntil => dateTime().nullable()();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
  TextColumn get contextCheckHintPl => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// Database Definition & Domain Mapping Operations
// ---------------------------------------------------------------------------

@DriftDatabase(
  tables: [
    AquariumsTable,
    FishSpeciesTable,
    TankInhabitantsTable,
    WaterReadingsTable,
    VideoEventLogsTable,
    BehaviorSnapshotsTable,
    AdvisorRecommendationsTable,
    SensorDevicesTable,
    SensorTodoItemsTable,
    UserContextLogsTable,
    AlertNotificationsTable,
    CareRemindersTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  factory AppDatabase.inMemory() => AppDatabase(NativeDatabase.memory());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(
              aquariumsTable,
              aquariumsTable.closerMonitoringEnabled,
            );
            await m.createTable(careRemindersTable);
          }
          if (from < 3) {
            await m.addColumn(
              tankInhabitantsTable,
              tankInhabitantsTable.fishNamesJson,
            );
          }
        },
      );

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      final file = File(p.join(dir.path, 'aquasense_ai.sqlite'));
      return NativeDatabase.createInBackground(file);
    });
  }

  /// Seeds species catalog and 3 starter Polish aquariums if the database is empty.
  Future<void> seedInitialDataIfEmpty() async {
    final existingSpecies = await select(fishSpeciesTable).get();
    if (existingSpecies.isEmpty) {
      await batch((b) {
        b.insertAll(
          fishSpeciesTable,
          SeedData.buildSpeciesCatalog().map(_speciesToCompanion).toList(),
          mode: InsertMode.insertOrReplace,
        );
      });
    }

    final existingTanks = await select(aquariumsTable).get();
    if (existingTanks.isEmpty) {
      await _insertStarterData();
    }
  }

  /// Resets all user/tank data cleanly back to the initial seeded demo state.
  Future<void> resetDemoData() async {
    await transaction(() async {
      await delete(careRemindersTable).go();
      await delete(alertNotificationsTable).go();
      await delete(userContextLogsTable).go();
      await delete(sensorTodoItemsTable).go();
      await delete(sensorDevicesTable).go();
      await delete(advisorRecommendationsTable).go();
      await delete(behaviorSnapshotsTable).go();
      await delete(videoEventLogsTable).go();
      await delete(waterReadingsTable).go();
      await delete(tankInhabitantsTable).go();
      await delete(aquariumsTable).go();
      await _insertStarterData();
    });
  }

  Future<void> _insertStarterData() async {
    final now = DateTime.now();
    await batch((b) {
      b.insertAll(
        aquariumsTable,
        SeedData.buildStarterAquariums(now).map(_aquariumToCompanion).toList(),
      );
      b.insertAll(
        tankInhabitantsTable,
        SeedData.buildStarterInhabitants(now)
            .map(_inhabitantToCompanion)
            .toList(),
      );
      b.insertAll(
        waterReadingsTable,
        SeedData.buildStarterWaterReadings(now)
            .map(_waterReadingToCompanion)
            .toList(),
      );
      b.insertAll(
        sensorDevicesTable,
        SeedData.buildStarterSensors(now).map(_sensorToCompanion).toList(),
      );
      b.insertAll(
        sensorTodoItemsTable,
        SeedData.buildStarterSensorTodos(now).map(_todoToCompanion).toList(),
      );
      b.insertAll(
        behaviorSnapshotsTable,
        SeedData.buildStarterBehaviors(now).map(_behaviorToCompanion).toList(),
      );
      b.insertAll(
        videoEventLogsTable,
        SeedData.buildStarterVideoEvents(now)
            .map(_videoEventToCompanion)
            .toList(),
      );
      b.insertAll(
        userContextLogsTable,
        SeedData.buildStarterContextLogs(now).map(_contextToCompanion).toList(),
      );
      b.insertAll(
        advisorRecommendationsTable,
        SeedData.buildStarterRecommendations(now)
            .map(_recommendationToCompanion)
            .toList(),
      );
      b.insertAll(
        alertNotificationsTable,
        SeedData.buildStarterNotifications(now)
            .map(_notificationToCompanion)
            .toList(),
      );
      b.insertAll(
        careRemindersTable,
        SeedData.buildStarterCareReminders(now)
            .map(_careReminderToCompanion)
            .toList(),
      );
    });
  }

  // ---------------- Aquariums ----------------

  Future<List<Aquarium>> getAllAquariums() async {
    final rows = await (select(aquariumsTable)
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
    return rows.map(_aquariumFromRow).toList();
  }

  Future<void> upsertAquarium(Aquarium tank) =>
      into(aquariumsTable).insertOnConflictUpdate(_aquariumToCompanion(tank));

  Future<void> deleteAquariumCascade(String aquariumId) async {
    await transaction(() async {
      await (delete(careRemindersTable)
            ..where((t) => t.aquariumId.equals(aquariumId)))
          .go();
      await (delete(tankInhabitantsTable)
            ..where((t) => t.aquariumId.equals(aquariumId)))
          .go();
      await (delete(waterReadingsTable)
            ..where((t) => t.aquariumId.equals(aquariumId)))
          .go();
      await (delete(videoEventLogsTable)
            ..where((t) => t.aquariumId.equals(aquariumId)))
          .go();
      await (delete(behaviorSnapshotsTable)
            ..where((t) => t.aquariumId.equals(aquariumId)))
          .go();
      await (delete(advisorRecommendationsTable)
            ..where((t) => t.aquariumId.equals(aquariumId)))
          .go();
      await (delete(sensorDevicesTable)
            ..where((t) => t.aquariumId.equals(aquariumId)))
          .go();
      await (delete(sensorTodoItemsTable)
            ..where((t) => t.aquariumId.equals(aquariumId)))
          .go();
      await (delete(userContextLogsTable)
            ..where((t) => t.aquariumId.equals(aquariumId)))
          .go();
      await (delete(alertNotificationsTable)
            ..where((t) => t.aquariumId.equals(aquariumId)))
          .go();
      await (delete(aquariumsTable)..where((t) => t.id.equals(aquariumId)))
          .go();
    });
  }

  // ---------------- Species Catalog ----------------

  Future<List<FishSpecies>> getAllSpecies() async {
    final rows = await (select(fishSpeciesTable)
          ..orderBy([(t) => OrderingTerm.asc(t.polishName)]))
        .get();
    return rows.map(_speciesFromRow).toList();
  }

  // ---------------- Inhabitants ----------------

  Future<List<TankInhabitant>> getInhabitants(String aquariumId) async {
    final rows = await (select(tankInhabitantsTable)
          ..where((t) => t.aquariumId.equals(aquariumId))
          ..orderBy([(t) => OrderingTerm.desc(t.addedAt)]))
        .get();
    return rows.map(_inhabitantFromRow).toList();
  }

  Future<void> upsertInhabitant(TankInhabitant item) =>
      into(tankInhabitantsTable)
          .insertOnConflictUpdate(_inhabitantToCompanion(item));

  Future<void> deleteInhabitant(String id) =>
      (delete(tankInhabitantsTable)..where((t) => t.id.equals(id))).go();

  // ---------------- Water Readings ----------------

  Future<List<WaterReading>> getWaterReadings(String aquariumId) async {
    final rows = await (select(waterReadingsTable)
          ..where((t) => t.aquariumId.equals(aquariumId))
          ..orderBy([(t) => OrderingTerm.asc(t.recordedAt)]))
        .get();
    return rows.map(_waterReadingFromRow).toList();
  }

  Future<void> insertWaterReading(WaterReading reading) =>
      into(waterReadingsTable)
          .insertOnConflictUpdate(_waterReadingToCompanion(reading));

  Future<void> deleteWaterReading(String id) =>
      (delete(waterReadingsTable)..where((t) => t.id.equals(id))).go();

  // ---------------- Care Reminders (Story 4) ----------------

  Future<List<CareReminder>> getCareReminders(String aquariumId) async {
    final rows = await (select(careRemindersTable)
          ..where((t) => t.aquariumId.equals(aquariumId))
          ..orderBy([(t) => OrderingTerm.asc(t.nextDueAt)]))
        .get();
    return rows.map(_careReminderFromRow).toList();
  }

  Future<void> upsertCareReminder(CareReminder reminder) =>
      into(careRemindersTable)
          .insertOnConflictUpdate(_careReminderToCompanion(reminder));

  Future<void> deleteCareReminder(String id) =>
      (delete(careRemindersTable)..where((t) => t.id.equals(id))).go();

  // ---------------- Video Events ----------------

  Future<List<VideoEventLog>> getVideoEvents(String aquariumId) async {
    final rows = await (select(videoEventLogsTable)
          ..where((t) => t.aquariumId.equals(aquariumId))
          ..orderBy([(t) => OrderingTerm.desc(t.timestamp)]))
        .get();
    return rows.map(_videoEventFromRow).toList();
  }

  Future<void> upsertVideoEvent(VideoEventLog event) =>
      into(videoEventLogsTable)
          .insertOnConflictUpdate(_videoEventToCompanion(event));

  // ---------------- Behavior Snapshots ----------------

  Future<List<BehaviorSnapshot>> getBehaviorSnapshots(String aquariumId) async {
    final rows = await (select(behaviorSnapshotsTable)
          ..where((t) => t.aquariumId.equals(aquariumId))
          ..orderBy([(t) => OrderingTerm.asc(t.timestamp)]))
        .get();
    return rows.map(_behaviorFromRow).toList();
  }

  Future<void> insertBehaviorSnapshot(BehaviorSnapshot snap) =>
      into(behaviorSnapshotsTable)
          .insertOnConflictUpdate(_behaviorToCompanion(snap));

  // ---------------- Advisor Recommendations ----------------

  Future<List<AdvisorRecommendation>> getRecommendations(
    String aquariumId,
  ) async {
    final rows = await (select(advisorRecommendationsTable)
          ..where((t) => t.aquariumId.equals(aquariumId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
    return rows.map(_recommendationFromRow).toList();
  }

  Future<void> upsertRecommendation(AdvisorRecommendation rec) =>
      into(advisorRecommendationsTable)
          .insertOnConflictUpdate(_recommendationToCompanion(rec));

  // ---------------- Sensors & Sensor To-Do ----------------

  Future<List<SensorDevice>> getSensors(String aquariumId) async {
    final rows = await (select(sensorDevicesTable)
          ..where((t) => t.aquariumId.equals(aquariumId)))
        .get();
    return rows.map(_sensorFromRow).toList();
  }

  Future<void> upsertSensor(SensorDevice sensor) => into(sensorDevicesTable)
      .insertOnConflictUpdate(_sensorToCompanion(sensor));

  Future<void> deleteSensor(String id) =>
      (delete(sensorDevicesTable)..where((t) => t.id.equals(id))).go();

  Future<List<SensorTodoItem>> getSensorTodos(String aquariumId) async {
    final rows = await (select(sensorTodoItemsTable)
          ..where((t) => t.aquariumId.equals(aquariumId)))
        .get();
    return rows.map(_todoFromRow).toList();
  }

  Future<void> upsertSensorTodo(SensorTodoItem todo) =>
      into(sensorTodoItemsTable)
          .insertOnConflictUpdate(_todoToCompanion(todo));

  Future<void> deleteSensorTodo(String id) =>
      (delete(sensorTodoItemsTable)..where((t) => t.id.equals(id))).go();

  // ---------------- Context Logs ----------------

  Future<List<UserContextLog>> getContextLogs(String aquariumId) async {
    final rows = await (select(userContextLogsTable)
          ..where((t) => t.aquariumId.equals(aquariumId))
          ..orderBy([(t) => OrderingTerm.desc(t.timestamp)]))
        .get();
    return rows.map(_contextFromRow).toList();
  }

  Future<void> insertContextLog(UserContextLog log) =>
      into(userContextLogsTable)
          .insertOnConflictUpdate(_contextToCompanion(log));

  // ---------------- Notifications ----------------

  Future<List<AlertNotification>> getAllNotifications() async {
    final rows = await (select(alertNotificationsTable)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
    return rows.map(_notificationFromRow).toList();
  }

  Future<void> upsertNotification(AlertNotification alert) =>
      into(alertNotificationsTable)
          .insertOnConflictUpdate(_notificationToCompanion(alert));

  Future<void> deleteNotification(String id) =>
      (delete(alertNotificationsTable)..where((t) => t.id.equals(id))).go();

  // ---------------------------------------------------------------------------
  // Row <-> Domain Mappers
  // ---------------------------------------------------------------------------

  AquariumsTableCompanion _aquariumToCompanion(Aquarium a) =>
      AquariumsTableCompanion(
        id: Value(a.id),
        name: Value(a.name),
        tankType: Value(a.tankType.name),
        volumeLiters: Value(a.volumeLiters),
        lengthCm: Value(a.lengthCm),
        widthCm: Value(a.widthCm),
        heightCm: Value(a.heightCm),
        setupDate: Value(a.setupDate),
        cyclingStatus: Value(a.cyclingStatus.name),
        filterDescription: Value(a.filterDescription),
        heaterWattage: Value(a.heaterWattage),
        co2Enabled: Value(a.co2Enabled),
        lightingHoursPerDay: Value(a.lightingHoursPerDay),
        substrateType: Value(a.substrateType),
        plantDensity: Value(a.plantDensity.name),
        waterSource: Value(a.waterSource.name),
        feedingSchedule: Value(a.feedingSchedule),
        cameraSourceMode: Value(a.cameraSourceMode.name),
        rtspUrl: Value(a.rtspUrl),
        is24x7MonitoringEnabled: Value(a.is24x7MonitoringEnabled),
        closerMonitoringEnabled: Value(a.closerMonitoringEnabled),
        createdAt: Value(a.createdAt),
      );

  Aquarium _aquariumFromRow(AquariumsTableData r) => Aquarium(
        id: r.id,
        name: r.name,
        tankType: TankType.values.byName(r.tankType),
        volumeLiters: r.volumeLiters,
        lengthCm: r.lengthCm,
        widthCm: r.widthCm,
        heightCm: r.heightCm,
        setupDate: r.setupDate,
        cyclingStatus: CyclingStatus.values.byName(r.cyclingStatus),
        filterDescription: r.filterDescription,
        heaterWattage: r.heaterWattage,
        co2Enabled: r.co2Enabled,
        lightingHoursPerDay: r.lightingHoursPerDay,
        substrateType: r.substrateType,
        plantDensity: PlantDensity.values.byName(r.plantDensity),
        waterSource: WaterSource.values.byName(r.waterSource),
        feedingSchedule: r.feedingSchedule,
        cameraSourceMode: CameraSourceMode.values.byName(r.cameraSourceMode),
        rtspUrl: r.rtspUrl,
        is24x7MonitoringEnabled: r.is24x7MonitoringEnabled,
        closerMonitoringEnabled: r.closerMonitoringEnabled,
        createdAt: r.createdAt,
      );

  CareRemindersTableCompanion _careReminderToCompanion(CareReminder c) =>
      CareRemindersTableCompanion(
        id: Value(c.id),
        aquariumId: Value(c.aquariumId),
        titlePl: Value(c.titlePl),
        notesPl: Value(c.notesPl),
        category: Value(c.category.name),
        intervalDays: Value(c.intervalDays),
        nextDueAt: Value(c.nextDueAt),
        lastCompletedAt: Value(c.lastCompletedAt),
        snoozedUntil: Value(c.snoozedUntil),
        isEnabled: Value(c.isEnabled),
        contextCheckHintPl: Value(c.contextCheckHintPl),
      );

  CareReminder _careReminderFromRow(CareRemindersTableData r) => CareReminder(
        id: r.id,
        aquariumId: r.aquariumId,
        titlePl: r.titlePl,
        notesPl: r.notesPl,
        category: CareReminderCategory.values.byName(r.category),
        intervalDays: r.intervalDays,
        nextDueAt: r.nextDueAt,
        lastCompletedAt: r.lastCompletedAt,
        snoozedUntil: r.snoozedUntil,
        isEnabled: r.isEnabled,
        contextCheckHintPl: r.contextCheckHintPl,
      );

  FishSpeciesTableCompanion _speciesToCompanion(FishSpecies s) =>
      FishSpeciesTableCompanion(
        id: Value(s.id),
        polishName: Value(s.polishName),
        scientificName: Value(s.scientificName),
        category: Value(s.category.name),
        waterType: Value(s.waterType.name),
        minTankLiters: Value(s.minTankLiters),
        tempMinC: Value(s.tempMinC),
        tempMaxC: Value(s.tempMaxC),
        phMin: Value(s.phMin),
        phMax: Value(s.phMax),
        ghMin: Value(s.ghMin),
        ghMax: Value(s.ghMax),
        temperament: Value(s.temperament.name),
        swimmingZone: Value(s.swimmingZone.name),
        minSchoolSize: Value(s.minSchoolSize),
        maxLengthCm: Value(s.maxLengthCm),
        bioloadScore: Value(s.bioloadScore),
        careDifficulty: Value(s.careDifficulty.name),
        diet: Value(s.diet),
        invertebrateSafe: Value(s.invertebrateSafe),
        plantSafe: Value(s.plantSafe),
        compatibilityNotesPl: Value(s.compatibilityNotesPl),
      );

  FishSpecies _speciesFromRow(FishSpeciesTableData r) => FishSpecies(
        id: r.id,
        polishName: r.polishName,
        scientificName: r.scientificName,
        category: SpeciesCategory.values.byName(r.category),
        waterType: WaterType.values.byName(r.waterType),
        minTankLiters: r.minTankLiters,
        tempMinC: r.tempMinC,
        tempMaxC: r.tempMaxC,
        phMin: r.phMin,
        phMax: r.phMax,
        ghMin: r.ghMin,
        ghMax: r.ghMax,
        temperament: Temperament.values.byName(r.temperament),
        swimmingZone: SwimmingZone.values.byName(r.swimmingZone),
        minSchoolSize: r.minSchoolSize,
        maxLengthCm: r.maxLengthCm,
        bioloadScore: r.bioloadScore,
        careDifficulty: CareDifficulty.values.byName(r.careDifficulty),
        diet: r.diet,
        invertebrateSafe: r.invertebrateSafe,
        plantSafe: r.plantSafe,
        compatibilityNotesPl: r.compatibilityNotesPl,
      );

  TankInhabitantsTableCompanion _inhabitantToCompanion(TankInhabitant i) =>
      TankInhabitantsTableCompanion(
        id: Value(i.id),
        aquariumId: Value(i.aquariumId),
        speciesId: Value(i.speciesId),
        quantity: Value(i.quantity),
        addedAt: Value(i.addedAt),
        discoverySource: Value(i.discoverySource.name),
        detectionConfidence: Value(i.detectionConfidence),
        healthState: Value(i.healthState.name),
        notes: Value(i.notes),
        fishNamesJson: Value(jsonEncode(i.fishNames)),
      );

  TankInhabitant _inhabitantFromRow(TankInhabitantsTableData r) =>
      TankInhabitant(
        id: r.id,
        aquariumId: r.aquariumId,
        speciesId: r.speciesId,
        quantity: r.quantity,
        addedAt: r.addedAt,
        discoverySource: DiscoverySource.values.byName(r.discoverySource),
        detectionConfidence: r.detectionConfidence,
        healthState: InhabitantHealthState.values.byName(r.healthState),
        notes: r.notes,
        fishNames: _decodeNames(r.fishNamesJson),
      );

  static List<String> _decodeNames(String raw) {
    try {
      return (jsonDecode(raw) as List).map((e) => '$e').toList();
    } catch (_) {
      return const [];
    }
  }

  WaterReadingsTableCompanion _waterReadingToCompanion(WaterReading w) =>
      WaterReadingsTableCompanion(
        id: Value(w.id),
        aquariumId: Value(w.aquariumId),
        recordedAt: Value(w.recordedAt),
        source: Value(w.source.name),
        tempC: Value(w.tempC),
        ph: Value(w.ph),
        nh3MgL: Value(w.nh3MgL),
        no2MgL: Value(w.no2MgL),
        no3MgL: Value(w.no3MgL),
        ghDgh: Value(w.ghDgh),
        khDkh: Value(w.khDkh),
        tdsPpm: Value(w.tdsPpm),
        salinityPpt: Value(w.salinityPpt),
        dissolvedO2MgL: Value(w.dissolvedO2MgL),
        co2Ppm: Value(w.co2Ppm),
      );

  WaterReading _waterReadingFromRow(WaterReadingsTableData r) => WaterReading(
        id: r.id,
        aquariumId: r.aquariumId,
        recordedAt: r.recordedAt,
        source: ReadingSource.values.byName(r.source),
        tempC: r.tempC,
        ph: r.ph,
        nh3MgL: r.nh3MgL,
        no2MgL: r.no2MgL,
        no3MgL: r.no3MgL,
        ghDgh: r.ghDgh,
        khDkh: r.khDkh,
        tdsPpm: r.tdsPpm,
        salinityPpt: r.salinityPpt,
        dissolvedO2MgL: r.dissolvedO2MgL,
        co2Ppm: r.co2Ppm,
      );

  VideoEventLogsTableCompanion _videoEventToCompanion(VideoEventLog v) =>
      VideoEventLogsTableCompanion(
        id: Value(v.id),
        aquariumId: Value(v.aquariumId),
        timestamp: Value(v.timestamp),
        eventType: Value(v.eventType.name),
        severity: Value(v.severity.name),
        titlePl: Value(v.titlePl),
        summaryPl: Value(v.summaryPl),
        confidence: Value(v.confidence),
        snapshotRef: Value(v.snapshotRef),
        detectionsJson: Value(v.detectionsJson),
        isReviewed: Value(v.isReviewed),
      );

  VideoEventLog _videoEventFromRow(VideoEventLogsTableData r) => VideoEventLog(
        id: r.id,
        aquariumId: r.aquariumId,
        timestamp: r.timestamp,
        eventType: VideoEventType.values.byName(r.eventType),
        severity: AlertSeverity.values.byName(r.severity),
        titlePl: r.titlePl,
        summaryPl: r.summaryPl,
        confidence: r.confidence,
        snapshotRef: r.snapshotRef,
        detections: VideoEventLog.parseDetections(r.detectionsJson),
        isReviewed: r.isReviewed,
      );

  BehaviorSnapshotsTableCompanion _behaviorToCompanion(BehaviorSnapshot b) =>
      BehaviorSnapshotsTableCompanion(
        id: Value(b.id),
        aquariumId: Value(b.aquariumId),
        timestamp: Value(b.timestamp),
        activityIndex: Value(b.activityIndex),
        baselineActivityIndex: Value(b.baselineActivityIndex),
        surfaceTimePct: Value(b.surfaceTimePct),
        hidingTimePct: Value(b.hidingTimePct),
        aggressionEventsCount: Value(b.aggressionEventsCount),
        flashingEventsCount: Value(b.flashingEventsCount),
        schoolingCohesion: Value(b.schoolingCohesion),
        anomalyScore: Value(b.anomalyScore),
      );

  BehaviorSnapshot _behaviorFromRow(BehaviorSnapshotsTableData r) =>
      BehaviorSnapshot(
        id: r.id,
        aquariumId: r.aquariumId,
        timestamp: r.timestamp,
        activityIndex: r.activityIndex,
        baselineActivityIndex: r.baselineActivityIndex,
        surfaceTimePct: r.surfaceTimePct,
        hidingTimePct: r.hidingTimePct,
        aggressionEventsCount: r.aggressionEventsCount,
        flashingEventsCount: r.flashingEventsCount,
        schoolingCohesion: r.schoolingCohesion,
        anomalyScore: r.anomalyScore,
      );

  AdvisorRecommendationsTableCompanion _recommendationToCompanion(
    AdvisorRecommendation r,
  ) =>
      AdvisorRecommendationsTableCompanion(
        id: Value(r.id),
        aquariumId: Value(r.aquariumId),
        createdAt: Value(r.createdAt),
        titlePl: Value(r.titlePl),
        severity: Value(r.severity.name),
        correlatedTriggersJson: Value(jsonEncode(r.correlatedTriggers)),
        rootCauseExplanationPl: Value(r.rootCauseExplanationPl),
        stepsJson: Value(jsonEncode(r.steps.map((s) => s.toJson()).toList())),
        safetyWarningsJson: Value(jsonEncode(r.safetyWarningsPl)),
        suggestedWaterChangePct: Value(r.suggestedWaterChangePct),
        suggestedWaterChangeLiters: Value(r.suggestedWaterChangeLiters),
        followUpQuestionsJson: Value(
          jsonEncode(r.followUpQuestions.map((q) => q.toJson()).toList()),
        ),
        status: Value(r.status.name),
      );

  AdvisorRecommendation _recommendationFromRow(
    AdvisorRecommendationsTableData r,
  ) =>
      AdvisorRecommendation(
        id: r.id,
        aquariumId: r.aquariumId,
        createdAt: r.createdAt,
        titlePl: r.titlePl,
        severity: AlertSeverity.values.byName(r.severity),
        correlatedTriggers:
            (jsonDecode(r.correlatedTriggersJson) as List<dynamic>)
                .cast<String>(),
        rootCauseExplanationPl: r.rootCauseExplanationPl,
        steps: (jsonDecode(r.stepsJson) as List<dynamic>)
            .map((e) => ActionStep.fromJson(e as Map<String, dynamic>))
            .toList(),
        safetyWarningsPl:
            (jsonDecode(r.safetyWarningsJson) as List<dynamic>).cast<String>(),
        suggestedWaterChangePct: r.suggestedWaterChangePct,
        suggestedWaterChangeLiters: r.suggestedWaterChangeLiters,
        followUpQuestions: (jsonDecode(r.followUpQuestionsJson) as List<dynamic>)
            .map((e) => ContextQuestion.fromJson(e as Map<String, dynamic>))
            .toList(),
        status: RecommendationStatus.values.byName(r.status),
      );

  SensorDevicesTableCompanion _sensorToCompanion(SensorDevice s) =>
      SensorDevicesTableCompanion(
        id: Value(s.id),
        aquariumId: Value(s.aquariumId),
        namePl: Value(s.namePl),
        sensorType: Value(s.sensorType.name),
        connectionMode: Value(s.connectionMode.name),
        status: Value(s.status.name),
        currentValue: Value(s.currentValue),
        unit: Value(s.unit),
        batteryPct: Value(s.batteryPct),
        lastUpdatedAt: Value(s.lastUpdatedAt),
        lastCalibratedAt: Value(s.lastCalibratedAt),
        nextCalibrationDue: Value(s.nextCalibrationDue),
        mqttTopicPlaceholder: Value(s.mqttTopicPlaceholder),
      );

  SensorDevice _sensorFromRow(SensorDevicesTableData r) => SensorDevice(
        id: r.id,
        aquariumId: r.aquariumId,
        namePl: r.namePl,
        sensorType: SensorType.values.byName(r.sensorType),
        connectionMode: SensorConnectionMode.values.byName(r.connectionMode),
        status: SensorStatus.values.byName(r.status),
        currentValue: r.currentValue,
        unit: r.unit,
        batteryPct: r.batteryPct,
        lastUpdatedAt: r.lastUpdatedAt,
        lastCalibratedAt: r.lastCalibratedAt,
        nextCalibrationDue: r.nextCalibrationDue,
        mqttTopicPlaceholder: r.mqttTopicPlaceholder,
      );

  SensorTodoItemsTableCompanion _todoToCompanion(SensorTodoItem t) =>
      SensorTodoItemsTableCompanion(
        id: Value(t.id),
        aquariumId: Value(t.aquariumId),
        titlePl: Value(t.titlePl),
        descriptionPl: Value(t.descriptionPl),
        category: Value(t.category.name),
        priority: Value(t.priority.name),
        isCompleted: Value(t.isCompleted),
        dueDate: Value(t.dueDate),
        linkedSensorId: Value(t.linkedSensorId),
        estimatedCostPln: Value(t.estimatedCostPln),
        diyEsp32TipPl: Value(t.diyEsp32TipPl),
      );

  SensorTodoItem _todoFromRow(SensorTodoItemsTableData r) => SensorTodoItem(
        id: r.id,
        aquariumId: r.aquariumId,
        titlePl: r.titlePl,
        descriptionPl: r.descriptionPl,
        category: SensorTodoCategory.values.byName(r.category),
        priority: TodoPriority.values.byName(r.priority),
        isCompleted: r.isCompleted,
        dueDate: r.dueDate,
        linkedSensorId: r.linkedSensorId,
        estimatedCostPln: r.estimatedCostPln,
        diyEsp32TipPl: r.diyEsp32TipPl,
      );

  UserContextLogsTableCompanion _contextToCompanion(UserContextLog c) =>
      UserContextLogsTableCompanion(
        id: Value(c.id),
        aquariumId: Value(c.aquariumId),
        timestamp: Value(c.timestamp),
        category: Value(c.category.name),
        titlePl: Value(c.titlePl),
        detailsPl: Value(c.detailsPl),
        metadataJson: Value(c.metadataJson),
      );

  UserContextLog _contextFromRow(UserContextLogsTableData r) => UserContextLog(
        id: r.id,
        aquariumId: r.aquariumId,
        timestamp: r.timestamp,
        category: ContextCategory.values.byName(r.category),
        titlePl: r.titlePl,
        detailsPl: r.detailsPl,
        metadataJson: r.metadataJson,
      );

  AlertNotificationsTableCompanion _notificationToCompanion(
    AlertNotification n,
  ) =>
      AlertNotificationsTableCompanion(
        id: Value(n.id),
        aquariumId: Value(n.aquariumId),
        createdAt: Value(n.createdAt),
        tier: Value(n.tier.name),
        sourceModule: Value(n.sourceModule.name),
        titlePl: Value(n.titlePl),
        messagePl: Value(n.messagePl),
        deepLinkRoute: Value(n.deepLinkRoute),
        isRead: Value(n.isRead),
        isAcknowledged: Value(n.isAcknowledged),
        snoozedUntil: Value(n.snoozedUntil),
      );

  AlertNotification _notificationFromRow(AlertNotificationsTableData r) =>
      AlertNotification(
        id: r.id,
        aquariumId: r.aquariumId,
        createdAt: r.createdAt,
        tier: AlertTier.values.byName(r.tier),
        sourceModule: AlertSourceModule.values.byName(r.sourceModule),
        titlePl: r.titlePl,
        messagePl: r.messagePl,
        deepLinkRoute: r.deepLinkRoute,
        isRead: r.isRead,
        isAcknowledged: r.isAcknowledged,
        snoozedUntil: r.snoozedUntil,
      );
}

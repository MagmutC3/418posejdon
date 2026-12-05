import 'dart:convert';

import 'package:drift/drift.dart';

import '../domain/entities.dart';
import '../domain/enums.dart';

part 'app_database.g.dart';

// ---------------------------------------------------------------------------
// Type converters for JSON list columns
// ---------------------------------------------------------------------------

class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();
  @override
  List<String> fromSql(String fromDb) => fromDb.isEmpty ? const [] : (jsonDecode(fromDb) as List).cast<String>();
  @override
  String toSql(List<String> value) => jsonEncode(value);
}

class ActionStepListConverter extends TypeConverter<List<ActionStep>, String> {
  const ActionStepListConverter();
  @override
  List<ActionStep> fromSql(String fromDb) => fromDb.isEmpty
      ? const []
      : (jsonDecode(fromDb) as List).map((e) => ActionStep.fromJson(Map<String, dynamic>.from(e as Map))).toList();
  @override
  String toSql(List<ActionStep> value) => jsonEncode(value.map((e) => e.toJson()).toList());
}

class ContextQuestionListConverter extends TypeConverter<List<ContextQuestion>, String> {
  const ContextQuestionListConverter();
  @override
  List<ContextQuestion> fromSql(String fromDb) => fromDb.isEmpty
      ? const []
      : (jsonDecode(fromDb) as List).map((e) => ContextQuestion.fromJson(Map<String, dynamic>.from(e as Map))).toList();
  @override
  String toSql(List<ContextQuestion> value) => jsonEncode(value.map((e) => e.toJson()).toList());
}

// ---------------------------------------------------------------------------
// Tables
// ---------------------------------------------------------------------------

@UseRowClass(Aquarium, generateInsertable: true)
class Aquariums extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get tankType => textEnum<TankType>()();
  RealColumn get volumeLiters => real()();
  RealColumn get lengthCm => real()();
  RealColumn get widthCm => real()();
  RealColumn get heightCm => real()();
  DateTimeColumn get setupDate => dateTime()();
  TextColumn get cyclingStatus => textEnum<CyclingStatus>()();
  TextColumn get filterDescription => text()();
  IntColumn get heaterWattage => integer()();
  BoolColumn get co2Enabled => boolean()();
  RealColumn get lightingHoursPerDay => real()();
  TextColumn get substrateType => text()();
  TextColumn get plantDensity => textEnum<PlantDensity>()();
  TextColumn get waterSource => textEnum<WaterSource>()();
  TextColumn get feedingSchedule => text()();
  TextColumn get cameraSourceMode => textEnum<CameraSourceMode>()();
  TextColumn get rtspUrl => text().nullable()();
  BoolColumn get is24x7MonitoringEnabled => boolean()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@UseRowClass(FishSpecies, generateInsertable: true)
class FishSpeciesTable extends Table {
  @override
  String get tableName => 'fish_species';
  TextColumn get id => text()();
  TextColumn get polishName => text()();
  TextColumn get scientificName => text()();
  TextColumn get category => textEnum<SpeciesCategory>()();
  TextColumn get waterType => textEnum<WaterType>()();
  IntColumn get minTankLiters => integer()();
  RealColumn get tempMinC => real()();
  RealColumn get tempMaxC => real()();
  RealColumn get phMin => real()();
  RealColumn get phMax => real()();
  RealColumn get ghMin => real()();
  RealColumn get ghMax => real()();
  TextColumn get temperament => textEnum<Temperament>()();
  TextColumn get swimmingZone => textEnum<SwimmingZone>()();
  IntColumn get minSchoolSize => integer()();
  RealColumn get maxLengthCm => real()();
  RealColumn get bioloadScore => real()();
  TextColumn get careDifficulty => textEnum<CareDifficulty>()();
  TextColumn get diet => text()();
  BoolColumn get invertebrateSafe => boolean()();
  BoolColumn get plantSafe => boolean()();
  TextColumn get compatibilityNotesPl => text()();
  BoolColumn get finNipper => boolean().withDefault(const Constant(false))();
  BoolColumn get longFinned => boolean().withDefault(const Constant(false))();
  BoolColumn get medicationSensitive => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@UseRowClass(TankInhabitant, generateInsertable: true)
class TankInhabitants extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text().references(Aquariums, #id, onDelete: KeyAction.cascade)();
  TextColumn get speciesId => text()();
  IntColumn get quantity => integer()();
  DateTimeColumn get addedAt => dateTime()();
  TextColumn get discoverySource => textEnum<DiscoverySource>()();
  RealColumn get detectionConfidence => real().nullable()();
  TextColumn get healthState => textEnum<HealthState>()();
  TextColumn get notes => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

@UseRowClass(WaterReading, generateInsertable: true)
class WaterReadings extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text().references(Aquariums, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get recordedAt => dateTime()();
  TextColumn get source => textEnum<ReadingSource>()();
  RealColumn get tempC => real().nullable()();
  RealColumn get ph => real().nullable()();
  RealColumn get nh3MgL => real().nullable()();
  RealColumn get no2MgL => real().nullable()();
  RealColumn get no3MgL => real().nullable()();
  RealColumn get ghDgh => real().nullable()();
  RealColumn get khDkh => real().nullable()();
  RealColumn get tdsPpm => real().nullable()();
  RealColumn get salinityPpt => real().nullable()();
  RealColumn get dissolvedO2MgL => real().nullable()();
  RealColumn get co2Ppm => real().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@UseRowClass(VideoEventLog, generateInsertable: true)
class VideoEventLogs extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text().references(Aquariums, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get timestamp => dateTime()();
  TextColumn get eventType => textEnum<VideoEventType>()();
  TextColumn get severity => textEnum<Severity>()();
  TextColumn get titlePl => text()();
  TextColumn get summaryPl => text()();
  RealColumn get confidence => real()();
  TextColumn get snapshotRef => text().nullable()();
  TextColumn get detectionsJson => text().nullable()();
  BoolColumn get isReviewed => boolean()();
  TextColumn get diseaseFlag => textEnum<DiseaseFlag>().nullable()();
  TextColumn get diseaseStatus => textEnum<DiseaseStatus>().nullable()();
  TextColumn get speciesId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@UseRowClass(BehaviorSnapshot, generateInsertable: true)
class BehaviorSnapshots extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text().references(Aquariums, #id, onDelete: KeyAction.cascade)();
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

@UseRowClass(AdvisorRecommendation, generateInsertable: true)
class AdvisorRecommendations extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text().references(Aquariums, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get ruleKey => text()();
  TextColumn get titlePl => text()();
  TextColumn get severity => textEnum<Severity>()();
  TextColumn get correlatedTriggers => text().map(const StringListConverter())();
  TextColumn get rootCauseExplanationPl => text()();
  TextColumn get steps => text().map(const ActionStepListConverter())();
  TextColumn get safetyWarningsPl => text().map(const StringListConverter())();
  RealColumn get suggestedWaterChangePct => real().nullable()();
  RealColumn get suggestedWaterChangeLiters => real().nullable()();
  TextColumn get followUpQuestions => text().map(const ContextQuestionListConverter())();
  TextColumn get status => textEnum<RecommendationStatus>()();

  @override
  Set<Column> get primaryKey => {id};
}

@UseRowClass(SensorDevice, generateInsertable: true)
class SensorDevices extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text().references(Aquariums, #id, onDelete: KeyAction.cascade)();
  TextColumn get namePl => text()();
  TextColumn get sensorType => textEnum<SensorType>()();
  TextColumn get connectionMode => textEnum<ConnectionMode>()();
  TextColumn get status => textEnum<SensorStatus>()();
  RealColumn get currentValue => real().nullable()();
  TextColumn get unit => text()();
  IntColumn get batteryPct => integer().nullable()();
  DateTimeColumn get lastUpdatedAt => dateTime()();
  DateTimeColumn get lastCalibratedAt => dateTime().nullable()();
  DateTimeColumn get nextCalibrationDue => dateTime().nullable()();
  TextColumn get mqttTopicPlaceholder => text().nullable()();
  TextColumn get endpointUrl => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@UseRowClass(SensorTodoItem, generateInsertable: true)
class SensorTodoItems extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text().references(Aquariums, #id, onDelete: KeyAction.cascade)();
  TextColumn get titlePl => text()();
  TextColumn get descriptionPl => text()();
  TextColumn get category => textEnum<TodoCategory>()();
  TextColumn get priority => textEnum<TodoPriority>()();
  BoolColumn get isCompleted => boolean()();
  DateTimeColumn get dueDate => dateTime().nullable()();
  TextColumn get linkedSensorId => text().nullable()();
  TextColumn get estimatedCostPln => text().nullable()();
  TextColumn get diyEsp32TipPl => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@UseRowClass(UserContextLog, generateInsertable: true)
class UserContextLogs extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text().references(Aquariums, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get timestamp => dateTime()();
  TextColumn get category => textEnum<ContextCategory>()();
  TextColumn get titlePl => text()();
  TextColumn get detailsPl => text()();
  TextColumn get metadataJson => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@UseRowClass(AlertNotification, generateInsertable: true)
class AlertNotifications extends Table {
  TextColumn get id => text()();
  TextColumn get aquariumId => text().references(Aquariums, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get tier => textEnum<Severity>()();
  TextColumn get sourceModule => textEnum<AlertSource>()();
  TextColumn get titlePl => text()();
  TextColumn get messagePl => text()();
  TextColumn get deepLinkRoute => text().nullable()();
  BoolColumn get isRead => boolean()();
  BoolColumn get isAcknowledged => boolean()();
  DateTimeColumn get snoozedUntil => dateTime().nullable()();
  TextColumn get dedupKey => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// DAOs
// ---------------------------------------------------------------------------

@DriftAccessor(tables: [Aquariums])
class AquariumDao extends DatabaseAccessor<AppDatabase> with _$AquariumDaoMixin {
  AquariumDao(super.db);

  Stream<List<Aquarium>> watchAll() => (select(aquariums)..orderBy([(t) => OrderingTerm.asc(t.createdAt)])).watch();
  Future<List<Aquarium>> getAll() => (select(aquariums)..orderBy([(t) => OrderingTerm.asc(t.createdAt)])).get();
  Future<Aquarium?> getById(String id) => (select(aquariums)..where((t) => t.id.equals(id))).getSingleOrNull();
  Future<void> upsert(Aquarium a) => into(aquariums).insertOnConflictUpdate(a.toInsertable());
  Future<void> deleteById(String id) => (delete(aquariums)..where((t) => t.id.equals(id))).go();
}

@DriftAccessor(tables: [FishSpeciesTable])
class SpeciesDao extends DatabaseAccessor<AppDatabase> with _$SpeciesDaoMixin {
  SpeciesDao(super.db);

  Stream<List<FishSpecies>> watchAll() => (select(fishSpeciesTable)..orderBy([(t) => OrderingTerm.asc(t.polishName)])).watch();
  Future<List<FishSpecies>> getAll() => select(fishSpeciesTable).get();
  Future<void> upsertAll(List<FishSpecies> list) => batch((b) {
        b.insertAllOnConflictUpdate(fishSpeciesTable, list.map((e) => e.toInsertable()).toList());
      });
}

@DriftAccessor(tables: [TankInhabitants])
class InhabitantDao extends DatabaseAccessor<AppDatabase> with _$InhabitantDaoMixin {
  InhabitantDao(super.db);

  Stream<List<TankInhabitant>> watchFor(String aquariumId) =>
      (select(tankInhabitants)..where((t) => t.aquariumId.equals(aquariumId))..orderBy([(t) => OrderingTerm.asc(t.addedAt)]))
          .watch();
  Future<List<TankInhabitant>> getFor(String aquariumId) =>
      (select(tankInhabitants)..where((t) => t.aquariumId.equals(aquariumId))).get();
  Future<void> upsert(TankInhabitant i) => into(tankInhabitants).insertOnConflictUpdate(i.toInsertable());
  Future<void> deleteById(String id) => (delete(tankInhabitants)..where((t) => t.id.equals(id))).go();
}

@DriftAccessor(tables: [WaterReadings])
class WaterDao extends DatabaseAccessor<AppDatabase> with _$WaterDaoMixin {
  WaterDao(super.db);

  Stream<List<WaterReading>> watchSince(String aquariumId, DateTime since) => (select(waterReadings)
        ..where((t) => t.aquariumId.equals(aquariumId) & t.recordedAt.isBiggerOrEqualValue(since))
        ..orderBy([(t) => OrderingTerm.asc(t.recordedAt)]))
      .watch();

  Future<List<WaterReading>> getSince(String aquariumId, DateTime since) => (select(waterReadings)
        ..where((t) => t.aquariumId.equals(aquariumId) & t.recordedAt.isBiggerOrEqualValue(since))
        ..orderBy([(t) => OrderingTerm.asc(t.recordedAt)]))
      .get();

  Stream<WaterReading?> watchLatest(String aquariumId) => (select(waterReadings)
        ..where((t) => t.aquariumId.equals(aquariumId))
        ..orderBy([(t) => OrderingTerm.desc(t.recordedAt)])
        ..limit(1))
      .watchSingleOrNull();

  Future<WaterReading?> getLatest(String aquariumId) => (select(waterReadings)
        ..where((t) => t.aquariumId.equals(aquariumId))
        ..orderBy([(t) => OrderingTerm.desc(t.recordedAt)])
        ..limit(1))
      .getSingleOrNull();

  Future<void> insert(WaterReading r) => into(waterReadings).insertOnConflictUpdate(r.toInsertable());
  Future<void> insertAll(List<WaterReading> list) =>
      batch((b) => b.insertAllOnConflictUpdate(waterReadings, list.map((e) => e.toInsertable()).toList()));
}

@DriftAccessor(tables: [VideoEventLogs])
class VideoEventDao extends DatabaseAccessor<AppDatabase> with _$VideoEventDaoMixin {
  VideoEventDao(super.db);

  Stream<List<VideoEventLog>> watchFor(String aquariumId) => (select(videoEventLogs)
        ..where((t) => t.aquariumId.equals(aquariumId))
        ..orderBy([(t) => OrderingTerm.desc(t.timestamp)]))
      .watch();
  Future<List<VideoEventLog>> getSince(String aquariumId, DateTime since) => (select(videoEventLogs)
        ..where((t) => t.aquariumId.equals(aquariumId) & t.timestamp.isBiggerOrEqualValue(since))
        ..orderBy([(t) => OrderingTerm.desc(t.timestamp)]))
      .get();
  Stream<VideoEventLog?> watchById(String id) => (select(videoEventLogs)..where((t) => t.id.equals(id))).watchSingleOrNull();
  Future<VideoEventLog?> getById(String id) => (select(videoEventLogs)..where((t) => t.id.equals(id))).getSingleOrNull();
  Future<void> upsert(VideoEventLog e) => into(videoEventLogs).insertOnConflictUpdate(e.toInsertable());
  Future<void> insertAll(List<VideoEventLog> list) =>
      batch((b) => b.insertAllOnConflictUpdate(videoEventLogs, list.map((e) => e.toInsertable()).toList()));
}

@DriftAccessor(tables: [BehaviorSnapshots])
class BehaviorDao extends DatabaseAccessor<AppDatabase> with _$BehaviorDaoMixin {
  BehaviorDao(super.db);

  Stream<List<BehaviorSnapshot>> watchSince(String aquariumId, DateTime since) => (select(behaviorSnapshots)
        ..where((t) => t.aquariumId.equals(aquariumId) & t.timestamp.isBiggerOrEqualValue(since))
        ..orderBy([(t) => OrderingTerm.asc(t.timestamp)]))
      .watch();
  Future<BehaviorSnapshot?> getLatest(String aquariumId) => (select(behaviorSnapshots)
        ..where((t) => t.aquariumId.equals(aquariumId))
        ..orderBy([(t) => OrderingTerm.desc(t.timestamp)])
        ..limit(1))
      .getSingleOrNull();
  Future<void> insert(BehaviorSnapshot s) => into(behaviorSnapshots).insertOnConflictUpdate(s.toInsertable());
  Future<void> insertAll(List<BehaviorSnapshot> list) =>
      batch((b) => b.insertAllOnConflictUpdate(behaviorSnapshots, list.map((e) => e.toInsertable()).toList()));
}

@DriftAccessor(tables: [AdvisorRecommendations])
class AdvisorDao extends DatabaseAccessor<AppDatabase> with _$AdvisorDaoMixin {
  AdvisorDao(super.db);

  Stream<List<AdvisorRecommendation>> watchFor(String aquariumId) => (select(advisorRecommendations)
        ..where((t) => t.aquariumId.equals(aquariumId))
        ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
      .watch();
  Future<List<AdvisorRecommendation>> getFor(String aquariumId) =>
      (select(advisorRecommendations)..where((t) => t.aquariumId.equals(aquariumId))).get();
  Stream<AdvisorRecommendation?> watchById(String id) =>
      (select(advisorRecommendations)..where((t) => t.id.equals(id))).watchSingleOrNull();
  Future<void> upsert(AdvisorRecommendation r) => into(advisorRecommendations).insertOnConflictUpdate(r.toInsertable());
}

@DriftAccessor(tables: [SensorDevices])
class SensorDao extends DatabaseAccessor<AppDatabase> with _$SensorDaoMixin {
  SensorDao(super.db);

  Stream<List<SensorDevice>> watchFor(String aquariumId) =>
      (select(sensorDevices)..where((t) => t.aquariumId.equals(aquariumId))).watch();
  Stream<List<SensorDevice>> watchAll() => select(sensorDevices).watch();
  Future<List<SensorDevice>> getFor(String aquariumId) =>
      (select(sensorDevices)..where((t) => t.aquariumId.equals(aquariumId))).get();
  Future<List<SensorDevice>> getAll() => select(sensorDevices).get();
  Future<void> upsert(SensorDevice s) => into(sensorDevices).insertOnConflictUpdate(s.toInsertable());
  Future<void> deleteById(String id) => (delete(sensorDevices)..where((t) => t.id.equals(id))).go();
}

@DriftAccessor(tables: [SensorTodoItems])
class SensorTodoDao extends DatabaseAccessor<AppDatabase> with _$SensorTodoDaoMixin {
  SensorTodoDao(super.db);

  Stream<List<SensorTodoItem>> watchFor(String aquariumId) =>
      (select(sensorTodoItems)..where((t) => t.aquariumId.equals(aquariumId))).watch();
  Future<void> upsert(SensorTodoItem i) => into(sensorTodoItems).insertOnConflictUpdate(i.toInsertable());
  Future<void> insertAll(List<SensorTodoItem> list) =>
      batch((b) => b.insertAllOnConflictUpdate(sensorTodoItems, list.map((e) => e.toInsertable()).toList()));
  Future<void> deleteById(String id) => (delete(sensorTodoItems)..where((t) => t.id.equals(id))).go();
}

@DriftAccessor(tables: [UserContextLogs])
class ContextDao extends DatabaseAccessor<AppDatabase> with _$ContextDaoMixin {
  ContextDao(super.db);

  Stream<List<UserContextLog>> watchFor(String aquariumId) => (select(userContextLogs)
        ..where((t) => t.aquariumId.equals(aquariumId))
        ..orderBy([(t) => OrderingTerm.desc(t.timestamp)]))
      .watch();
  Future<List<UserContextLog>> getSince(String aquariumId, DateTime since) => (select(userContextLogs)
        ..where((t) => t.aquariumId.equals(aquariumId) & t.timestamp.isBiggerOrEqualValue(since))
        ..orderBy([(t) => OrderingTerm.desc(t.timestamp)]))
      .get();
  Future<void> insert(UserContextLog l) => into(userContextLogs).insertOnConflictUpdate(l.toInsertable());
  Future<void> deleteById(String id) => (delete(userContextLogs)..where((t) => t.id.equals(id))).go();
}

@DriftAccessor(tables: [AlertNotifications])
class AlertDao extends DatabaseAccessor<AppDatabase> with _$AlertDaoMixin {
  AlertDao(super.db);

  Stream<List<AlertNotification>> watchAll() =>
      (select(alertNotifications)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
  Future<List<AlertNotification>> getAll() => select(alertNotifications).get();
  Future<AlertNotification?> findRecentByKey(String key, DateTime since) => (select(alertNotifications)
        ..where((t) => t.dedupKey.equals(key) & t.createdAt.isBiggerOrEqualValue(since))
        ..limit(1))
      .getSingleOrNull();
  Future<void> upsert(AlertNotification a) => into(alertNotifications).insertOnConflictUpdate(a.toInsertable());
  Future<void> markAllRead() => update(alertNotifications).write(const AlertNotificationsCompanion(isRead: Value(true)));
}

// ---------------------------------------------------------------------------
// Database
// ---------------------------------------------------------------------------

@DriftDatabase(
  tables: [
    Aquariums,
    FishSpeciesTable,
    TankInhabitants,
    WaterReadings,
    VideoEventLogs,
    BehaviorSnapshots,
    AdvisorRecommendations,
    SensorDevices,
    SensorTodoItems,
    UserContextLogs,
    AlertNotifications,
  ],
  daos: [
    AquariumDao,
    SpeciesDao,
    InhabitantDao,
    WaterDao,
    VideoEventDao,
    BehaviorDao,
    AdvisorDao,
    SensorDao,
    SensorTodoDao,
    ContextDao,
    AlertDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Deletes all user data (species catalog included). Used by "Resetuj dane demo".
  Future<void> wipeAll() => transaction(() async {
        for (final table in allTables.toList().reversed) {
          await delete(table).go();
        }
      });
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
mixin _$AquariumDaoMixin on DatabaseAccessor<AppDatabase> {
  $AquariumsTable get aquariums => attachedDatabase.aquariums;
  AquariumDaoManager get managers => AquariumDaoManager(this);
}

class AquariumDaoManager {
  final _$AquariumDaoMixin _db;
  AquariumDaoManager(this._db);
  $$AquariumsTableTableManager get aquariums =>
      $$AquariumsTableTableManager(_db.attachedDatabase, _db.aquariums);
}

mixin _$SpeciesDaoMixin on DatabaseAccessor<AppDatabase> {
  $FishSpeciesTableTable get fishSpeciesTable =>
      attachedDatabase.fishSpeciesTable;
  SpeciesDaoManager get managers => SpeciesDaoManager(this);
}

class SpeciesDaoManager {
  final _$SpeciesDaoMixin _db;
  SpeciesDaoManager(this._db);
  $$FishSpeciesTableTableTableManager get fishSpeciesTable =>
      $$FishSpeciesTableTableTableManager(
        _db.attachedDatabase,
        _db.fishSpeciesTable,
      );
}

mixin _$InhabitantDaoMixin on DatabaseAccessor<AppDatabase> {
  $AquariumsTable get aquariums => attachedDatabase.aquariums;
  $TankInhabitantsTable get tankInhabitants => attachedDatabase.tankInhabitants;
  InhabitantDaoManager get managers => InhabitantDaoManager(this);
}

class InhabitantDaoManager {
  final _$InhabitantDaoMixin _db;
  InhabitantDaoManager(this._db);
  $$AquariumsTableTableManager get aquariums =>
      $$AquariumsTableTableManager(_db.attachedDatabase, _db.aquariums);
  $$TankInhabitantsTableTableManager get tankInhabitants =>
      $$TankInhabitantsTableTableManager(
        _db.attachedDatabase,
        _db.tankInhabitants,
      );
}

mixin _$WaterDaoMixin on DatabaseAccessor<AppDatabase> {
  $AquariumsTable get aquariums => attachedDatabase.aquariums;
  $WaterReadingsTable get waterReadings => attachedDatabase.waterReadings;
  WaterDaoManager get managers => WaterDaoManager(this);
}

class WaterDaoManager {
  final _$WaterDaoMixin _db;
  WaterDaoManager(this._db);
  $$AquariumsTableTableManager get aquariums =>
      $$AquariumsTableTableManager(_db.attachedDatabase, _db.aquariums);
  $$WaterReadingsTableTableManager get waterReadings =>
      $$WaterReadingsTableTableManager(_db.attachedDatabase, _db.waterReadings);
}

mixin _$VideoEventDaoMixin on DatabaseAccessor<AppDatabase> {
  $AquariumsTable get aquariums => attachedDatabase.aquariums;
  $VideoEventLogsTable get videoEventLogs => attachedDatabase.videoEventLogs;
  VideoEventDaoManager get managers => VideoEventDaoManager(this);
}

class VideoEventDaoManager {
  final _$VideoEventDaoMixin _db;
  VideoEventDaoManager(this._db);
  $$AquariumsTableTableManager get aquariums =>
      $$AquariumsTableTableManager(_db.attachedDatabase, _db.aquariums);
  $$VideoEventLogsTableTableManager get videoEventLogs =>
      $$VideoEventLogsTableTableManager(
        _db.attachedDatabase,
        _db.videoEventLogs,
      );
}

mixin _$BehaviorDaoMixin on DatabaseAccessor<AppDatabase> {
  $AquariumsTable get aquariums => attachedDatabase.aquariums;
  $BehaviorSnapshotsTable get behaviorSnapshots =>
      attachedDatabase.behaviorSnapshots;
  BehaviorDaoManager get managers => BehaviorDaoManager(this);
}

class BehaviorDaoManager {
  final _$BehaviorDaoMixin _db;
  BehaviorDaoManager(this._db);
  $$AquariumsTableTableManager get aquariums =>
      $$AquariumsTableTableManager(_db.attachedDatabase, _db.aquariums);
  $$BehaviorSnapshotsTableTableManager get behaviorSnapshots =>
      $$BehaviorSnapshotsTableTableManager(
        _db.attachedDatabase,
        _db.behaviorSnapshots,
      );
}

mixin _$AdvisorDaoMixin on DatabaseAccessor<AppDatabase> {
  $AquariumsTable get aquariums => attachedDatabase.aquariums;
  $AdvisorRecommendationsTable get advisorRecommendations =>
      attachedDatabase.advisorRecommendations;
  AdvisorDaoManager get managers => AdvisorDaoManager(this);
}

class AdvisorDaoManager {
  final _$AdvisorDaoMixin _db;
  AdvisorDaoManager(this._db);
  $$AquariumsTableTableManager get aquariums =>
      $$AquariumsTableTableManager(_db.attachedDatabase, _db.aquariums);
  $$AdvisorRecommendationsTableTableManager get advisorRecommendations =>
      $$AdvisorRecommendationsTableTableManager(
        _db.attachedDatabase,
        _db.advisorRecommendations,
      );
}

mixin _$SensorDaoMixin on DatabaseAccessor<AppDatabase> {
  $AquariumsTable get aquariums => attachedDatabase.aquariums;
  $SensorDevicesTable get sensorDevices => attachedDatabase.sensorDevices;
  SensorDaoManager get managers => SensorDaoManager(this);
}

class SensorDaoManager {
  final _$SensorDaoMixin _db;
  SensorDaoManager(this._db);
  $$AquariumsTableTableManager get aquariums =>
      $$AquariumsTableTableManager(_db.attachedDatabase, _db.aquariums);
  $$SensorDevicesTableTableManager get sensorDevices =>
      $$SensorDevicesTableTableManager(_db.attachedDatabase, _db.sensorDevices);
}

mixin _$SensorTodoDaoMixin on DatabaseAccessor<AppDatabase> {
  $AquariumsTable get aquariums => attachedDatabase.aquariums;
  $SensorTodoItemsTable get sensorTodoItems => attachedDatabase.sensorTodoItems;
  SensorTodoDaoManager get managers => SensorTodoDaoManager(this);
}

class SensorTodoDaoManager {
  final _$SensorTodoDaoMixin _db;
  SensorTodoDaoManager(this._db);
  $$AquariumsTableTableManager get aquariums =>
      $$AquariumsTableTableManager(_db.attachedDatabase, _db.aquariums);
  $$SensorTodoItemsTableTableManager get sensorTodoItems =>
      $$SensorTodoItemsTableTableManager(
        _db.attachedDatabase,
        _db.sensorTodoItems,
      );
}

mixin _$ContextDaoMixin on DatabaseAccessor<AppDatabase> {
  $AquariumsTable get aquariums => attachedDatabase.aquariums;
  $UserContextLogsTable get userContextLogs => attachedDatabase.userContextLogs;
  ContextDaoManager get managers => ContextDaoManager(this);
}

class ContextDaoManager {
  final _$ContextDaoMixin _db;
  ContextDaoManager(this._db);
  $$AquariumsTableTableManager get aquariums =>
      $$AquariumsTableTableManager(_db.attachedDatabase, _db.aquariums);
  $$UserContextLogsTableTableManager get userContextLogs =>
      $$UserContextLogsTableTableManager(
        _db.attachedDatabase,
        _db.userContextLogs,
      );
}

mixin _$AlertDaoMixin on DatabaseAccessor<AppDatabase> {
  $AquariumsTable get aquariums => attachedDatabase.aquariums;
  $AlertNotificationsTable get alertNotifications =>
      attachedDatabase.alertNotifications;
  AlertDaoManager get managers => AlertDaoManager(this);
}

class AlertDaoManager {
  final _$AlertDaoMixin _db;
  AlertDaoManager(this._db);
  $$AquariumsTableTableManager get aquariums =>
      $$AquariumsTableTableManager(_db.attachedDatabase, _db.aquariums);
  $$AlertNotificationsTableTableManager get alertNotifications =>
      $$AlertNotificationsTableTableManager(
        _db.attachedDatabase,
        _db.alertNotifications,
      );
}

class $AquariumsTable extends Aquariums
    with TableInfo<$AquariumsTable, Aquarium> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AquariumsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TankType, String> tankType =
      GeneratedColumn<String>(
        'tank_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TankType>($AquariumsTable.$convertertankType);
  static const VerificationMeta _volumeLitersMeta = const VerificationMeta(
    'volumeLiters',
  );
  @override
  late final GeneratedColumn<double> volumeLiters = GeneratedColumn<double>(
    'volume_liters',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lengthCmMeta = const VerificationMeta(
    'lengthCm',
  );
  @override
  late final GeneratedColumn<double> lengthCm = GeneratedColumn<double>(
    'length_cm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _widthCmMeta = const VerificationMeta(
    'widthCm',
  );
  @override
  late final GeneratedColumn<double> widthCm = GeneratedColumn<double>(
    'width_cm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
    'height_cm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setupDateMeta = const VerificationMeta(
    'setupDate',
  );
  @override
  late final GeneratedColumn<DateTime> setupDate = GeneratedColumn<DateTime>(
    'setup_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CyclingStatus, String>
  cyclingStatus = GeneratedColumn<String>(
    'cycling_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<CyclingStatus>($AquariumsTable.$convertercyclingStatus);
  static const VerificationMeta _filterDescriptionMeta = const VerificationMeta(
    'filterDescription',
  );
  @override
  late final GeneratedColumn<String> filterDescription =
      GeneratedColumn<String>(
        'filter_description',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _heaterWattageMeta = const VerificationMeta(
    'heaterWattage',
  );
  @override
  late final GeneratedColumn<int> heaterWattage = GeneratedColumn<int>(
    'heater_wattage',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _co2EnabledMeta = const VerificationMeta(
    'co2Enabled',
  );
  @override
  late final GeneratedColumn<bool> co2Enabled = GeneratedColumn<bool>(
    'co2_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("co2_enabled" IN (0, 1))',
    ),
  );
  static const VerificationMeta _lightingHoursPerDayMeta =
      const VerificationMeta('lightingHoursPerDay');
  @override
  late final GeneratedColumn<double> lightingHoursPerDay =
      GeneratedColumn<double>(
        'lighting_hours_per_day',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _substrateTypeMeta = const VerificationMeta(
    'substrateType',
  );
  @override
  late final GeneratedColumn<String> substrateType = GeneratedColumn<String>(
    'substrate_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PlantDensity, String>
  plantDensity = GeneratedColumn<String>(
    'plant_density',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<PlantDensity>($AquariumsTable.$converterplantDensity);
  @override
  late final GeneratedColumnWithTypeConverter<WaterSource, String> waterSource =
      GeneratedColumn<String>(
        'water_source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<WaterSource>($AquariumsTable.$converterwaterSource);
  static const VerificationMeta _feedingScheduleMeta = const VerificationMeta(
    'feedingSchedule',
  );
  @override
  late final GeneratedColumn<String> feedingSchedule = GeneratedColumn<String>(
    'feeding_schedule',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CameraSourceMode, String>
  cameraSourceMode = GeneratedColumn<String>(
    'camera_source_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<CameraSourceMode>($AquariumsTable.$convertercameraSourceMode);
  static const VerificationMeta _rtspUrlMeta = const VerificationMeta(
    'rtspUrl',
  );
  @override
  late final GeneratedColumn<String> rtspUrl = GeneratedColumn<String>(
    'rtsp_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _is24x7MonitoringEnabledMeta =
      const VerificationMeta('is24x7MonitoringEnabled');
  @override
  late final GeneratedColumn<bool> is24x7MonitoringEnabled =
      GeneratedColumn<bool>(
        'is24x7_monitoring_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is24x7_monitoring_enabled" IN (0, 1))',
        ),
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    tankType,
    volumeLiters,
    lengthCm,
    widthCm,
    heightCm,
    setupDate,
    cyclingStatus,
    filterDescription,
    heaterWattage,
    co2Enabled,
    lightingHoursPerDay,
    substrateType,
    plantDensity,
    waterSource,
    feedingSchedule,
    cameraSourceMode,
    rtspUrl,
    is24x7MonitoringEnabled,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'aquariums';
  @override
  VerificationContext validateIntegrity(
    Insertable<Aquarium> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('volume_liters')) {
      context.handle(
        _volumeLitersMeta,
        volumeLiters.isAcceptableOrUnknown(
          data['volume_liters']!,
          _volumeLitersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_volumeLitersMeta);
    }
    if (data.containsKey('length_cm')) {
      context.handle(
        _lengthCmMeta,
        lengthCm.isAcceptableOrUnknown(data['length_cm']!, _lengthCmMeta),
      );
    } else if (isInserting) {
      context.missing(_lengthCmMeta);
    }
    if (data.containsKey('width_cm')) {
      context.handle(
        _widthCmMeta,
        widthCm.isAcceptableOrUnknown(data['width_cm']!, _widthCmMeta),
      );
    } else if (isInserting) {
      context.missing(_widthCmMeta);
    }
    if (data.containsKey('height_cm')) {
      context.handle(
        _heightCmMeta,
        heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta),
      );
    } else if (isInserting) {
      context.missing(_heightCmMeta);
    }
    if (data.containsKey('setup_date')) {
      context.handle(
        _setupDateMeta,
        setupDate.isAcceptableOrUnknown(data['setup_date']!, _setupDateMeta),
      );
    } else if (isInserting) {
      context.missing(_setupDateMeta);
    }
    if (data.containsKey('filter_description')) {
      context.handle(
        _filterDescriptionMeta,
        filterDescription.isAcceptableOrUnknown(
          data['filter_description']!,
          _filterDescriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_filterDescriptionMeta);
    }
    if (data.containsKey('heater_wattage')) {
      context.handle(
        _heaterWattageMeta,
        heaterWattage.isAcceptableOrUnknown(
          data['heater_wattage']!,
          _heaterWattageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_heaterWattageMeta);
    }
    if (data.containsKey('co2_enabled')) {
      context.handle(
        _co2EnabledMeta,
        co2Enabled.isAcceptableOrUnknown(data['co2_enabled']!, _co2EnabledMeta),
      );
    } else if (isInserting) {
      context.missing(_co2EnabledMeta);
    }
    if (data.containsKey('lighting_hours_per_day')) {
      context.handle(
        _lightingHoursPerDayMeta,
        lightingHoursPerDay.isAcceptableOrUnknown(
          data['lighting_hours_per_day']!,
          _lightingHoursPerDayMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lightingHoursPerDayMeta);
    }
    if (data.containsKey('substrate_type')) {
      context.handle(
        _substrateTypeMeta,
        substrateType.isAcceptableOrUnknown(
          data['substrate_type']!,
          _substrateTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_substrateTypeMeta);
    }
    if (data.containsKey('feeding_schedule')) {
      context.handle(
        _feedingScheduleMeta,
        feedingSchedule.isAcceptableOrUnknown(
          data['feeding_schedule']!,
          _feedingScheduleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_feedingScheduleMeta);
    }
    if (data.containsKey('rtsp_url')) {
      context.handle(
        _rtspUrlMeta,
        rtspUrl.isAcceptableOrUnknown(data['rtsp_url']!, _rtspUrlMeta),
      );
    }
    if (data.containsKey('is24x7_monitoring_enabled')) {
      context.handle(
        _is24x7MonitoringEnabledMeta,
        is24x7MonitoringEnabled.isAcceptableOrUnknown(
          data['is24x7_monitoring_enabled']!,
          _is24x7MonitoringEnabledMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_is24x7MonitoringEnabledMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Aquarium map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Aquarium(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      tankType: $AquariumsTable.$convertertankType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tank_type'],
        )!,
      ),
      volumeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume_liters'],
      )!,
      lengthCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}length_cm'],
      )!,
      widthCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}width_cm'],
      )!,
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_cm'],
      )!,
      setupDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}setup_date'],
      )!,
      cyclingStatus: $AquariumsTable.$convertercyclingStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}cycling_status'],
        )!,
      ),
      filterDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}filter_description'],
      )!,
      heaterWattage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}heater_wattage'],
      )!,
      co2Enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}co2_enabled'],
      )!,
      lightingHoursPerDay: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lighting_hours_per_day'],
      )!,
      substrateType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}substrate_type'],
      )!,
      plantDensity: $AquariumsTable.$converterplantDensity.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}plant_density'],
        )!,
      ),
      waterSource: $AquariumsTable.$converterwaterSource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}water_source'],
        )!,
      ),
      feedingSchedule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feeding_schedule'],
      )!,
      cameraSourceMode: $AquariumsTable.$convertercameraSourceMode.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}camera_source_mode'],
        )!,
      ),
      rtspUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rtsp_url'],
      ),
      is24x7MonitoringEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is24x7_monitoring_enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AquariumsTable createAlias(String alias) {
    return $AquariumsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TankType, String, String> $convertertankType =
      const EnumNameConverter<TankType>(TankType.values);
  static JsonTypeConverter2<CyclingStatus, String, String>
  $convertercyclingStatus = const EnumNameConverter<CyclingStatus>(
    CyclingStatus.values,
  );
  static JsonTypeConverter2<PlantDensity, String, String>
  $converterplantDensity = const EnumNameConverter<PlantDensity>(
    PlantDensity.values,
  );
  static JsonTypeConverter2<WaterSource, String, String> $converterwaterSource =
      const EnumNameConverter<WaterSource>(WaterSource.values);
  static JsonTypeConverter2<CameraSourceMode, String, String>
  $convertercameraSourceMode = const EnumNameConverter<CameraSourceMode>(
    CameraSourceMode.values,
  );
}

class AquariumsCompanion extends UpdateCompanion<Aquarium> {
  final Value<String> id;
  final Value<String> name;
  final Value<TankType> tankType;
  final Value<double> volumeLiters;
  final Value<double> lengthCm;
  final Value<double> widthCm;
  final Value<double> heightCm;
  final Value<DateTime> setupDate;
  final Value<CyclingStatus> cyclingStatus;
  final Value<String> filterDescription;
  final Value<int> heaterWattage;
  final Value<bool> co2Enabled;
  final Value<double> lightingHoursPerDay;
  final Value<String> substrateType;
  final Value<PlantDensity> plantDensity;
  final Value<WaterSource> waterSource;
  final Value<String> feedingSchedule;
  final Value<CameraSourceMode> cameraSourceMode;
  final Value<String?> rtspUrl;
  final Value<bool> is24x7MonitoringEnabled;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AquariumsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.tankType = const Value.absent(),
    this.volumeLiters = const Value.absent(),
    this.lengthCm = const Value.absent(),
    this.widthCm = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.setupDate = const Value.absent(),
    this.cyclingStatus = const Value.absent(),
    this.filterDescription = const Value.absent(),
    this.heaterWattage = const Value.absent(),
    this.co2Enabled = const Value.absent(),
    this.lightingHoursPerDay = const Value.absent(),
    this.substrateType = const Value.absent(),
    this.plantDensity = const Value.absent(),
    this.waterSource = const Value.absent(),
    this.feedingSchedule = const Value.absent(),
    this.cameraSourceMode = const Value.absent(),
    this.rtspUrl = const Value.absent(),
    this.is24x7MonitoringEnabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AquariumsCompanion.insert({
    required String id,
    required String name,
    required TankType tankType,
    required double volumeLiters,
    required double lengthCm,
    required double widthCm,
    required double heightCm,
    required DateTime setupDate,
    required CyclingStatus cyclingStatus,
    required String filterDescription,
    required int heaterWattage,
    required bool co2Enabled,
    required double lightingHoursPerDay,
    required String substrateType,
    required PlantDensity plantDensity,
    required WaterSource waterSource,
    required String feedingSchedule,
    required CameraSourceMode cameraSourceMode,
    this.rtspUrl = const Value.absent(),
    required bool is24x7MonitoringEnabled,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       tankType = Value(tankType),
       volumeLiters = Value(volumeLiters),
       lengthCm = Value(lengthCm),
       widthCm = Value(widthCm),
       heightCm = Value(heightCm),
       setupDate = Value(setupDate),
       cyclingStatus = Value(cyclingStatus),
       filterDescription = Value(filterDescription),
       heaterWattage = Value(heaterWattage),
       co2Enabled = Value(co2Enabled),
       lightingHoursPerDay = Value(lightingHoursPerDay),
       substrateType = Value(substrateType),
       plantDensity = Value(plantDensity),
       waterSource = Value(waterSource),
       feedingSchedule = Value(feedingSchedule),
       cameraSourceMode = Value(cameraSourceMode),
       is24x7MonitoringEnabled = Value(is24x7MonitoringEnabled),
       createdAt = Value(createdAt);
  static Insertable<Aquarium> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? tankType,
    Expression<double>? volumeLiters,
    Expression<double>? lengthCm,
    Expression<double>? widthCm,
    Expression<double>? heightCm,
    Expression<DateTime>? setupDate,
    Expression<String>? cyclingStatus,
    Expression<String>? filterDescription,
    Expression<int>? heaterWattage,
    Expression<bool>? co2Enabled,
    Expression<double>? lightingHoursPerDay,
    Expression<String>? substrateType,
    Expression<String>? plantDensity,
    Expression<String>? waterSource,
    Expression<String>? feedingSchedule,
    Expression<String>? cameraSourceMode,
    Expression<String>? rtspUrl,
    Expression<bool>? is24x7MonitoringEnabled,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (tankType != null) 'tank_type': tankType,
      if (volumeLiters != null) 'volume_liters': volumeLiters,
      if (lengthCm != null) 'length_cm': lengthCm,
      if (widthCm != null) 'width_cm': widthCm,
      if (heightCm != null) 'height_cm': heightCm,
      if (setupDate != null) 'setup_date': setupDate,
      if (cyclingStatus != null) 'cycling_status': cyclingStatus,
      if (filterDescription != null) 'filter_description': filterDescription,
      if (heaterWattage != null) 'heater_wattage': heaterWattage,
      if (co2Enabled != null) 'co2_enabled': co2Enabled,
      if (lightingHoursPerDay != null)
        'lighting_hours_per_day': lightingHoursPerDay,
      if (substrateType != null) 'substrate_type': substrateType,
      if (plantDensity != null) 'plant_density': plantDensity,
      if (waterSource != null) 'water_source': waterSource,
      if (feedingSchedule != null) 'feeding_schedule': feedingSchedule,
      if (cameraSourceMode != null) 'camera_source_mode': cameraSourceMode,
      if (rtspUrl != null) 'rtsp_url': rtspUrl,
      if (is24x7MonitoringEnabled != null)
        'is24x7_monitoring_enabled': is24x7MonitoringEnabled,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AquariumsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<TankType>? tankType,
    Value<double>? volumeLiters,
    Value<double>? lengthCm,
    Value<double>? widthCm,
    Value<double>? heightCm,
    Value<DateTime>? setupDate,
    Value<CyclingStatus>? cyclingStatus,
    Value<String>? filterDescription,
    Value<int>? heaterWattage,
    Value<bool>? co2Enabled,
    Value<double>? lightingHoursPerDay,
    Value<String>? substrateType,
    Value<PlantDensity>? plantDensity,
    Value<WaterSource>? waterSource,
    Value<String>? feedingSchedule,
    Value<CameraSourceMode>? cameraSourceMode,
    Value<String?>? rtspUrl,
    Value<bool>? is24x7MonitoringEnabled,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AquariumsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      tankType: tankType ?? this.tankType,
      volumeLiters: volumeLiters ?? this.volumeLiters,
      lengthCm: lengthCm ?? this.lengthCm,
      widthCm: widthCm ?? this.widthCm,
      heightCm: heightCm ?? this.heightCm,
      setupDate: setupDate ?? this.setupDate,
      cyclingStatus: cyclingStatus ?? this.cyclingStatus,
      filterDescription: filterDescription ?? this.filterDescription,
      heaterWattage: heaterWattage ?? this.heaterWattage,
      co2Enabled: co2Enabled ?? this.co2Enabled,
      lightingHoursPerDay: lightingHoursPerDay ?? this.lightingHoursPerDay,
      substrateType: substrateType ?? this.substrateType,
      plantDensity: plantDensity ?? this.plantDensity,
      waterSource: waterSource ?? this.waterSource,
      feedingSchedule: feedingSchedule ?? this.feedingSchedule,
      cameraSourceMode: cameraSourceMode ?? this.cameraSourceMode,
      rtspUrl: rtspUrl ?? this.rtspUrl,
      is24x7MonitoringEnabled:
          is24x7MonitoringEnabled ?? this.is24x7MonitoringEnabled,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (tankType.present) {
      map['tank_type'] = Variable<String>(
        $AquariumsTable.$convertertankType.toSql(tankType.value),
      );
    }
    if (volumeLiters.present) {
      map['volume_liters'] = Variable<double>(volumeLiters.value);
    }
    if (lengthCm.present) {
      map['length_cm'] = Variable<double>(lengthCm.value);
    }
    if (widthCm.present) {
      map['width_cm'] = Variable<double>(widthCm.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<double>(heightCm.value);
    }
    if (setupDate.present) {
      map['setup_date'] = Variable<DateTime>(setupDate.value);
    }
    if (cyclingStatus.present) {
      map['cycling_status'] = Variable<String>(
        $AquariumsTable.$convertercyclingStatus.toSql(cyclingStatus.value),
      );
    }
    if (filterDescription.present) {
      map['filter_description'] = Variable<String>(filterDescription.value);
    }
    if (heaterWattage.present) {
      map['heater_wattage'] = Variable<int>(heaterWattage.value);
    }
    if (co2Enabled.present) {
      map['co2_enabled'] = Variable<bool>(co2Enabled.value);
    }
    if (lightingHoursPerDay.present) {
      map['lighting_hours_per_day'] = Variable<double>(
        lightingHoursPerDay.value,
      );
    }
    if (substrateType.present) {
      map['substrate_type'] = Variable<String>(substrateType.value);
    }
    if (plantDensity.present) {
      map['plant_density'] = Variable<String>(
        $AquariumsTable.$converterplantDensity.toSql(plantDensity.value),
      );
    }
    if (waterSource.present) {
      map['water_source'] = Variable<String>(
        $AquariumsTable.$converterwaterSource.toSql(waterSource.value),
      );
    }
    if (feedingSchedule.present) {
      map['feeding_schedule'] = Variable<String>(feedingSchedule.value);
    }
    if (cameraSourceMode.present) {
      map['camera_source_mode'] = Variable<String>(
        $AquariumsTable.$convertercameraSourceMode.toSql(
          cameraSourceMode.value,
        ),
      );
    }
    if (rtspUrl.present) {
      map['rtsp_url'] = Variable<String>(rtspUrl.value);
    }
    if (is24x7MonitoringEnabled.present) {
      map['is24x7_monitoring_enabled'] = Variable<bool>(
        is24x7MonitoringEnabled.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AquariumsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('tankType: $tankType, ')
          ..write('volumeLiters: $volumeLiters, ')
          ..write('lengthCm: $lengthCm, ')
          ..write('widthCm: $widthCm, ')
          ..write('heightCm: $heightCm, ')
          ..write('setupDate: $setupDate, ')
          ..write('cyclingStatus: $cyclingStatus, ')
          ..write('filterDescription: $filterDescription, ')
          ..write('heaterWattage: $heaterWattage, ')
          ..write('co2Enabled: $co2Enabled, ')
          ..write('lightingHoursPerDay: $lightingHoursPerDay, ')
          ..write('substrateType: $substrateType, ')
          ..write('plantDensity: $plantDensity, ')
          ..write('waterSource: $waterSource, ')
          ..write('feedingSchedule: $feedingSchedule, ')
          ..write('cameraSourceMode: $cameraSourceMode, ')
          ..write('rtspUrl: $rtspUrl, ')
          ..write('is24x7MonitoringEnabled: $is24x7MonitoringEnabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$AquariumInsertable implements Insertable<Aquarium> {
  Aquarium _object;
  _$AquariumInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return AquariumsCompanion(
      id: Value(_object.id),
      name: Value(_object.name),
      tankType: Value(_object.tankType),
      volumeLiters: Value(_object.volumeLiters),
      lengthCm: Value(_object.lengthCm),
      widthCm: Value(_object.widthCm),
      heightCm: Value(_object.heightCm),
      setupDate: Value(_object.setupDate),
      cyclingStatus: Value(_object.cyclingStatus),
      filterDescription: Value(_object.filterDescription),
      heaterWattage: Value(_object.heaterWattage),
      co2Enabled: Value(_object.co2Enabled),
      lightingHoursPerDay: Value(_object.lightingHoursPerDay),
      substrateType: Value(_object.substrateType),
      plantDensity: Value(_object.plantDensity),
      waterSource: Value(_object.waterSource),
      feedingSchedule: Value(_object.feedingSchedule),
      cameraSourceMode: Value(_object.cameraSourceMode),
      rtspUrl: Value(_object.rtspUrl),
      is24x7MonitoringEnabled: Value(_object.is24x7MonitoringEnabled),
      createdAt: Value(_object.createdAt),
    ).toColumns(false);
  }
}

extension AquariumToInsertable on Aquarium {
  _$AquariumInsertable toInsertable() {
    return _$AquariumInsertable(this);
  }
}

class $FishSpeciesTableTable extends FishSpeciesTable
    with TableInfo<$FishSpeciesTableTable, FishSpecies> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FishSpeciesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _polishNameMeta = const VerificationMeta(
    'polishName',
  );
  @override
  late final GeneratedColumn<String> polishName = GeneratedColumn<String>(
    'polish_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scientificNameMeta = const VerificationMeta(
    'scientificName',
  );
  @override
  late final GeneratedColumn<String> scientificName = GeneratedColumn<String>(
    'scientific_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SpeciesCategory, String>
  category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<SpeciesCategory>($FishSpeciesTableTable.$convertercategory);
  @override
  late final GeneratedColumnWithTypeConverter<WaterType, String> waterType =
      GeneratedColumn<String>(
        'water_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<WaterType>($FishSpeciesTableTable.$converterwaterType);
  static const VerificationMeta _minTankLitersMeta = const VerificationMeta(
    'minTankLiters',
  );
  @override
  late final GeneratedColumn<int> minTankLiters = GeneratedColumn<int>(
    'min_tank_liters',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tempMinCMeta = const VerificationMeta(
    'tempMinC',
  );
  @override
  late final GeneratedColumn<double> tempMinC = GeneratedColumn<double>(
    'temp_min_c',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tempMaxCMeta = const VerificationMeta(
    'tempMaxC',
  );
  @override
  late final GeneratedColumn<double> tempMaxC = GeneratedColumn<double>(
    'temp_max_c',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phMinMeta = const VerificationMeta('phMin');
  @override
  late final GeneratedColumn<double> phMin = GeneratedColumn<double>(
    'ph_min',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phMaxMeta = const VerificationMeta('phMax');
  @override
  late final GeneratedColumn<double> phMax = GeneratedColumn<double>(
    'ph_max',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ghMinMeta = const VerificationMeta('ghMin');
  @override
  late final GeneratedColumn<double> ghMin = GeneratedColumn<double>(
    'gh_min',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ghMaxMeta = const VerificationMeta('ghMax');
  @override
  late final GeneratedColumn<double> ghMax = GeneratedColumn<double>(
    'gh_max',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Temperament, String> temperament =
      GeneratedColumn<String>(
        'temperament',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Temperament>(
        $FishSpeciesTableTable.$convertertemperament,
      );
  @override
  late final GeneratedColumnWithTypeConverter<SwimmingZone, String>
  swimmingZone = GeneratedColumn<String>(
    'swimming_zone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<SwimmingZone>($FishSpeciesTableTable.$converterswimmingZone);
  static const VerificationMeta _minSchoolSizeMeta = const VerificationMeta(
    'minSchoolSize',
  );
  @override
  late final GeneratedColumn<int> minSchoolSize = GeneratedColumn<int>(
    'min_school_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxLengthCmMeta = const VerificationMeta(
    'maxLengthCm',
  );
  @override
  late final GeneratedColumn<double> maxLengthCm = GeneratedColumn<double>(
    'max_length_cm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bioloadScoreMeta = const VerificationMeta(
    'bioloadScore',
  );
  @override
  late final GeneratedColumn<double> bioloadScore = GeneratedColumn<double>(
    'bioload_score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CareDifficulty, String>
  careDifficulty =
      GeneratedColumn<String>(
        'care_difficulty',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<CareDifficulty>(
        $FishSpeciesTableTable.$convertercareDifficulty,
      );
  static const VerificationMeta _dietMeta = const VerificationMeta('diet');
  @override
  late final GeneratedColumn<String> diet = GeneratedColumn<String>(
    'diet',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invertebrateSafeMeta = const VerificationMeta(
    'invertebrateSafe',
  );
  @override
  late final GeneratedColumn<bool> invertebrateSafe = GeneratedColumn<bool>(
    'invertebrate_safe',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("invertebrate_safe" IN (0, 1))',
    ),
  );
  static const VerificationMeta _plantSafeMeta = const VerificationMeta(
    'plantSafe',
  );
  @override
  late final GeneratedColumn<bool> plantSafe = GeneratedColumn<bool>(
    'plant_safe',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("plant_safe" IN (0, 1))',
    ),
  );
  static const VerificationMeta _compatibilityNotesPlMeta =
      const VerificationMeta('compatibilityNotesPl');
  @override
  late final GeneratedColumn<String> compatibilityNotesPl =
      GeneratedColumn<String>(
        'compatibility_notes_pl',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _finNipperMeta = const VerificationMeta(
    'finNipper',
  );
  @override
  late final GeneratedColumn<bool> finNipper = GeneratedColumn<bool>(
    'fin_nipper',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("fin_nipper" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _longFinnedMeta = const VerificationMeta(
    'longFinned',
  );
  @override
  late final GeneratedColumn<bool> longFinned = GeneratedColumn<bool>(
    'long_finned',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("long_finned" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _medicationSensitiveMeta =
      const VerificationMeta('medicationSensitive');
  @override
  late final GeneratedColumn<bool> medicationSensitive = GeneratedColumn<bool>(
    'medication_sensitive',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("medication_sensitive" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    polishName,
    scientificName,
    category,
    waterType,
    minTankLiters,
    tempMinC,
    tempMaxC,
    phMin,
    phMax,
    ghMin,
    ghMax,
    temperament,
    swimmingZone,
    minSchoolSize,
    maxLengthCm,
    bioloadScore,
    careDifficulty,
    diet,
    invertebrateSafe,
    plantSafe,
    compatibilityNotesPl,
    finNipper,
    longFinned,
    medicationSensitive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fish_species';
  @override
  VerificationContext validateIntegrity(
    Insertable<FishSpecies> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('polish_name')) {
      context.handle(
        _polishNameMeta,
        polishName.isAcceptableOrUnknown(data['polish_name']!, _polishNameMeta),
      );
    } else if (isInserting) {
      context.missing(_polishNameMeta);
    }
    if (data.containsKey('scientific_name')) {
      context.handle(
        _scientificNameMeta,
        scientificName.isAcceptableOrUnknown(
          data['scientific_name']!,
          _scientificNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scientificNameMeta);
    }
    if (data.containsKey('min_tank_liters')) {
      context.handle(
        _minTankLitersMeta,
        minTankLiters.isAcceptableOrUnknown(
          data['min_tank_liters']!,
          _minTankLitersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_minTankLitersMeta);
    }
    if (data.containsKey('temp_min_c')) {
      context.handle(
        _tempMinCMeta,
        tempMinC.isAcceptableOrUnknown(data['temp_min_c']!, _tempMinCMeta),
      );
    } else if (isInserting) {
      context.missing(_tempMinCMeta);
    }
    if (data.containsKey('temp_max_c')) {
      context.handle(
        _tempMaxCMeta,
        tempMaxC.isAcceptableOrUnknown(data['temp_max_c']!, _tempMaxCMeta),
      );
    } else if (isInserting) {
      context.missing(_tempMaxCMeta);
    }
    if (data.containsKey('ph_min')) {
      context.handle(
        _phMinMeta,
        phMin.isAcceptableOrUnknown(data['ph_min']!, _phMinMeta),
      );
    } else if (isInserting) {
      context.missing(_phMinMeta);
    }
    if (data.containsKey('ph_max')) {
      context.handle(
        _phMaxMeta,
        phMax.isAcceptableOrUnknown(data['ph_max']!, _phMaxMeta),
      );
    } else if (isInserting) {
      context.missing(_phMaxMeta);
    }
    if (data.containsKey('gh_min')) {
      context.handle(
        _ghMinMeta,
        ghMin.isAcceptableOrUnknown(data['gh_min']!, _ghMinMeta),
      );
    } else if (isInserting) {
      context.missing(_ghMinMeta);
    }
    if (data.containsKey('gh_max')) {
      context.handle(
        _ghMaxMeta,
        ghMax.isAcceptableOrUnknown(data['gh_max']!, _ghMaxMeta),
      );
    } else if (isInserting) {
      context.missing(_ghMaxMeta);
    }
    if (data.containsKey('min_school_size')) {
      context.handle(
        _minSchoolSizeMeta,
        minSchoolSize.isAcceptableOrUnknown(
          data['min_school_size']!,
          _minSchoolSizeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_minSchoolSizeMeta);
    }
    if (data.containsKey('max_length_cm')) {
      context.handle(
        _maxLengthCmMeta,
        maxLengthCm.isAcceptableOrUnknown(
          data['max_length_cm']!,
          _maxLengthCmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maxLengthCmMeta);
    }
    if (data.containsKey('bioload_score')) {
      context.handle(
        _bioloadScoreMeta,
        bioloadScore.isAcceptableOrUnknown(
          data['bioload_score']!,
          _bioloadScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bioloadScoreMeta);
    }
    if (data.containsKey('diet')) {
      context.handle(
        _dietMeta,
        diet.isAcceptableOrUnknown(data['diet']!, _dietMeta),
      );
    } else if (isInserting) {
      context.missing(_dietMeta);
    }
    if (data.containsKey('invertebrate_safe')) {
      context.handle(
        _invertebrateSafeMeta,
        invertebrateSafe.isAcceptableOrUnknown(
          data['invertebrate_safe']!,
          _invertebrateSafeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_invertebrateSafeMeta);
    }
    if (data.containsKey('plant_safe')) {
      context.handle(
        _plantSafeMeta,
        plantSafe.isAcceptableOrUnknown(data['plant_safe']!, _plantSafeMeta),
      );
    } else if (isInserting) {
      context.missing(_plantSafeMeta);
    }
    if (data.containsKey('compatibility_notes_pl')) {
      context.handle(
        _compatibilityNotesPlMeta,
        compatibilityNotesPl.isAcceptableOrUnknown(
          data['compatibility_notes_pl']!,
          _compatibilityNotesPlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_compatibilityNotesPlMeta);
    }
    if (data.containsKey('fin_nipper')) {
      context.handle(
        _finNipperMeta,
        finNipper.isAcceptableOrUnknown(data['fin_nipper']!, _finNipperMeta),
      );
    }
    if (data.containsKey('long_finned')) {
      context.handle(
        _longFinnedMeta,
        longFinned.isAcceptableOrUnknown(data['long_finned']!, _longFinnedMeta),
      );
    }
    if (data.containsKey('medication_sensitive')) {
      context.handle(
        _medicationSensitiveMeta,
        medicationSensitive.isAcceptableOrUnknown(
          data['medication_sensitive']!,
          _medicationSensitiveMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FishSpecies map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FishSpecies(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      polishName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}polish_name'],
      )!,
      scientificName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scientific_name'],
      )!,
      category: $FishSpeciesTableTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      waterType: $FishSpeciesTableTable.$converterwaterType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}water_type'],
        )!,
      ),
      minTankLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_tank_liters'],
      )!,
      tempMinC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temp_min_c'],
      )!,
      tempMaxC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temp_max_c'],
      )!,
      phMin: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ph_min'],
      )!,
      phMax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ph_max'],
      )!,
      ghMin: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gh_min'],
      )!,
      ghMax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gh_max'],
      )!,
      temperament: $FishSpeciesTableTable.$convertertemperament.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}temperament'],
        )!,
      ),
      swimmingZone: $FishSpeciesTableTable.$converterswimmingZone.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}swimming_zone'],
        )!,
      ),
      minSchoolSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_school_size'],
      )!,
      maxLengthCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_length_cm'],
      )!,
      bioloadScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bioload_score'],
      )!,
      careDifficulty: $FishSpeciesTableTable.$convertercareDifficulty.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}care_difficulty'],
        )!,
      ),
      diet: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diet'],
      )!,
      invertebrateSafe: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}invertebrate_safe'],
      )!,
      plantSafe: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}plant_safe'],
      )!,
      compatibilityNotesPl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}compatibility_notes_pl'],
      )!,
      finNipper: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}fin_nipper'],
      )!,
      longFinned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}long_finned'],
      )!,
      medicationSensitive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}medication_sensitive'],
      )!,
    );
  }

  @override
  $FishSpeciesTableTable createAlias(String alias) {
    return $FishSpeciesTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SpeciesCategory, String, String>
  $convertercategory = const EnumNameConverter<SpeciesCategory>(
    SpeciesCategory.values,
  );
  static JsonTypeConverter2<WaterType, String, String> $converterwaterType =
      const EnumNameConverter<WaterType>(WaterType.values);
  static JsonTypeConverter2<Temperament, String, String> $convertertemperament =
      const EnumNameConverter<Temperament>(Temperament.values);
  static JsonTypeConverter2<SwimmingZone, String, String>
  $converterswimmingZone = const EnumNameConverter<SwimmingZone>(
    SwimmingZone.values,
  );
  static JsonTypeConverter2<CareDifficulty, String, String>
  $convertercareDifficulty = const EnumNameConverter<CareDifficulty>(
    CareDifficulty.values,
  );
}

class FishSpeciesTableCompanion extends UpdateCompanion<FishSpecies> {
  final Value<String> id;
  final Value<String> polishName;
  final Value<String> scientificName;
  final Value<SpeciesCategory> category;
  final Value<WaterType> waterType;
  final Value<int> minTankLiters;
  final Value<double> tempMinC;
  final Value<double> tempMaxC;
  final Value<double> phMin;
  final Value<double> phMax;
  final Value<double> ghMin;
  final Value<double> ghMax;
  final Value<Temperament> temperament;
  final Value<SwimmingZone> swimmingZone;
  final Value<int> minSchoolSize;
  final Value<double> maxLengthCm;
  final Value<double> bioloadScore;
  final Value<CareDifficulty> careDifficulty;
  final Value<String> diet;
  final Value<bool> invertebrateSafe;
  final Value<bool> plantSafe;
  final Value<String> compatibilityNotesPl;
  final Value<bool> finNipper;
  final Value<bool> longFinned;
  final Value<bool> medicationSensitive;
  final Value<int> rowid;
  const FishSpeciesTableCompanion({
    this.id = const Value.absent(),
    this.polishName = const Value.absent(),
    this.scientificName = const Value.absent(),
    this.category = const Value.absent(),
    this.waterType = const Value.absent(),
    this.minTankLiters = const Value.absent(),
    this.tempMinC = const Value.absent(),
    this.tempMaxC = const Value.absent(),
    this.phMin = const Value.absent(),
    this.phMax = const Value.absent(),
    this.ghMin = const Value.absent(),
    this.ghMax = const Value.absent(),
    this.temperament = const Value.absent(),
    this.swimmingZone = const Value.absent(),
    this.minSchoolSize = const Value.absent(),
    this.maxLengthCm = const Value.absent(),
    this.bioloadScore = const Value.absent(),
    this.careDifficulty = const Value.absent(),
    this.diet = const Value.absent(),
    this.invertebrateSafe = const Value.absent(),
    this.plantSafe = const Value.absent(),
    this.compatibilityNotesPl = const Value.absent(),
    this.finNipper = const Value.absent(),
    this.longFinned = const Value.absent(),
    this.medicationSensitive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FishSpeciesTableCompanion.insert({
    required String id,
    required String polishName,
    required String scientificName,
    required SpeciesCategory category,
    required WaterType waterType,
    required int minTankLiters,
    required double tempMinC,
    required double tempMaxC,
    required double phMin,
    required double phMax,
    required double ghMin,
    required double ghMax,
    required Temperament temperament,
    required SwimmingZone swimmingZone,
    required int minSchoolSize,
    required double maxLengthCm,
    required double bioloadScore,
    required CareDifficulty careDifficulty,
    required String diet,
    required bool invertebrateSafe,
    required bool plantSafe,
    required String compatibilityNotesPl,
    this.finNipper = const Value.absent(),
    this.longFinned = const Value.absent(),
    this.medicationSensitive = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       polishName = Value(polishName),
       scientificName = Value(scientificName),
       category = Value(category),
       waterType = Value(waterType),
       minTankLiters = Value(minTankLiters),
       tempMinC = Value(tempMinC),
       tempMaxC = Value(tempMaxC),
       phMin = Value(phMin),
       phMax = Value(phMax),
       ghMin = Value(ghMin),
       ghMax = Value(ghMax),
       temperament = Value(temperament),
       swimmingZone = Value(swimmingZone),
       minSchoolSize = Value(minSchoolSize),
       maxLengthCm = Value(maxLengthCm),
       bioloadScore = Value(bioloadScore),
       careDifficulty = Value(careDifficulty),
       diet = Value(diet),
       invertebrateSafe = Value(invertebrateSafe),
       plantSafe = Value(plantSafe),
       compatibilityNotesPl = Value(compatibilityNotesPl);
  static Insertable<FishSpecies> custom({
    Expression<String>? id,
    Expression<String>? polishName,
    Expression<String>? scientificName,
    Expression<String>? category,
    Expression<String>? waterType,
    Expression<int>? minTankLiters,
    Expression<double>? tempMinC,
    Expression<double>? tempMaxC,
    Expression<double>? phMin,
    Expression<double>? phMax,
    Expression<double>? ghMin,
    Expression<double>? ghMax,
    Expression<String>? temperament,
    Expression<String>? swimmingZone,
    Expression<int>? minSchoolSize,
    Expression<double>? maxLengthCm,
    Expression<double>? bioloadScore,
    Expression<String>? careDifficulty,
    Expression<String>? diet,
    Expression<bool>? invertebrateSafe,
    Expression<bool>? plantSafe,
    Expression<String>? compatibilityNotesPl,
    Expression<bool>? finNipper,
    Expression<bool>? longFinned,
    Expression<bool>? medicationSensitive,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (polishName != null) 'polish_name': polishName,
      if (scientificName != null) 'scientific_name': scientificName,
      if (category != null) 'category': category,
      if (waterType != null) 'water_type': waterType,
      if (minTankLiters != null) 'min_tank_liters': minTankLiters,
      if (tempMinC != null) 'temp_min_c': tempMinC,
      if (tempMaxC != null) 'temp_max_c': tempMaxC,
      if (phMin != null) 'ph_min': phMin,
      if (phMax != null) 'ph_max': phMax,
      if (ghMin != null) 'gh_min': ghMin,
      if (ghMax != null) 'gh_max': ghMax,
      if (temperament != null) 'temperament': temperament,
      if (swimmingZone != null) 'swimming_zone': swimmingZone,
      if (minSchoolSize != null) 'min_school_size': minSchoolSize,
      if (maxLengthCm != null) 'max_length_cm': maxLengthCm,
      if (bioloadScore != null) 'bioload_score': bioloadScore,
      if (careDifficulty != null) 'care_difficulty': careDifficulty,
      if (diet != null) 'diet': diet,
      if (invertebrateSafe != null) 'invertebrate_safe': invertebrateSafe,
      if (plantSafe != null) 'plant_safe': plantSafe,
      if (compatibilityNotesPl != null)
        'compatibility_notes_pl': compatibilityNotesPl,
      if (finNipper != null) 'fin_nipper': finNipper,
      if (longFinned != null) 'long_finned': longFinned,
      if (medicationSensitive != null)
        'medication_sensitive': medicationSensitive,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FishSpeciesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? polishName,
    Value<String>? scientificName,
    Value<SpeciesCategory>? category,
    Value<WaterType>? waterType,
    Value<int>? minTankLiters,
    Value<double>? tempMinC,
    Value<double>? tempMaxC,
    Value<double>? phMin,
    Value<double>? phMax,
    Value<double>? ghMin,
    Value<double>? ghMax,
    Value<Temperament>? temperament,
    Value<SwimmingZone>? swimmingZone,
    Value<int>? minSchoolSize,
    Value<double>? maxLengthCm,
    Value<double>? bioloadScore,
    Value<CareDifficulty>? careDifficulty,
    Value<String>? diet,
    Value<bool>? invertebrateSafe,
    Value<bool>? plantSafe,
    Value<String>? compatibilityNotesPl,
    Value<bool>? finNipper,
    Value<bool>? longFinned,
    Value<bool>? medicationSensitive,
    Value<int>? rowid,
  }) {
    return FishSpeciesTableCompanion(
      id: id ?? this.id,
      polishName: polishName ?? this.polishName,
      scientificName: scientificName ?? this.scientificName,
      category: category ?? this.category,
      waterType: waterType ?? this.waterType,
      minTankLiters: minTankLiters ?? this.minTankLiters,
      tempMinC: tempMinC ?? this.tempMinC,
      tempMaxC: tempMaxC ?? this.tempMaxC,
      phMin: phMin ?? this.phMin,
      phMax: phMax ?? this.phMax,
      ghMin: ghMin ?? this.ghMin,
      ghMax: ghMax ?? this.ghMax,
      temperament: temperament ?? this.temperament,
      swimmingZone: swimmingZone ?? this.swimmingZone,
      minSchoolSize: minSchoolSize ?? this.minSchoolSize,
      maxLengthCm: maxLengthCm ?? this.maxLengthCm,
      bioloadScore: bioloadScore ?? this.bioloadScore,
      careDifficulty: careDifficulty ?? this.careDifficulty,
      diet: diet ?? this.diet,
      invertebrateSafe: invertebrateSafe ?? this.invertebrateSafe,
      plantSafe: plantSafe ?? this.plantSafe,
      compatibilityNotesPl: compatibilityNotesPl ?? this.compatibilityNotesPl,
      finNipper: finNipper ?? this.finNipper,
      longFinned: longFinned ?? this.longFinned,
      medicationSensitive: medicationSensitive ?? this.medicationSensitive,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (polishName.present) {
      map['polish_name'] = Variable<String>(polishName.value);
    }
    if (scientificName.present) {
      map['scientific_name'] = Variable<String>(scientificName.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(
        $FishSpeciesTableTable.$convertercategory.toSql(category.value),
      );
    }
    if (waterType.present) {
      map['water_type'] = Variable<String>(
        $FishSpeciesTableTable.$converterwaterType.toSql(waterType.value),
      );
    }
    if (minTankLiters.present) {
      map['min_tank_liters'] = Variable<int>(minTankLiters.value);
    }
    if (tempMinC.present) {
      map['temp_min_c'] = Variable<double>(tempMinC.value);
    }
    if (tempMaxC.present) {
      map['temp_max_c'] = Variable<double>(tempMaxC.value);
    }
    if (phMin.present) {
      map['ph_min'] = Variable<double>(phMin.value);
    }
    if (phMax.present) {
      map['ph_max'] = Variable<double>(phMax.value);
    }
    if (ghMin.present) {
      map['gh_min'] = Variable<double>(ghMin.value);
    }
    if (ghMax.present) {
      map['gh_max'] = Variable<double>(ghMax.value);
    }
    if (temperament.present) {
      map['temperament'] = Variable<String>(
        $FishSpeciesTableTable.$convertertemperament.toSql(temperament.value),
      );
    }
    if (swimmingZone.present) {
      map['swimming_zone'] = Variable<String>(
        $FishSpeciesTableTable.$converterswimmingZone.toSql(swimmingZone.value),
      );
    }
    if (minSchoolSize.present) {
      map['min_school_size'] = Variable<int>(minSchoolSize.value);
    }
    if (maxLengthCm.present) {
      map['max_length_cm'] = Variable<double>(maxLengthCm.value);
    }
    if (bioloadScore.present) {
      map['bioload_score'] = Variable<double>(bioloadScore.value);
    }
    if (careDifficulty.present) {
      map['care_difficulty'] = Variable<String>(
        $FishSpeciesTableTable.$convertercareDifficulty.toSql(
          careDifficulty.value,
        ),
      );
    }
    if (diet.present) {
      map['diet'] = Variable<String>(diet.value);
    }
    if (invertebrateSafe.present) {
      map['invertebrate_safe'] = Variable<bool>(invertebrateSafe.value);
    }
    if (plantSafe.present) {
      map['plant_safe'] = Variable<bool>(plantSafe.value);
    }
    if (compatibilityNotesPl.present) {
      map['compatibility_notes_pl'] = Variable<String>(
        compatibilityNotesPl.value,
      );
    }
    if (finNipper.present) {
      map['fin_nipper'] = Variable<bool>(finNipper.value);
    }
    if (longFinned.present) {
      map['long_finned'] = Variable<bool>(longFinned.value);
    }
    if (medicationSensitive.present) {
      map['medication_sensitive'] = Variable<bool>(medicationSensitive.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FishSpeciesTableCompanion(')
          ..write('id: $id, ')
          ..write('polishName: $polishName, ')
          ..write('scientificName: $scientificName, ')
          ..write('category: $category, ')
          ..write('waterType: $waterType, ')
          ..write('minTankLiters: $minTankLiters, ')
          ..write('tempMinC: $tempMinC, ')
          ..write('tempMaxC: $tempMaxC, ')
          ..write('phMin: $phMin, ')
          ..write('phMax: $phMax, ')
          ..write('ghMin: $ghMin, ')
          ..write('ghMax: $ghMax, ')
          ..write('temperament: $temperament, ')
          ..write('swimmingZone: $swimmingZone, ')
          ..write('minSchoolSize: $minSchoolSize, ')
          ..write('maxLengthCm: $maxLengthCm, ')
          ..write('bioloadScore: $bioloadScore, ')
          ..write('careDifficulty: $careDifficulty, ')
          ..write('diet: $diet, ')
          ..write('invertebrateSafe: $invertebrateSafe, ')
          ..write('plantSafe: $plantSafe, ')
          ..write('compatibilityNotesPl: $compatibilityNotesPl, ')
          ..write('finNipper: $finNipper, ')
          ..write('longFinned: $longFinned, ')
          ..write('medicationSensitive: $medicationSensitive, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$FishSpeciesInsertable implements Insertable<FishSpecies> {
  FishSpecies _object;
  _$FishSpeciesInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return FishSpeciesTableCompanion(
      id: Value(_object.id),
      polishName: Value(_object.polishName),
      scientificName: Value(_object.scientificName),
      category: Value(_object.category),
      waterType: Value(_object.waterType),
      minTankLiters: Value(_object.minTankLiters),
      tempMinC: Value(_object.tempMinC),
      tempMaxC: Value(_object.tempMaxC),
      phMin: Value(_object.phMin),
      phMax: Value(_object.phMax),
      ghMin: Value(_object.ghMin),
      ghMax: Value(_object.ghMax),
      temperament: Value(_object.temperament),
      swimmingZone: Value(_object.swimmingZone),
      minSchoolSize: Value(_object.minSchoolSize),
      maxLengthCm: Value(_object.maxLengthCm),
      bioloadScore: Value(_object.bioloadScore),
      careDifficulty: Value(_object.careDifficulty),
      diet: Value(_object.diet),
      invertebrateSafe: Value(_object.invertebrateSafe),
      plantSafe: Value(_object.plantSafe),
      compatibilityNotesPl: Value(_object.compatibilityNotesPl),
      finNipper: Value(_object.finNipper),
      longFinned: Value(_object.longFinned),
      medicationSensitive: Value(_object.medicationSensitive),
    ).toColumns(false);
  }
}

extension FishSpeciesToInsertable on FishSpecies {
  _$FishSpeciesInsertable toInsertable() {
    return _$FishSpeciesInsertable(this);
  }
}

class $TankInhabitantsTable extends TankInhabitants
    with TableInfo<$TankInhabitantsTable, TankInhabitant> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TankInhabitantsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aquariumIdMeta = const VerificationMeta(
    'aquariumId',
  );
  @override
  late final GeneratedColumn<String> aquariumId = GeneratedColumn<String>(
    'aquarium_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES aquariums (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _speciesIdMeta = const VerificationMeta(
    'speciesId',
  );
  @override
  late final GeneratedColumn<String> speciesId = GeneratedColumn<String>(
    'species_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DiscoverySource, String>
  discoverySource =
      GeneratedColumn<String>(
        'discovery_source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DiscoverySource>(
        $TankInhabitantsTable.$converterdiscoverySource,
      );
  static const VerificationMeta _detectionConfidenceMeta =
      const VerificationMeta('detectionConfidence');
  @override
  late final GeneratedColumn<double> detectionConfidence =
      GeneratedColumn<double>(
        'detection_confidence',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  @override
  late final GeneratedColumnWithTypeConverter<HealthState, String> healthState =
      GeneratedColumn<String>(
        'health_state',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<HealthState>($TankInhabitantsTable.$converterhealthState);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    aquariumId,
    speciesId,
    quantity,
    addedAt,
    discoverySource,
    detectionConfidence,
    healthState,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tank_inhabitants';
  @override
  VerificationContext validateIntegrity(
    Insertable<TankInhabitant> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('aquarium_id')) {
      context.handle(
        _aquariumIdMeta,
        aquariumId.isAcceptableOrUnknown(data['aquarium_id']!, _aquariumIdMeta),
      );
    } else if (isInserting) {
      context.missing(_aquariumIdMeta);
    }
    if (data.containsKey('species_id')) {
      context.handle(
        _speciesIdMeta,
        speciesId.isAcceptableOrUnknown(data['species_id']!, _speciesIdMeta),
      );
    } else if (isInserting) {
      context.missing(_speciesIdMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    if (data.containsKey('detection_confidence')) {
      context.handle(
        _detectionConfidenceMeta,
        detectionConfidence.isAcceptableOrUnknown(
          data['detection_confidence']!,
          _detectionConfidenceMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TankInhabitant map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TankInhabitant(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      aquariumId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aquarium_id'],
      )!,
      speciesId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_id'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
      discoverySource: $TankInhabitantsTable.$converterdiscoverySource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}discovery_source'],
        )!,
      ),
      detectionConfidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}detection_confidence'],
      ),
      healthState: $TankInhabitantsTable.$converterhealthState.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}health_state'],
        )!,
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $TankInhabitantsTable createAlias(String alias) {
    return $TankInhabitantsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<DiscoverySource, String, String>
  $converterdiscoverySource = const EnumNameConverter<DiscoverySource>(
    DiscoverySource.values,
  );
  static JsonTypeConverter2<HealthState, String, String> $converterhealthState =
      const EnumNameConverter<HealthState>(HealthState.values);
}

class TankInhabitantsCompanion extends UpdateCompanion<TankInhabitant> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<String> speciesId;
  final Value<int> quantity;
  final Value<DateTime> addedAt;
  final Value<DiscoverySource> discoverySource;
  final Value<double?> detectionConfidence;
  final Value<HealthState> healthState;
  final Value<String> notes;
  final Value<int> rowid;
  const TankInhabitantsCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.discoverySource = const Value.absent(),
    this.detectionConfidence = const Value.absent(),
    this.healthState = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TankInhabitantsCompanion.insert({
    required String id,
    required String aquariumId,
    required String speciesId,
    required int quantity,
    required DateTime addedAt,
    required DiscoverySource discoverySource,
    this.detectionConfidence = const Value.absent(),
    required HealthState healthState,
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       speciesId = Value(speciesId),
       quantity = Value(quantity),
       addedAt = Value(addedAt),
       discoverySource = Value(discoverySource),
       healthState = Value(healthState);
  static Insertable<TankInhabitant> custom({
    Expression<String>? id,
    Expression<String>? aquariumId,
    Expression<String>? speciesId,
    Expression<int>? quantity,
    Expression<DateTime>? addedAt,
    Expression<String>? discoverySource,
    Expression<double>? detectionConfidence,
    Expression<String>? healthState,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (aquariumId != null) 'aquarium_id': aquariumId,
      if (speciesId != null) 'species_id': speciesId,
      if (quantity != null) 'quantity': quantity,
      if (addedAt != null) 'added_at': addedAt,
      if (discoverySource != null) 'discovery_source': discoverySource,
      if (detectionConfidence != null)
        'detection_confidence': detectionConfidence,
      if (healthState != null) 'health_state': healthState,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TankInhabitantsCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<String>? speciesId,
    Value<int>? quantity,
    Value<DateTime>? addedAt,
    Value<DiscoverySource>? discoverySource,
    Value<double?>? detectionConfidence,
    Value<HealthState>? healthState,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return TankInhabitantsCompanion(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      speciesId: speciesId ?? this.speciesId,
      quantity: quantity ?? this.quantity,
      addedAt: addedAt ?? this.addedAt,
      discoverySource: discoverySource ?? this.discoverySource,
      detectionConfidence: detectionConfidence ?? this.detectionConfidence,
      healthState: healthState ?? this.healthState,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (aquariumId.present) {
      map['aquarium_id'] = Variable<String>(aquariumId.value);
    }
    if (speciesId.present) {
      map['species_id'] = Variable<String>(speciesId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (discoverySource.present) {
      map['discovery_source'] = Variable<String>(
        $TankInhabitantsTable.$converterdiscoverySource.toSql(
          discoverySource.value,
        ),
      );
    }
    if (detectionConfidence.present) {
      map['detection_confidence'] = Variable<double>(detectionConfidence.value);
    }
    if (healthState.present) {
      map['health_state'] = Variable<String>(
        $TankInhabitantsTable.$converterhealthState.toSql(healthState.value),
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TankInhabitantsCompanion(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('speciesId: $speciesId, ')
          ..write('quantity: $quantity, ')
          ..write('addedAt: $addedAt, ')
          ..write('discoverySource: $discoverySource, ')
          ..write('detectionConfidence: $detectionConfidence, ')
          ..write('healthState: $healthState, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$TankInhabitantInsertable implements Insertable<TankInhabitant> {
  TankInhabitant _object;
  _$TankInhabitantInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return TankInhabitantsCompanion(
      id: Value(_object.id),
      aquariumId: Value(_object.aquariumId),
      speciesId: Value(_object.speciesId),
      quantity: Value(_object.quantity),
      addedAt: Value(_object.addedAt),
      discoverySource: Value(_object.discoverySource),
      detectionConfidence: Value(_object.detectionConfidence),
      healthState: Value(_object.healthState),
      notes: Value(_object.notes),
    ).toColumns(false);
  }
}

extension TankInhabitantToInsertable on TankInhabitant {
  _$TankInhabitantInsertable toInsertable() {
    return _$TankInhabitantInsertable(this);
  }
}

class $WaterReadingsTable extends WaterReadings
    with TableInfo<$WaterReadingsTable, WaterReading> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WaterReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aquariumIdMeta = const VerificationMeta(
    'aquariumId',
  );
  @override
  late final GeneratedColumn<String> aquariumId = GeneratedColumn<String>(
    'aquarium_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES aquariums (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ReadingSource, String> source =
      GeneratedColumn<String>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ReadingSource>($WaterReadingsTable.$convertersource);
  static const VerificationMeta _tempCMeta = const VerificationMeta('tempC');
  @override
  late final GeneratedColumn<double> tempC = GeneratedColumn<double>(
    'temp_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phMeta = const VerificationMeta('ph');
  @override
  late final GeneratedColumn<double> ph = GeneratedColumn<double>(
    'ph',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nh3MgLMeta = const VerificationMeta('nh3MgL');
  @override
  late final GeneratedColumn<double> nh3MgL = GeneratedColumn<double>(
    'nh3_mg_l',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _no2MgLMeta = const VerificationMeta('no2MgL');
  @override
  late final GeneratedColumn<double> no2MgL = GeneratedColumn<double>(
    'no2_mg_l',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _no3MgLMeta = const VerificationMeta('no3MgL');
  @override
  late final GeneratedColumn<double> no3MgL = GeneratedColumn<double>(
    'no3_mg_l',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ghDghMeta = const VerificationMeta('ghDgh');
  @override
  late final GeneratedColumn<double> ghDgh = GeneratedColumn<double>(
    'gh_dgh',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _khDkhMeta = const VerificationMeta('khDkh');
  @override
  late final GeneratedColumn<double> khDkh = GeneratedColumn<double>(
    'kh_dkh',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tdsPpmMeta = const VerificationMeta('tdsPpm');
  @override
  late final GeneratedColumn<double> tdsPpm = GeneratedColumn<double>(
    'tds_ppm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _salinityPptMeta = const VerificationMeta(
    'salinityPpt',
  );
  @override
  late final GeneratedColumn<double> salinityPpt = GeneratedColumn<double>(
    'salinity_ppt',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dissolvedO2MgLMeta = const VerificationMeta(
    'dissolvedO2MgL',
  );
  @override
  late final GeneratedColumn<double> dissolvedO2MgL = GeneratedColumn<double>(
    'dissolved_o2_mg_l',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _co2PpmMeta = const VerificationMeta('co2Ppm');
  @override
  late final GeneratedColumn<double> co2Ppm = GeneratedColumn<double>(
    'co2_ppm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    aquariumId,
    recordedAt,
    source,
    tempC,
    ph,
    nh3MgL,
    no2MgL,
    no3MgL,
    ghDgh,
    khDkh,
    tdsPpm,
    salinityPpt,
    dissolvedO2MgL,
    co2Ppm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'water_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<WaterReading> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('aquarium_id')) {
      context.handle(
        _aquariumIdMeta,
        aquariumId.isAcceptableOrUnknown(data['aquarium_id']!, _aquariumIdMeta),
      );
    } else if (isInserting) {
      context.missing(_aquariumIdMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('temp_c')) {
      context.handle(
        _tempCMeta,
        tempC.isAcceptableOrUnknown(data['temp_c']!, _tempCMeta),
      );
    }
    if (data.containsKey('ph')) {
      context.handle(_phMeta, ph.isAcceptableOrUnknown(data['ph']!, _phMeta));
    }
    if (data.containsKey('nh3_mg_l')) {
      context.handle(
        _nh3MgLMeta,
        nh3MgL.isAcceptableOrUnknown(data['nh3_mg_l']!, _nh3MgLMeta),
      );
    }
    if (data.containsKey('no2_mg_l')) {
      context.handle(
        _no2MgLMeta,
        no2MgL.isAcceptableOrUnknown(data['no2_mg_l']!, _no2MgLMeta),
      );
    }
    if (data.containsKey('no3_mg_l')) {
      context.handle(
        _no3MgLMeta,
        no3MgL.isAcceptableOrUnknown(data['no3_mg_l']!, _no3MgLMeta),
      );
    }
    if (data.containsKey('gh_dgh')) {
      context.handle(
        _ghDghMeta,
        ghDgh.isAcceptableOrUnknown(data['gh_dgh']!, _ghDghMeta),
      );
    }
    if (data.containsKey('kh_dkh')) {
      context.handle(
        _khDkhMeta,
        khDkh.isAcceptableOrUnknown(data['kh_dkh']!, _khDkhMeta),
      );
    }
    if (data.containsKey('tds_ppm')) {
      context.handle(
        _tdsPpmMeta,
        tdsPpm.isAcceptableOrUnknown(data['tds_ppm']!, _tdsPpmMeta),
      );
    }
    if (data.containsKey('salinity_ppt')) {
      context.handle(
        _salinityPptMeta,
        salinityPpt.isAcceptableOrUnknown(
          data['salinity_ppt']!,
          _salinityPptMeta,
        ),
      );
    }
    if (data.containsKey('dissolved_o2_mg_l')) {
      context.handle(
        _dissolvedO2MgLMeta,
        dissolvedO2MgL.isAcceptableOrUnknown(
          data['dissolved_o2_mg_l']!,
          _dissolvedO2MgLMeta,
        ),
      );
    }
    if (data.containsKey('co2_ppm')) {
      context.handle(
        _co2PpmMeta,
        co2Ppm.isAcceptableOrUnknown(data['co2_ppm']!, _co2PpmMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WaterReading map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaterReading(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      aquariumId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aquarium_id'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
      source: $WaterReadingsTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source'],
        )!,
      ),
      tempC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temp_c'],
      ),
      ph: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ph'],
      ),
      nh3MgL: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nh3_mg_l'],
      ),
      no2MgL: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}no2_mg_l'],
      ),
      no3MgL: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}no3_mg_l'],
      ),
      ghDgh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gh_dgh'],
      ),
      khDkh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kh_dkh'],
      ),
      tdsPpm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tds_ppm'],
      ),
      salinityPpt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}salinity_ppt'],
      ),
      dissolvedO2MgL: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dissolved_o2_mg_l'],
      ),
      co2Ppm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}co2_ppm'],
      ),
    );
  }

  @override
  $WaterReadingsTable createAlias(String alias) {
    return $WaterReadingsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ReadingSource, String, String> $convertersource =
      const EnumNameConverter<ReadingSource>(ReadingSource.values);
}

class WaterReadingsCompanion extends UpdateCompanion<WaterReading> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<DateTime> recordedAt;
  final Value<ReadingSource> source;
  final Value<double?> tempC;
  final Value<double?> ph;
  final Value<double?> nh3MgL;
  final Value<double?> no2MgL;
  final Value<double?> no3MgL;
  final Value<double?> ghDgh;
  final Value<double?> khDkh;
  final Value<double?> tdsPpm;
  final Value<double?> salinityPpt;
  final Value<double?> dissolvedO2MgL;
  final Value<double?> co2Ppm;
  final Value<int> rowid;
  const WaterReadingsCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.tempC = const Value.absent(),
    this.ph = const Value.absent(),
    this.nh3MgL = const Value.absent(),
    this.no2MgL = const Value.absent(),
    this.no3MgL = const Value.absent(),
    this.ghDgh = const Value.absent(),
    this.khDkh = const Value.absent(),
    this.tdsPpm = const Value.absent(),
    this.salinityPpt = const Value.absent(),
    this.dissolvedO2MgL = const Value.absent(),
    this.co2Ppm = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WaterReadingsCompanion.insert({
    required String id,
    required String aquariumId,
    required DateTime recordedAt,
    required ReadingSource source,
    this.tempC = const Value.absent(),
    this.ph = const Value.absent(),
    this.nh3MgL = const Value.absent(),
    this.no2MgL = const Value.absent(),
    this.no3MgL = const Value.absent(),
    this.ghDgh = const Value.absent(),
    this.khDkh = const Value.absent(),
    this.tdsPpm = const Value.absent(),
    this.salinityPpt = const Value.absent(),
    this.dissolvedO2MgL = const Value.absent(),
    this.co2Ppm = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       recordedAt = Value(recordedAt),
       source = Value(source);
  static Insertable<WaterReading> custom({
    Expression<String>? id,
    Expression<String>? aquariumId,
    Expression<DateTime>? recordedAt,
    Expression<String>? source,
    Expression<double>? tempC,
    Expression<double>? ph,
    Expression<double>? nh3MgL,
    Expression<double>? no2MgL,
    Expression<double>? no3MgL,
    Expression<double>? ghDgh,
    Expression<double>? khDkh,
    Expression<double>? tdsPpm,
    Expression<double>? salinityPpt,
    Expression<double>? dissolvedO2MgL,
    Expression<double>? co2Ppm,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (aquariumId != null) 'aquarium_id': aquariumId,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (source != null) 'source': source,
      if (tempC != null) 'temp_c': tempC,
      if (ph != null) 'ph': ph,
      if (nh3MgL != null) 'nh3_mg_l': nh3MgL,
      if (no2MgL != null) 'no2_mg_l': no2MgL,
      if (no3MgL != null) 'no3_mg_l': no3MgL,
      if (ghDgh != null) 'gh_dgh': ghDgh,
      if (khDkh != null) 'kh_dkh': khDkh,
      if (tdsPpm != null) 'tds_ppm': tdsPpm,
      if (salinityPpt != null) 'salinity_ppt': salinityPpt,
      if (dissolvedO2MgL != null) 'dissolved_o2_mg_l': dissolvedO2MgL,
      if (co2Ppm != null) 'co2_ppm': co2Ppm,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WaterReadingsCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<DateTime>? recordedAt,
    Value<ReadingSource>? source,
    Value<double?>? tempC,
    Value<double?>? ph,
    Value<double?>? nh3MgL,
    Value<double?>? no2MgL,
    Value<double?>? no3MgL,
    Value<double?>? ghDgh,
    Value<double?>? khDkh,
    Value<double?>? tdsPpm,
    Value<double?>? salinityPpt,
    Value<double?>? dissolvedO2MgL,
    Value<double?>? co2Ppm,
    Value<int>? rowid,
  }) {
    return WaterReadingsCompanion(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      recordedAt: recordedAt ?? this.recordedAt,
      source: source ?? this.source,
      tempC: tempC ?? this.tempC,
      ph: ph ?? this.ph,
      nh3MgL: nh3MgL ?? this.nh3MgL,
      no2MgL: no2MgL ?? this.no2MgL,
      no3MgL: no3MgL ?? this.no3MgL,
      ghDgh: ghDgh ?? this.ghDgh,
      khDkh: khDkh ?? this.khDkh,
      tdsPpm: tdsPpm ?? this.tdsPpm,
      salinityPpt: salinityPpt ?? this.salinityPpt,
      dissolvedO2MgL: dissolvedO2MgL ?? this.dissolvedO2MgL,
      co2Ppm: co2Ppm ?? this.co2Ppm,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (aquariumId.present) {
      map['aquarium_id'] = Variable<String>(aquariumId.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(
        $WaterReadingsTable.$convertersource.toSql(source.value),
      );
    }
    if (tempC.present) {
      map['temp_c'] = Variable<double>(tempC.value);
    }
    if (ph.present) {
      map['ph'] = Variable<double>(ph.value);
    }
    if (nh3MgL.present) {
      map['nh3_mg_l'] = Variable<double>(nh3MgL.value);
    }
    if (no2MgL.present) {
      map['no2_mg_l'] = Variable<double>(no2MgL.value);
    }
    if (no3MgL.present) {
      map['no3_mg_l'] = Variable<double>(no3MgL.value);
    }
    if (ghDgh.present) {
      map['gh_dgh'] = Variable<double>(ghDgh.value);
    }
    if (khDkh.present) {
      map['kh_dkh'] = Variable<double>(khDkh.value);
    }
    if (tdsPpm.present) {
      map['tds_ppm'] = Variable<double>(tdsPpm.value);
    }
    if (salinityPpt.present) {
      map['salinity_ppt'] = Variable<double>(salinityPpt.value);
    }
    if (dissolvedO2MgL.present) {
      map['dissolved_o2_mg_l'] = Variable<double>(dissolvedO2MgL.value);
    }
    if (co2Ppm.present) {
      map['co2_ppm'] = Variable<double>(co2Ppm.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WaterReadingsCompanion(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('source: $source, ')
          ..write('tempC: $tempC, ')
          ..write('ph: $ph, ')
          ..write('nh3MgL: $nh3MgL, ')
          ..write('no2MgL: $no2MgL, ')
          ..write('no3MgL: $no3MgL, ')
          ..write('ghDgh: $ghDgh, ')
          ..write('khDkh: $khDkh, ')
          ..write('tdsPpm: $tdsPpm, ')
          ..write('salinityPpt: $salinityPpt, ')
          ..write('dissolvedO2MgL: $dissolvedO2MgL, ')
          ..write('co2Ppm: $co2Ppm, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$WaterReadingInsertable implements Insertable<WaterReading> {
  WaterReading _object;
  _$WaterReadingInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return WaterReadingsCompanion(
      id: Value(_object.id),
      aquariumId: Value(_object.aquariumId),
      recordedAt: Value(_object.recordedAt),
      source: Value(_object.source),
      tempC: Value(_object.tempC),
      ph: Value(_object.ph),
      nh3MgL: Value(_object.nh3MgL),
      no2MgL: Value(_object.no2MgL),
      no3MgL: Value(_object.no3MgL),
      ghDgh: Value(_object.ghDgh),
      khDkh: Value(_object.khDkh),
      tdsPpm: Value(_object.tdsPpm),
      salinityPpt: Value(_object.salinityPpt),
      dissolvedO2MgL: Value(_object.dissolvedO2MgL),
      co2Ppm: Value(_object.co2Ppm),
    ).toColumns(false);
  }
}

extension WaterReadingToInsertable on WaterReading {
  _$WaterReadingInsertable toInsertable() {
    return _$WaterReadingInsertable(this);
  }
}

class $VideoEventLogsTable extends VideoEventLogs
    with TableInfo<$VideoEventLogsTable, VideoEventLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VideoEventLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aquariumIdMeta = const VerificationMeta(
    'aquariumId',
  );
  @override
  late final GeneratedColumn<String> aquariumId = GeneratedColumn<String>(
    'aquarium_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES aquariums (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<VideoEventType, String>
  eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<VideoEventType>($VideoEventLogsTable.$convertereventType);
  @override
  late final GeneratedColumnWithTypeConverter<Severity, String> severity =
      GeneratedColumn<String>(
        'severity',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Severity>($VideoEventLogsTable.$converterseverity);
  static const VerificationMeta _titlePlMeta = const VerificationMeta(
    'titlePl',
  );
  @override
  late final GeneratedColumn<String> titlePl = GeneratedColumn<String>(
    'title_pl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryPlMeta = const VerificationMeta(
    'summaryPl',
  );
  @override
  late final GeneratedColumn<String> summaryPl = GeneratedColumn<String>(
    'summary_pl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _snapshotRefMeta = const VerificationMeta(
    'snapshotRef',
  );
  @override
  late final GeneratedColumn<String> snapshotRef = GeneratedColumn<String>(
    'snapshot_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _detectionsJsonMeta = const VerificationMeta(
    'detectionsJson',
  );
  @override
  late final GeneratedColumn<String> detectionsJson = GeneratedColumn<String>(
    'detections_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isReviewedMeta = const VerificationMeta(
    'isReviewed',
  );
  @override
  late final GeneratedColumn<bool> isReviewed = GeneratedColumn<bool>(
    'is_reviewed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_reviewed" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DiseaseFlag?, String>
  diseaseFlag = GeneratedColumn<String>(
    'disease_flag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<DiseaseFlag?>($VideoEventLogsTable.$converterdiseaseFlagn);
  @override
  late final GeneratedColumnWithTypeConverter<DiseaseStatus?, String>
  diseaseStatus =
      GeneratedColumn<String>(
        'disease_status',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DiseaseStatus?>(
        $VideoEventLogsTable.$converterdiseaseStatusn,
      );
  static const VerificationMeta _speciesIdMeta = const VerificationMeta(
    'speciesId',
  );
  @override
  late final GeneratedColumn<String> speciesId = GeneratedColumn<String>(
    'species_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    aquariumId,
    timestamp,
    eventType,
    severity,
    titlePl,
    summaryPl,
    confidence,
    snapshotRef,
    detectionsJson,
    isReviewed,
    diseaseFlag,
    diseaseStatus,
    speciesId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'video_event_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<VideoEventLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('aquarium_id')) {
      context.handle(
        _aquariumIdMeta,
        aquariumId.isAcceptableOrUnknown(data['aquarium_id']!, _aquariumIdMeta),
      );
    } else if (isInserting) {
      context.missing(_aquariumIdMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('title_pl')) {
      context.handle(
        _titlePlMeta,
        titlePl.isAcceptableOrUnknown(data['title_pl']!, _titlePlMeta),
      );
    } else if (isInserting) {
      context.missing(_titlePlMeta);
    }
    if (data.containsKey('summary_pl')) {
      context.handle(
        _summaryPlMeta,
        summaryPl.isAcceptableOrUnknown(data['summary_pl']!, _summaryPlMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryPlMeta);
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    } else if (isInserting) {
      context.missing(_confidenceMeta);
    }
    if (data.containsKey('snapshot_ref')) {
      context.handle(
        _snapshotRefMeta,
        snapshotRef.isAcceptableOrUnknown(
          data['snapshot_ref']!,
          _snapshotRefMeta,
        ),
      );
    }
    if (data.containsKey('detections_json')) {
      context.handle(
        _detectionsJsonMeta,
        detectionsJson.isAcceptableOrUnknown(
          data['detections_json']!,
          _detectionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('is_reviewed')) {
      context.handle(
        _isReviewedMeta,
        isReviewed.isAcceptableOrUnknown(data['is_reviewed']!, _isReviewedMeta),
      );
    } else if (isInserting) {
      context.missing(_isReviewedMeta);
    }
    if (data.containsKey('species_id')) {
      context.handle(
        _speciesIdMeta,
        speciesId.isAcceptableOrUnknown(data['species_id']!, _speciesIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VideoEventLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VideoEventLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      aquariumId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aquarium_id'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      eventType: $VideoEventLogsTable.$convertereventType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}event_type'],
        )!,
      ),
      severity: $VideoEventLogsTable.$converterseverity.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}severity'],
        )!,
      ),
      titlePl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_pl'],
      )!,
      summaryPl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary_pl'],
      )!,
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      )!,
      snapshotRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_ref'],
      ),
      detectionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detections_json'],
      ),
      isReviewed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_reviewed'],
      )!,
      diseaseFlag: $VideoEventLogsTable.$converterdiseaseFlagn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}disease_flag'],
        ),
      ),
      diseaseStatus: $VideoEventLogsTable.$converterdiseaseStatusn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}disease_status'],
        ),
      ),
      speciesId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_id'],
      ),
    );
  }

  @override
  $VideoEventLogsTable createAlias(String alias) {
    return $VideoEventLogsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<VideoEventType, String, String>
  $convertereventType = const EnumNameConverter<VideoEventType>(
    VideoEventType.values,
  );
  static JsonTypeConverter2<Severity, String, String> $converterseverity =
      const EnumNameConverter<Severity>(Severity.values);
  static JsonTypeConverter2<DiseaseFlag, String, String> $converterdiseaseFlag =
      const EnumNameConverter<DiseaseFlag>(DiseaseFlag.values);
  static JsonTypeConverter2<DiseaseFlag?, String?, String?>
  $converterdiseaseFlagn = JsonTypeConverter2.asNullable($converterdiseaseFlag);
  static JsonTypeConverter2<DiseaseStatus, String, String>
  $converterdiseaseStatus = const EnumNameConverter<DiseaseStatus>(
    DiseaseStatus.values,
  );
  static JsonTypeConverter2<DiseaseStatus?, String?, String?>
  $converterdiseaseStatusn = JsonTypeConverter2.asNullable(
    $converterdiseaseStatus,
  );
}

class VideoEventLogsCompanion extends UpdateCompanion<VideoEventLog> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<DateTime> timestamp;
  final Value<VideoEventType> eventType;
  final Value<Severity> severity;
  final Value<String> titlePl;
  final Value<String> summaryPl;
  final Value<double> confidence;
  final Value<String?> snapshotRef;
  final Value<String?> detectionsJson;
  final Value<bool> isReviewed;
  final Value<DiseaseFlag?> diseaseFlag;
  final Value<DiseaseStatus?> diseaseStatus;
  final Value<String?> speciesId;
  final Value<int> rowid;
  const VideoEventLogsCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.eventType = const Value.absent(),
    this.severity = const Value.absent(),
    this.titlePl = const Value.absent(),
    this.summaryPl = const Value.absent(),
    this.confidence = const Value.absent(),
    this.snapshotRef = const Value.absent(),
    this.detectionsJson = const Value.absent(),
    this.isReviewed = const Value.absent(),
    this.diseaseFlag = const Value.absent(),
    this.diseaseStatus = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VideoEventLogsCompanion.insert({
    required String id,
    required String aquariumId,
    required DateTime timestamp,
    required VideoEventType eventType,
    required Severity severity,
    required String titlePl,
    required String summaryPl,
    required double confidence,
    this.snapshotRef = const Value.absent(),
    this.detectionsJson = const Value.absent(),
    required bool isReviewed,
    this.diseaseFlag = const Value.absent(),
    this.diseaseStatus = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       timestamp = Value(timestamp),
       eventType = Value(eventType),
       severity = Value(severity),
       titlePl = Value(titlePl),
       summaryPl = Value(summaryPl),
       confidence = Value(confidence),
       isReviewed = Value(isReviewed);
  static Insertable<VideoEventLog> custom({
    Expression<String>? id,
    Expression<String>? aquariumId,
    Expression<DateTime>? timestamp,
    Expression<String>? eventType,
    Expression<String>? severity,
    Expression<String>? titlePl,
    Expression<String>? summaryPl,
    Expression<double>? confidence,
    Expression<String>? snapshotRef,
    Expression<String>? detectionsJson,
    Expression<bool>? isReviewed,
    Expression<String>? diseaseFlag,
    Expression<String>? diseaseStatus,
    Expression<String>? speciesId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (aquariumId != null) 'aquarium_id': aquariumId,
      if (timestamp != null) 'timestamp': timestamp,
      if (eventType != null) 'event_type': eventType,
      if (severity != null) 'severity': severity,
      if (titlePl != null) 'title_pl': titlePl,
      if (summaryPl != null) 'summary_pl': summaryPl,
      if (confidence != null) 'confidence': confidence,
      if (snapshotRef != null) 'snapshot_ref': snapshotRef,
      if (detectionsJson != null) 'detections_json': detectionsJson,
      if (isReviewed != null) 'is_reviewed': isReviewed,
      if (diseaseFlag != null) 'disease_flag': diseaseFlag,
      if (diseaseStatus != null) 'disease_status': diseaseStatus,
      if (speciesId != null) 'species_id': speciesId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VideoEventLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<DateTime>? timestamp,
    Value<VideoEventType>? eventType,
    Value<Severity>? severity,
    Value<String>? titlePl,
    Value<String>? summaryPl,
    Value<double>? confidence,
    Value<String?>? snapshotRef,
    Value<String?>? detectionsJson,
    Value<bool>? isReviewed,
    Value<DiseaseFlag?>? diseaseFlag,
    Value<DiseaseStatus?>? diseaseStatus,
    Value<String?>? speciesId,
    Value<int>? rowid,
  }) {
    return VideoEventLogsCompanion(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      timestamp: timestamp ?? this.timestamp,
      eventType: eventType ?? this.eventType,
      severity: severity ?? this.severity,
      titlePl: titlePl ?? this.titlePl,
      summaryPl: summaryPl ?? this.summaryPl,
      confidence: confidence ?? this.confidence,
      snapshotRef: snapshotRef ?? this.snapshotRef,
      detectionsJson: detectionsJson ?? this.detectionsJson,
      isReviewed: isReviewed ?? this.isReviewed,
      diseaseFlag: diseaseFlag ?? this.diseaseFlag,
      diseaseStatus: diseaseStatus ?? this.diseaseStatus,
      speciesId: speciesId ?? this.speciesId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (aquariumId.present) {
      map['aquarium_id'] = Variable<String>(aquariumId.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(
        $VideoEventLogsTable.$convertereventType.toSql(eventType.value),
      );
    }
    if (severity.present) {
      map['severity'] = Variable<String>(
        $VideoEventLogsTable.$converterseverity.toSql(severity.value),
      );
    }
    if (titlePl.present) {
      map['title_pl'] = Variable<String>(titlePl.value);
    }
    if (summaryPl.present) {
      map['summary_pl'] = Variable<String>(summaryPl.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (snapshotRef.present) {
      map['snapshot_ref'] = Variable<String>(snapshotRef.value);
    }
    if (detectionsJson.present) {
      map['detections_json'] = Variable<String>(detectionsJson.value);
    }
    if (isReviewed.present) {
      map['is_reviewed'] = Variable<bool>(isReviewed.value);
    }
    if (diseaseFlag.present) {
      map['disease_flag'] = Variable<String>(
        $VideoEventLogsTable.$converterdiseaseFlagn.toSql(diseaseFlag.value),
      );
    }
    if (diseaseStatus.present) {
      map['disease_status'] = Variable<String>(
        $VideoEventLogsTable.$converterdiseaseStatusn.toSql(
          diseaseStatus.value,
        ),
      );
    }
    if (speciesId.present) {
      map['species_id'] = Variable<String>(speciesId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VideoEventLogsCompanion(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('timestamp: $timestamp, ')
          ..write('eventType: $eventType, ')
          ..write('severity: $severity, ')
          ..write('titlePl: $titlePl, ')
          ..write('summaryPl: $summaryPl, ')
          ..write('confidence: $confidence, ')
          ..write('snapshotRef: $snapshotRef, ')
          ..write('detectionsJson: $detectionsJson, ')
          ..write('isReviewed: $isReviewed, ')
          ..write('diseaseFlag: $diseaseFlag, ')
          ..write('diseaseStatus: $diseaseStatus, ')
          ..write('speciesId: $speciesId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$VideoEventLogInsertable implements Insertable<VideoEventLog> {
  VideoEventLog _object;
  _$VideoEventLogInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return VideoEventLogsCompanion(
      id: Value(_object.id),
      aquariumId: Value(_object.aquariumId),
      timestamp: Value(_object.timestamp),
      eventType: Value(_object.eventType),
      severity: Value(_object.severity),
      titlePl: Value(_object.titlePl),
      summaryPl: Value(_object.summaryPl),
      confidence: Value(_object.confidence),
      snapshotRef: Value(_object.snapshotRef),
      detectionsJson: Value(_object.detectionsJson),
      isReviewed: Value(_object.isReviewed),
      diseaseFlag: Value(_object.diseaseFlag),
      diseaseStatus: Value(_object.diseaseStatus),
      speciesId: Value(_object.speciesId),
    ).toColumns(false);
  }
}

extension VideoEventLogToInsertable on VideoEventLog {
  _$VideoEventLogInsertable toInsertable() {
    return _$VideoEventLogInsertable(this);
  }
}

class $BehaviorSnapshotsTable extends BehaviorSnapshots
    with TableInfo<$BehaviorSnapshotsTable, BehaviorSnapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BehaviorSnapshotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aquariumIdMeta = const VerificationMeta(
    'aquariumId',
  );
  @override
  late final GeneratedColumn<String> aquariumId = GeneratedColumn<String>(
    'aquarium_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES aquariums (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activityIndexMeta = const VerificationMeta(
    'activityIndex',
  );
  @override
  late final GeneratedColumn<double> activityIndex = GeneratedColumn<double>(
    'activity_index',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baselineActivityIndexMeta =
      const VerificationMeta('baselineActivityIndex');
  @override
  late final GeneratedColumn<double> baselineActivityIndex =
      GeneratedColumn<double>(
        'baseline_activity_index',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _surfaceTimePctMeta = const VerificationMeta(
    'surfaceTimePct',
  );
  @override
  late final GeneratedColumn<double> surfaceTimePct = GeneratedColumn<double>(
    'surface_time_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hidingTimePctMeta = const VerificationMeta(
    'hidingTimePct',
  );
  @override
  late final GeneratedColumn<double> hidingTimePct = GeneratedColumn<double>(
    'hiding_time_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aggressionEventsCountMeta =
      const VerificationMeta('aggressionEventsCount');
  @override
  late final GeneratedColumn<int> aggressionEventsCount = GeneratedColumn<int>(
    'aggression_events_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _flashingEventsCountMeta =
      const VerificationMeta('flashingEventsCount');
  @override
  late final GeneratedColumn<int> flashingEventsCount = GeneratedColumn<int>(
    'flashing_events_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _schoolingCohesionMeta = const VerificationMeta(
    'schoolingCohesion',
  );
  @override
  late final GeneratedColumn<double> schoolingCohesion =
      GeneratedColumn<double>(
        'schooling_cohesion',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _anomalyScoreMeta = const VerificationMeta(
    'anomalyScore',
  );
  @override
  late final GeneratedColumn<double> anomalyScore = GeneratedColumn<double>(
    'anomaly_score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    aquariumId,
    timestamp,
    activityIndex,
    baselineActivityIndex,
    surfaceTimePct,
    hidingTimePct,
    aggressionEventsCount,
    flashingEventsCount,
    schoolingCohesion,
    anomalyScore,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'behavior_snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<BehaviorSnapshot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('aquarium_id')) {
      context.handle(
        _aquariumIdMeta,
        aquariumId.isAcceptableOrUnknown(data['aquarium_id']!, _aquariumIdMeta),
      );
    } else if (isInserting) {
      context.missing(_aquariumIdMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('activity_index')) {
      context.handle(
        _activityIndexMeta,
        activityIndex.isAcceptableOrUnknown(
          data['activity_index']!,
          _activityIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activityIndexMeta);
    }
    if (data.containsKey('baseline_activity_index')) {
      context.handle(
        _baselineActivityIndexMeta,
        baselineActivityIndex.isAcceptableOrUnknown(
          data['baseline_activity_index']!,
          _baselineActivityIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baselineActivityIndexMeta);
    }
    if (data.containsKey('surface_time_pct')) {
      context.handle(
        _surfaceTimePctMeta,
        surfaceTimePct.isAcceptableOrUnknown(
          data['surface_time_pct']!,
          _surfaceTimePctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_surfaceTimePctMeta);
    }
    if (data.containsKey('hiding_time_pct')) {
      context.handle(
        _hidingTimePctMeta,
        hidingTimePct.isAcceptableOrUnknown(
          data['hiding_time_pct']!,
          _hidingTimePctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hidingTimePctMeta);
    }
    if (data.containsKey('aggression_events_count')) {
      context.handle(
        _aggressionEventsCountMeta,
        aggressionEventsCount.isAcceptableOrUnknown(
          data['aggression_events_count']!,
          _aggressionEventsCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_aggressionEventsCountMeta);
    }
    if (data.containsKey('flashing_events_count')) {
      context.handle(
        _flashingEventsCountMeta,
        flashingEventsCount.isAcceptableOrUnknown(
          data['flashing_events_count']!,
          _flashingEventsCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_flashingEventsCountMeta);
    }
    if (data.containsKey('schooling_cohesion')) {
      context.handle(
        _schoolingCohesionMeta,
        schoolingCohesion.isAcceptableOrUnknown(
          data['schooling_cohesion']!,
          _schoolingCohesionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_schoolingCohesionMeta);
    }
    if (data.containsKey('anomaly_score')) {
      context.handle(
        _anomalyScoreMeta,
        anomalyScore.isAcceptableOrUnknown(
          data['anomaly_score']!,
          _anomalyScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_anomalyScoreMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BehaviorSnapshot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BehaviorSnapshot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      aquariumId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aquarium_id'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      activityIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}activity_index'],
      )!,
      baselineActivityIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}baseline_activity_index'],
      )!,
      surfaceTimePct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}surface_time_pct'],
      )!,
      hidingTimePct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}hiding_time_pct'],
      )!,
      aggressionEventsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}aggression_events_count'],
      )!,
      flashingEventsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}flashing_events_count'],
      )!,
      schoolingCohesion: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}schooling_cohesion'],
      )!,
      anomalyScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}anomaly_score'],
      )!,
    );
  }

  @override
  $BehaviorSnapshotsTable createAlias(String alias) {
    return $BehaviorSnapshotsTable(attachedDatabase, alias);
  }
}

class BehaviorSnapshotsCompanion extends UpdateCompanion<BehaviorSnapshot> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<DateTime> timestamp;
  final Value<double> activityIndex;
  final Value<double> baselineActivityIndex;
  final Value<double> surfaceTimePct;
  final Value<double> hidingTimePct;
  final Value<int> aggressionEventsCount;
  final Value<int> flashingEventsCount;
  final Value<double> schoolingCohesion;
  final Value<double> anomalyScore;
  final Value<int> rowid;
  const BehaviorSnapshotsCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.activityIndex = const Value.absent(),
    this.baselineActivityIndex = const Value.absent(),
    this.surfaceTimePct = const Value.absent(),
    this.hidingTimePct = const Value.absent(),
    this.aggressionEventsCount = const Value.absent(),
    this.flashingEventsCount = const Value.absent(),
    this.schoolingCohesion = const Value.absent(),
    this.anomalyScore = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BehaviorSnapshotsCompanion.insert({
    required String id,
    required String aquariumId,
    required DateTime timestamp,
    required double activityIndex,
    required double baselineActivityIndex,
    required double surfaceTimePct,
    required double hidingTimePct,
    required int aggressionEventsCount,
    required int flashingEventsCount,
    required double schoolingCohesion,
    required double anomalyScore,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       timestamp = Value(timestamp),
       activityIndex = Value(activityIndex),
       baselineActivityIndex = Value(baselineActivityIndex),
       surfaceTimePct = Value(surfaceTimePct),
       hidingTimePct = Value(hidingTimePct),
       aggressionEventsCount = Value(aggressionEventsCount),
       flashingEventsCount = Value(flashingEventsCount),
       schoolingCohesion = Value(schoolingCohesion),
       anomalyScore = Value(anomalyScore);
  static Insertable<BehaviorSnapshot> custom({
    Expression<String>? id,
    Expression<String>? aquariumId,
    Expression<DateTime>? timestamp,
    Expression<double>? activityIndex,
    Expression<double>? baselineActivityIndex,
    Expression<double>? surfaceTimePct,
    Expression<double>? hidingTimePct,
    Expression<int>? aggressionEventsCount,
    Expression<int>? flashingEventsCount,
    Expression<double>? schoolingCohesion,
    Expression<double>? anomalyScore,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (aquariumId != null) 'aquarium_id': aquariumId,
      if (timestamp != null) 'timestamp': timestamp,
      if (activityIndex != null) 'activity_index': activityIndex,
      if (baselineActivityIndex != null)
        'baseline_activity_index': baselineActivityIndex,
      if (surfaceTimePct != null) 'surface_time_pct': surfaceTimePct,
      if (hidingTimePct != null) 'hiding_time_pct': hidingTimePct,
      if (aggressionEventsCount != null)
        'aggression_events_count': aggressionEventsCount,
      if (flashingEventsCount != null)
        'flashing_events_count': flashingEventsCount,
      if (schoolingCohesion != null) 'schooling_cohesion': schoolingCohesion,
      if (anomalyScore != null) 'anomaly_score': anomalyScore,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BehaviorSnapshotsCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<DateTime>? timestamp,
    Value<double>? activityIndex,
    Value<double>? baselineActivityIndex,
    Value<double>? surfaceTimePct,
    Value<double>? hidingTimePct,
    Value<int>? aggressionEventsCount,
    Value<int>? flashingEventsCount,
    Value<double>? schoolingCohesion,
    Value<double>? anomalyScore,
    Value<int>? rowid,
  }) {
    return BehaviorSnapshotsCompanion(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      timestamp: timestamp ?? this.timestamp,
      activityIndex: activityIndex ?? this.activityIndex,
      baselineActivityIndex:
          baselineActivityIndex ?? this.baselineActivityIndex,
      surfaceTimePct: surfaceTimePct ?? this.surfaceTimePct,
      hidingTimePct: hidingTimePct ?? this.hidingTimePct,
      aggressionEventsCount:
          aggressionEventsCount ?? this.aggressionEventsCount,
      flashingEventsCount: flashingEventsCount ?? this.flashingEventsCount,
      schoolingCohesion: schoolingCohesion ?? this.schoolingCohesion,
      anomalyScore: anomalyScore ?? this.anomalyScore,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (aquariumId.present) {
      map['aquarium_id'] = Variable<String>(aquariumId.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (activityIndex.present) {
      map['activity_index'] = Variable<double>(activityIndex.value);
    }
    if (baselineActivityIndex.present) {
      map['baseline_activity_index'] = Variable<double>(
        baselineActivityIndex.value,
      );
    }
    if (surfaceTimePct.present) {
      map['surface_time_pct'] = Variable<double>(surfaceTimePct.value);
    }
    if (hidingTimePct.present) {
      map['hiding_time_pct'] = Variable<double>(hidingTimePct.value);
    }
    if (aggressionEventsCount.present) {
      map['aggression_events_count'] = Variable<int>(
        aggressionEventsCount.value,
      );
    }
    if (flashingEventsCount.present) {
      map['flashing_events_count'] = Variable<int>(flashingEventsCount.value);
    }
    if (schoolingCohesion.present) {
      map['schooling_cohesion'] = Variable<double>(schoolingCohesion.value);
    }
    if (anomalyScore.present) {
      map['anomaly_score'] = Variable<double>(anomalyScore.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BehaviorSnapshotsCompanion(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('timestamp: $timestamp, ')
          ..write('activityIndex: $activityIndex, ')
          ..write('baselineActivityIndex: $baselineActivityIndex, ')
          ..write('surfaceTimePct: $surfaceTimePct, ')
          ..write('hidingTimePct: $hidingTimePct, ')
          ..write('aggressionEventsCount: $aggressionEventsCount, ')
          ..write('flashingEventsCount: $flashingEventsCount, ')
          ..write('schoolingCohesion: $schoolingCohesion, ')
          ..write('anomalyScore: $anomalyScore, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$BehaviorSnapshotInsertable implements Insertable<BehaviorSnapshot> {
  BehaviorSnapshot _object;
  _$BehaviorSnapshotInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return BehaviorSnapshotsCompanion(
      id: Value(_object.id),
      aquariumId: Value(_object.aquariumId),
      timestamp: Value(_object.timestamp),
      activityIndex: Value(_object.activityIndex),
      baselineActivityIndex: Value(_object.baselineActivityIndex),
      surfaceTimePct: Value(_object.surfaceTimePct),
      hidingTimePct: Value(_object.hidingTimePct),
      aggressionEventsCount: Value(_object.aggressionEventsCount),
      flashingEventsCount: Value(_object.flashingEventsCount),
      schoolingCohesion: Value(_object.schoolingCohesion),
      anomalyScore: Value(_object.anomalyScore),
    ).toColumns(false);
  }
}

extension BehaviorSnapshotToInsertable on BehaviorSnapshot {
  _$BehaviorSnapshotInsertable toInsertable() {
    return _$BehaviorSnapshotInsertable(this);
  }
}

class $AdvisorRecommendationsTable extends AdvisorRecommendations
    with TableInfo<$AdvisorRecommendationsTable, AdvisorRecommendation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AdvisorRecommendationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aquariumIdMeta = const VerificationMeta(
    'aquariumId',
  );
  @override
  late final GeneratedColumn<String> aquariumId = GeneratedColumn<String>(
    'aquarium_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES aquariums (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ruleKeyMeta = const VerificationMeta(
    'ruleKey',
  );
  @override
  late final GeneratedColumn<String> ruleKey = GeneratedColumn<String>(
    'rule_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titlePlMeta = const VerificationMeta(
    'titlePl',
  );
  @override
  late final GeneratedColumn<String> titlePl = GeneratedColumn<String>(
    'title_pl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Severity, String> severity =
      GeneratedColumn<String>(
        'severity',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Severity>(
        $AdvisorRecommendationsTable.$converterseverity,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  correlatedTriggers =
      GeneratedColumn<String>(
        'correlated_triggers',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>(
        $AdvisorRecommendationsTable.$convertercorrelatedTriggers,
      );
  static const VerificationMeta _rootCauseExplanationPlMeta =
      const VerificationMeta('rootCauseExplanationPl');
  @override
  late final GeneratedColumn<String> rootCauseExplanationPl =
      GeneratedColumn<String>(
        'root_cause_explanation_pl',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<ActionStep>, String> steps =
      GeneratedColumn<String>(
        'steps',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<ActionStep>>(
        $AdvisorRecommendationsTable.$convertersteps,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  safetyWarningsPl =
      GeneratedColumn<String>(
        'safety_warnings_pl',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>(
        $AdvisorRecommendationsTable.$convertersafetyWarningsPl,
      );
  static const VerificationMeta _suggestedWaterChangePctMeta =
      const VerificationMeta('suggestedWaterChangePct');
  @override
  late final GeneratedColumn<double> suggestedWaterChangePct =
      GeneratedColumn<double>(
        'suggested_water_change_pct',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _suggestedWaterChangeLitersMeta =
      const VerificationMeta('suggestedWaterChangeLiters');
  @override
  late final GeneratedColumn<double> suggestedWaterChangeLiters =
      GeneratedColumn<double>(
        'suggested_water_change_liters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<ContextQuestion>, String>
  followUpQuestions =
      GeneratedColumn<String>(
        'follow_up_questions',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<ContextQuestion>>(
        $AdvisorRecommendationsTable.$converterfollowUpQuestions,
      );
  @override
  late final GeneratedColumnWithTypeConverter<RecommendationStatus, String>
  status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<RecommendationStatus>(
        $AdvisorRecommendationsTable.$converterstatus,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    aquariumId,
    createdAt,
    ruleKey,
    titlePl,
    severity,
    correlatedTriggers,
    rootCauseExplanationPl,
    steps,
    safetyWarningsPl,
    suggestedWaterChangePct,
    suggestedWaterChangeLiters,
    followUpQuestions,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'advisor_recommendations';
  @override
  VerificationContext validateIntegrity(
    Insertable<AdvisorRecommendation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('aquarium_id')) {
      context.handle(
        _aquariumIdMeta,
        aquariumId.isAcceptableOrUnknown(data['aquarium_id']!, _aquariumIdMeta),
      );
    } else if (isInserting) {
      context.missing(_aquariumIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('rule_key')) {
      context.handle(
        _ruleKeyMeta,
        ruleKey.isAcceptableOrUnknown(data['rule_key']!, _ruleKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_ruleKeyMeta);
    }
    if (data.containsKey('title_pl')) {
      context.handle(
        _titlePlMeta,
        titlePl.isAcceptableOrUnknown(data['title_pl']!, _titlePlMeta),
      );
    } else if (isInserting) {
      context.missing(_titlePlMeta);
    }
    if (data.containsKey('root_cause_explanation_pl')) {
      context.handle(
        _rootCauseExplanationPlMeta,
        rootCauseExplanationPl.isAcceptableOrUnknown(
          data['root_cause_explanation_pl']!,
          _rootCauseExplanationPlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rootCauseExplanationPlMeta);
    }
    if (data.containsKey('suggested_water_change_pct')) {
      context.handle(
        _suggestedWaterChangePctMeta,
        suggestedWaterChangePct.isAcceptableOrUnknown(
          data['suggested_water_change_pct']!,
          _suggestedWaterChangePctMeta,
        ),
      );
    }
    if (data.containsKey('suggested_water_change_liters')) {
      context.handle(
        _suggestedWaterChangeLitersMeta,
        suggestedWaterChangeLiters.isAcceptableOrUnknown(
          data['suggested_water_change_liters']!,
          _suggestedWaterChangeLitersMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AdvisorRecommendation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AdvisorRecommendation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      aquariumId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aquarium_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      ruleKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rule_key'],
      )!,
      titlePl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_pl'],
      )!,
      severity: $AdvisorRecommendationsTable.$converterseverity.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}severity'],
        )!,
      ),
      correlatedTriggers: $AdvisorRecommendationsTable
          .$convertercorrelatedTriggers
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}correlated_triggers'],
            )!,
          ),
      rootCauseExplanationPl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}root_cause_explanation_pl'],
      )!,
      steps: $AdvisorRecommendationsTable.$convertersteps.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}steps'],
        )!,
      ),
      safetyWarningsPl: $AdvisorRecommendationsTable.$convertersafetyWarningsPl
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}safety_warnings_pl'],
            )!,
          ),
      suggestedWaterChangePct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}suggested_water_change_pct'],
      ),
      suggestedWaterChangeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}suggested_water_change_liters'],
      ),
      followUpQuestions: $AdvisorRecommendationsTable
          .$converterfollowUpQuestions
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}follow_up_questions'],
            )!,
          ),
      status: $AdvisorRecommendationsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
    );
  }

  @override
  $AdvisorRecommendationsTable createAlias(String alias) {
    return $AdvisorRecommendationsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Severity, String, String> $converterseverity =
      const EnumNameConverter<Severity>(Severity.values);
  static TypeConverter<List<String>, String> $convertercorrelatedTriggers =
      const StringListConverter();
  static TypeConverter<List<ActionStep>, String> $convertersteps =
      const ActionStepListConverter();
  static TypeConverter<List<String>, String> $convertersafetyWarningsPl =
      const StringListConverter();
  static TypeConverter<List<ContextQuestion>, String>
  $converterfollowUpQuestions = const ContextQuestionListConverter();
  static JsonTypeConverter2<RecommendationStatus, String, String>
  $converterstatus = const EnumNameConverter<RecommendationStatus>(
    RecommendationStatus.values,
  );
}

class AdvisorRecommendationsCompanion
    extends UpdateCompanion<AdvisorRecommendation> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<DateTime> createdAt;
  final Value<String> ruleKey;
  final Value<String> titlePl;
  final Value<Severity> severity;
  final Value<List<String>> correlatedTriggers;
  final Value<String> rootCauseExplanationPl;
  final Value<List<ActionStep>> steps;
  final Value<List<String>> safetyWarningsPl;
  final Value<double?> suggestedWaterChangePct;
  final Value<double?> suggestedWaterChangeLiters;
  final Value<List<ContextQuestion>> followUpQuestions;
  final Value<RecommendationStatus> status;
  final Value<int> rowid;
  const AdvisorRecommendationsCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.ruleKey = const Value.absent(),
    this.titlePl = const Value.absent(),
    this.severity = const Value.absent(),
    this.correlatedTriggers = const Value.absent(),
    this.rootCauseExplanationPl = const Value.absent(),
    this.steps = const Value.absent(),
    this.safetyWarningsPl = const Value.absent(),
    this.suggestedWaterChangePct = const Value.absent(),
    this.suggestedWaterChangeLiters = const Value.absent(),
    this.followUpQuestions = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AdvisorRecommendationsCompanion.insert({
    required String id,
    required String aquariumId,
    required DateTime createdAt,
    required String ruleKey,
    required String titlePl,
    required Severity severity,
    required List<String> correlatedTriggers,
    required String rootCauseExplanationPl,
    required List<ActionStep> steps,
    required List<String> safetyWarningsPl,
    this.suggestedWaterChangePct = const Value.absent(),
    this.suggestedWaterChangeLiters = const Value.absent(),
    required List<ContextQuestion> followUpQuestions,
    required RecommendationStatus status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       createdAt = Value(createdAt),
       ruleKey = Value(ruleKey),
       titlePl = Value(titlePl),
       severity = Value(severity),
       correlatedTriggers = Value(correlatedTriggers),
       rootCauseExplanationPl = Value(rootCauseExplanationPl),
       steps = Value(steps),
       safetyWarningsPl = Value(safetyWarningsPl),
       followUpQuestions = Value(followUpQuestions),
       status = Value(status);
  static Insertable<AdvisorRecommendation> custom({
    Expression<String>? id,
    Expression<String>? aquariumId,
    Expression<DateTime>? createdAt,
    Expression<String>? ruleKey,
    Expression<String>? titlePl,
    Expression<String>? severity,
    Expression<String>? correlatedTriggers,
    Expression<String>? rootCauseExplanationPl,
    Expression<String>? steps,
    Expression<String>? safetyWarningsPl,
    Expression<double>? suggestedWaterChangePct,
    Expression<double>? suggestedWaterChangeLiters,
    Expression<String>? followUpQuestions,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (aquariumId != null) 'aquarium_id': aquariumId,
      if (createdAt != null) 'created_at': createdAt,
      if (ruleKey != null) 'rule_key': ruleKey,
      if (titlePl != null) 'title_pl': titlePl,
      if (severity != null) 'severity': severity,
      if (correlatedTriggers != null) 'correlated_triggers': correlatedTriggers,
      if (rootCauseExplanationPl != null)
        'root_cause_explanation_pl': rootCauseExplanationPl,
      if (steps != null) 'steps': steps,
      if (safetyWarningsPl != null) 'safety_warnings_pl': safetyWarningsPl,
      if (suggestedWaterChangePct != null)
        'suggested_water_change_pct': suggestedWaterChangePct,
      if (suggestedWaterChangeLiters != null)
        'suggested_water_change_liters': suggestedWaterChangeLiters,
      if (followUpQuestions != null) 'follow_up_questions': followUpQuestions,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AdvisorRecommendationsCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<DateTime>? createdAt,
    Value<String>? ruleKey,
    Value<String>? titlePl,
    Value<Severity>? severity,
    Value<List<String>>? correlatedTriggers,
    Value<String>? rootCauseExplanationPl,
    Value<List<ActionStep>>? steps,
    Value<List<String>>? safetyWarningsPl,
    Value<double?>? suggestedWaterChangePct,
    Value<double?>? suggestedWaterChangeLiters,
    Value<List<ContextQuestion>>? followUpQuestions,
    Value<RecommendationStatus>? status,
    Value<int>? rowid,
  }) {
    return AdvisorRecommendationsCompanion(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      createdAt: createdAt ?? this.createdAt,
      ruleKey: ruleKey ?? this.ruleKey,
      titlePl: titlePl ?? this.titlePl,
      severity: severity ?? this.severity,
      correlatedTriggers: correlatedTriggers ?? this.correlatedTriggers,
      rootCauseExplanationPl:
          rootCauseExplanationPl ?? this.rootCauseExplanationPl,
      steps: steps ?? this.steps,
      safetyWarningsPl: safetyWarningsPl ?? this.safetyWarningsPl,
      suggestedWaterChangePct:
          suggestedWaterChangePct ?? this.suggestedWaterChangePct,
      suggestedWaterChangeLiters:
          suggestedWaterChangeLiters ?? this.suggestedWaterChangeLiters,
      followUpQuestions: followUpQuestions ?? this.followUpQuestions,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (aquariumId.present) {
      map['aquarium_id'] = Variable<String>(aquariumId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (ruleKey.present) {
      map['rule_key'] = Variable<String>(ruleKey.value);
    }
    if (titlePl.present) {
      map['title_pl'] = Variable<String>(titlePl.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(
        $AdvisorRecommendationsTable.$converterseverity.toSql(severity.value),
      );
    }
    if (correlatedTriggers.present) {
      map['correlated_triggers'] = Variable<String>(
        $AdvisorRecommendationsTable.$convertercorrelatedTriggers.toSql(
          correlatedTriggers.value,
        ),
      );
    }
    if (rootCauseExplanationPl.present) {
      map['root_cause_explanation_pl'] = Variable<String>(
        rootCauseExplanationPl.value,
      );
    }
    if (steps.present) {
      map['steps'] = Variable<String>(
        $AdvisorRecommendationsTable.$convertersteps.toSql(steps.value),
      );
    }
    if (safetyWarningsPl.present) {
      map['safety_warnings_pl'] = Variable<String>(
        $AdvisorRecommendationsTable.$convertersafetyWarningsPl.toSql(
          safetyWarningsPl.value,
        ),
      );
    }
    if (suggestedWaterChangePct.present) {
      map['suggested_water_change_pct'] = Variable<double>(
        suggestedWaterChangePct.value,
      );
    }
    if (suggestedWaterChangeLiters.present) {
      map['suggested_water_change_liters'] = Variable<double>(
        suggestedWaterChangeLiters.value,
      );
    }
    if (followUpQuestions.present) {
      map['follow_up_questions'] = Variable<String>(
        $AdvisorRecommendationsTable.$converterfollowUpQuestions.toSql(
          followUpQuestions.value,
        ),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $AdvisorRecommendationsTable.$converterstatus.toSql(status.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AdvisorRecommendationsCompanion(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('createdAt: $createdAt, ')
          ..write('ruleKey: $ruleKey, ')
          ..write('titlePl: $titlePl, ')
          ..write('severity: $severity, ')
          ..write('correlatedTriggers: $correlatedTriggers, ')
          ..write('rootCauseExplanationPl: $rootCauseExplanationPl, ')
          ..write('steps: $steps, ')
          ..write('safetyWarningsPl: $safetyWarningsPl, ')
          ..write('suggestedWaterChangePct: $suggestedWaterChangePct, ')
          ..write('suggestedWaterChangeLiters: $suggestedWaterChangeLiters, ')
          ..write('followUpQuestions: $followUpQuestions, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$AdvisorRecommendationInsertable
    implements Insertable<AdvisorRecommendation> {
  AdvisorRecommendation _object;
  _$AdvisorRecommendationInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return AdvisorRecommendationsCompanion(
      id: Value(_object.id),
      aquariumId: Value(_object.aquariumId),
      createdAt: Value(_object.createdAt),
      ruleKey: Value(_object.ruleKey),
      titlePl: Value(_object.titlePl),
      severity: Value(_object.severity),
      correlatedTriggers: Value(_object.correlatedTriggers),
      rootCauseExplanationPl: Value(_object.rootCauseExplanationPl),
      steps: Value(_object.steps),
      safetyWarningsPl: Value(_object.safetyWarningsPl),
      suggestedWaterChangePct: Value(_object.suggestedWaterChangePct),
      suggestedWaterChangeLiters: Value(_object.suggestedWaterChangeLiters),
      followUpQuestions: Value(_object.followUpQuestions),
      status: Value(_object.status),
    ).toColumns(false);
  }
}

extension AdvisorRecommendationToInsertable on AdvisorRecommendation {
  _$AdvisorRecommendationInsertable toInsertable() {
    return _$AdvisorRecommendationInsertable(this);
  }
}

class $SensorDevicesTable extends SensorDevices
    with TableInfo<$SensorDevicesTable, SensorDevice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SensorDevicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aquariumIdMeta = const VerificationMeta(
    'aquariumId',
  );
  @override
  late final GeneratedColumn<String> aquariumId = GeneratedColumn<String>(
    'aquarium_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES aquariums (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _namePlMeta = const VerificationMeta('namePl');
  @override
  late final GeneratedColumn<String> namePl = GeneratedColumn<String>(
    'name_pl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SensorType, String> sensorType =
      GeneratedColumn<String>(
        'sensor_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SensorType>($SensorDevicesTable.$convertersensorType);
  @override
  late final GeneratedColumnWithTypeConverter<ConnectionMode, String>
  connectionMode = GeneratedColumn<String>(
    'connection_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<ConnectionMode>($SensorDevicesTable.$converterconnectionMode);
  @override
  late final GeneratedColumnWithTypeConverter<SensorStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SensorStatus>($SensorDevicesTable.$converterstatus);
  static const VerificationMeta _currentValueMeta = const VerificationMeta(
    'currentValue',
  );
  @override
  late final GeneratedColumn<double> currentValue = GeneratedColumn<double>(
    'current_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _batteryPctMeta = const VerificationMeta(
    'batteryPct',
  );
  @override
  late final GeneratedColumn<int> batteryPct = GeneratedColumn<int>(
    'battery_pct',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastUpdatedAtMeta = const VerificationMeta(
    'lastUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUpdatedAt =
      GeneratedColumn<DateTime>(
        'last_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _lastCalibratedAtMeta = const VerificationMeta(
    'lastCalibratedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastCalibratedAt =
      GeneratedColumn<DateTime>(
        'last_calibrated_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nextCalibrationDueMeta =
      const VerificationMeta('nextCalibrationDue');
  @override
  late final GeneratedColumn<DateTime> nextCalibrationDue =
      GeneratedColumn<DateTime>(
        'next_calibration_due',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _mqttTopicPlaceholderMeta =
      const VerificationMeta('mqttTopicPlaceholder');
  @override
  late final GeneratedColumn<String> mqttTopicPlaceholder =
      GeneratedColumn<String>(
        'mqtt_topic_placeholder',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _endpointUrlMeta = const VerificationMeta(
    'endpointUrl',
  );
  @override
  late final GeneratedColumn<String> endpointUrl = GeneratedColumn<String>(
    'endpoint_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    aquariumId,
    namePl,
    sensorType,
    connectionMode,
    status,
    currentValue,
    unit,
    batteryPct,
    lastUpdatedAt,
    lastCalibratedAt,
    nextCalibrationDue,
    mqttTopicPlaceholder,
    endpointUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sensor_devices';
  @override
  VerificationContext validateIntegrity(
    Insertable<SensorDevice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('aquarium_id')) {
      context.handle(
        _aquariumIdMeta,
        aquariumId.isAcceptableOrUnknown(data['aquarium_id']!, _aquariumIdMeta),
      );
    } else if (isInserting) {
      context.missing(_aquariumIdMeta);
    }
    if (data.containsKey('name_pl')) {
      context.handle(
        _namePlMeta,
        namePl.isAcceptableOrUnknown(data['name_pl']!, _namePlMeta),
      );
    } else if (isInserting) {
      context.missing(_namePlMeta);
    }
    if (data.containsKey('current_value')) {
      context.handle(
        _currentValueMeta,
        currentValue.isAcceptableOrUnknown(
          data['current_value']!,
          _currentValueMeta,
        ),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('battery_pct')) {
      context.handle(
        _batteryPctMeta,
        batteryPct.isAcceptableOrUnknown(data['battery_pct']!, _batteryPctMeta),
      );
    }
    if (data.containsKey('last_updated_at')) {
      context.handle(
        _lastUpdatedAtMeta,
        lastUpdatedAt.isAcceptableOrUnknown(
          data['last_updated_at']!,
          _lastUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUpdatedAtMeta);
    }
    if (data.containsKey('last_calibrated_at')) {
      context.handle(
        _lastCalibratedAtMeta,
        lastCalibratedAt.isAcceptableOrUnknown(
          data['last_calibrated_at']!,
          _lastCalibratedAtMeta,
        ),
      );
    }
    if (data.containsKey('next_calibration_due')) {
      context.handle(
        _nextCalibrationDueMeta,
        nextCalibrationDue.isAcceptableOrUnknown(
          data['next_calibration_due']!,
          _nextCalibrationDueMeta,
        ),
      );
    }
    if (data.containsKey('mqtt_topic_placeholder')) {
      context.handle(
        _mqttTopicPlaceholderMeta,
        mqttTopicPlaceholder.isAcceptableOrUnknown(
          data['mqtt_topic_placeholder']!,
          _mqttTopicPlaceholderMeta,
        ),
      );
    }
    if (data.containsKey('endpoint_url')) {
      context.handle(
        _endpointUrlMeta,
        endpointUrl.isAcceptableOrUnknown(
          data['endpoint_url']!,
          _endpointUrlMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SensorDevice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SensorDevice(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      aquariumId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aquarium_id'],
      )!,
      namePl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_pl'],
      )!,
      sensorType: $SensorDevicesTable.$convertersensorType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sensor_type'],
        )!,
      ),
      connectionMode: $SensorDevicesTable.$converterconnectionMode.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}connection_mode'],
        )!,
      ),
      status: $SensorDevicesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      currentValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_value'],
      ),
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      batteryPct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery_pct'],
      ),
      lastUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_updated_at'],
      )!,
      lastCalibratedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_calibrated_at'],
      ),
      nextCalibrationDue: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_calibration_due'],
      ),
      mqttTopicPlaceholder: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mqtt_topic_placeholder'],
      ),
      endpointUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}endpoint_url'],
      ),
    );
  }

  @override
  $SensorDevicesTable createAlias(String alias) {
    return $SensorDevicesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SensorType, String, String> $convertersensorType =
      const EnumNameConverter<SensorType>(SensorType.values);
  static JsonTypeConverter2<ConnectionMode, String, String>
  $converterconnectionMode = const EnumNameConverter<ConnectionMode>(
    ConnectionMode.values,
  );
  static JsonTypeConverter2<SensorStatus, String, String> $converterstatus =
      const EnumNameConverter<SensorStatus>(SensorStatus.values);
}

class SensorDevicesCompanion extends UpdateCompanion<SensorDevice> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<String> namePl;
  final Value<SensorType> sensorType;
  final Value<ConnectionMode> connectionMode;
  final Value<SensorStatus> status;
  final Value<double?> currentValue;
  final Value<String> unit;
  final Value<int?> batteryPct;
  final Value<DateTime> lastUpdatedAt;
  final Value<DateTime?> lastCalibratedAt;
  final Value<DateTime?> nextCalibrationDue;
  final Value<String?> mqttTopicPlaceholder;
  final Value<String?> endpointUrl;
  final Value<int> rowid;
  const SensorDevicesCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.namePl = const Value.absent(),
    this.sensorType = const Value.absent(),
    this.connectionMode = const Value.absent(),
    this.status = const Value.absent(),
    this.currentValue = const Value.absent(),
    this.unit = const Value.absent(),
    this.batteryPct = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.lastCalibratedAt = const Value.absent(),
    this.nextCalibrationDue = const Value.absent(),
    this.mqttTopicPlaceholder = const Value.absent(),
    this.endpointUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SensorDevicesCompanion.insert({
    required String id,
    required String aquariumId,
    required String namePl,
    required SensorType sensorType,
    required ConnectionMode connectionMode,
    required SensorStatus status,
    this.currentValue = const Value.absent(),
    required String unit,
    this.batteryPct = const Value.absent(),
    required DateTime lastUpdatedAt,
    this.lastCalibratedAt = const Value.absent(),
    this.nextCalibrationDue = const Value.absent(),
    this.mqttTopicPlaceholder = const Value.absent(),
    this.endpointUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       namePl = Value(namePl),
       sensorType = Value(sensorType),
       connectionMode = Value(connectionMode),
       status = Value(status),
       unit = Value(unit),
       lastUpdatedAt = Value(lastUpdatedAt);
  static Insertable<SensorDevice> custom({
    Expression<String>? id,
    Expression<String>? aquariumId,
    Expression<String>? namePl,
    Expression<String>? sensorType,
    Expression<String>? connectionMode,
    Expression<String>? status,
    Expression<double>? currentValue,
    Expression<String>? unit,
    Expression<int>? batteryPct,
    Expression<DateTime>? lastUpdatedAt,
    Expression<DateTime>? lastCalibratedAt,
    Expression<DateTime>? nextCalibrationDue,
    Expression<String>? mqttTopicPlaceholder,
    Expression<String>? endpointUrl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (aquariumId != null) 'aquarium_id': aquariumId,
      if (namePl != null) 'name_pl': namePl,
      if (sensorType != null) 'sensor_type': sensorType,
      if (connectionMode != null) 'connection_mode': connectionMode,
      if (status != null) 'status': status,
      if (currentValue != null) 'current_value': currentValue,
      if (unit != null) 'unit': unit,
      if (batteryPct != null) 'battery_pct': batteryPct,
      if (lastUpdatedAt != null) 'last_updated_at': lastUpdatedAt,
      if (lastCalibratedAt != null) 'last_calibrated_at': lastCalibratedAt,
      if (nextCalibrationDue != null)
        'next_calibration_due': nextCalibrationDue,
      if (mqttTopicPlaceholder != null)
        'mqtt_topic_placeholder': mqttTopicPlaceholder,
      if (endpointUrl != null) 'endpoint_url': endpointUrl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SensorDevicesCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<String>? namePl,
    Value<SensorType>? sensorType,
    Value<ConnectionMode>? connectionMode,
    Value<SensorStatus>? status,
    Value<double?>? currentValue,
    Value<String>? unit,
    Value<int?>? batteryPct,
    Value<DateTime>? lastUpdatedAt,
    Value<DateTime?>? lastCalibratedAt,
    Value<DateTime?>? nextCalibrationDue,
    Value<String?>? mqttTopicPlaceholder,
    Value<String?>? endpointUrl,
    Value<int>? rowid,
  }) {
    return SensorDevicesCompanion(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      namePl: namePl ?? this.namePl,
      sensorType: sensorType ?? this.sensorType,
      connectionMode: connectionMode ?? this.connectionMode,
      status: status ?? this.status,
      currentValue: currentValue ?? this.currentValue,
      unit: unit ?? this.unit,
      batteryPct: batteryPct ?? this.batteryPct,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      lastCalibratedAt: lastCalibratedAt ?? this.lastCalibratedAt,
      nextCalibrationDue: nextCalibrationDue ?? this.nextCalibrationDue,
      mqttTopicPlaceholder: mqttTopicPlaceholder ?? this.mqttTopicPlaceholder,
      endpointUrl: endpointUrl ?? this.endpointUrl,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (aquariumId.present) {
      map['aquarium_id'] = Variable<String>(aquariumId.value);
    }
    if (namePl.present) {
      map['name_pl'] = Variable<String>(namePl.value);
    }
    if (sensorType.present) {
      map['sensor_type'] = Variable<String>(
        $SensorDevicesTable.$convertersensorType.toSql(sensorType.value),
      );
    }
    if (connectionMode.present) {
      map['connection_mode'] = Variable<String>(
        $SensorDevicesTable.$converterconnectionMode.toSql(
          connectionMode.value,
        ),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $SensorDevicesTable.$converterstatus.toSql(status.value),
      );
    }
    if (currentValue.present) {
      map['current_value'] = Variable<double>(currentValue.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (batteryPct.present) {
      map['battery_pct'] = Variable<int>(batteryPct.value);
    }
    if (lastUpdatedAt.present) {
      map['last_updated_at'] = Variable<DateTime>(lastUpdatedAt.value);
    }
    if (lastCalibratedAt.present) {
      map['last_calibrated_at'] = Variable<DateTime>(lastCalibratedAt.value);
    }
    if (nextCalibrationDue.present) {
      map['next_calibration_due'] = Variable<DateTime>(
        nextCalibrationDue.value,
      );
    }
    if (mqttTopicPlaceholder.present) {
      map['mqtt_topic_placeholder'] = Variable<String>(
        mqttTopicPlaceholder.value,
      );
    }
    if (endpointUrl.present) {
      map['endpoint_url'] = Variable<String>(endpointUrl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SensorDevicesCompanion(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('namePl: $namePl, ')
          ..write('sensorType: $sensorType, ')
          ..write('connectionMode: $connectionMode, ')
          ..write('status: $status, ')
          ..write('currentValue: $currentValue, ')
          ..write('unit: $unit, ')
          ..write('batteryPct: $batteryPct, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('lastCalibratedAt: $lastCalibratedAt, ')
          ..write('nextCalibrationDue: $nextCalibrationDue, ')
          ..write('mqttTopicPlaceholder: $mqttTopicPlaceholder, ')
          ..write('endpointUrl: $endpointUrl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$SensorDeviceInsertable implements Insertable<SensorDevice> {
  SensorDevice _object;
  _$SensorDeviceInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return SensorDevicesCompanion(
      id: Value(_object.id),
      aquariumId: Value(_object.aquariumId),
      namePl: Value(_object.namePl),
      sensorType: Value(_object.sensorType),
      connectionMode: Value(_object.connectionMode),
      status: Value(_object.status),
      currentValue: Value(_object.currentValue),
      unit: Value(_object.unit),
      batteryPct: Value(_object.batteryPct),
      lastUpdatedAt: Value(_object.lastUpdatedAt),
      lastCalibratedAt: Value(_object.lastCalibratedAt),
      nextCalibrationDue: Value(_object.nextCalibrationDue),
      mqttTopicPlaceholder: Value(_object.mqttTopicPlaceholder),
      endpointUrl: Value(_object.endpointUrl),
    ).toColumns(false);
  }
}

extension SensorDeviceToInsertable on SensorDevice {
  _$SensorDeviceInsertable toInsertable() {
    return _$SensorDeviceInsertable(this);
  }
}

class $SensorTodoItemsTable extends SensorTodoItems
    with TableInfo<$SensorTodoItemsTable, SensorTodoItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SensorTodoItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aquariumIdMeta = const VerificationMeta(
    'aquariumId',
  );
  @override
  late final GeneratedColumn<String> aquariumId = GeneratedColumn<String>(
    'aquarium_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES aquariums (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _titlePlMeta = const VerificationMeta(
    'titlePl',
  );
  @override
  late final GeneratedColumn<String> titlePl = GeneratedColumn<String>(
    'title_pl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionPlMeta = const VerificationMeta(
    'descriptionPl',
  );
  @override
  late final GeneratedColumn<String> descriptionPl = GeneratedColumn<String>(
    'description_pl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TodoCategory, String> category =
      GeneratedColumn<String>(
        'category',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TodoCategory>($SensorTodoItemsTable.$convertercategory);
  @override
  late final GeneratedColumnWithTypeConverter<TodoPriority, String> priority =
      GeneratedColumn<String>(
        'priority',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TodoPriority>($SensorTodoItemsTable.$converterpriority);
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
    'due_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedSensorIdMeta = const VerificationMeta(
    'linkedSensorId',
  );
  @override
  late final GeneratedColumn<String> linkedSensorId = GeneratedColumn<String>(
    'linked_sensor_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estimatedCostPlnMeta = const VerificationMeta(
    'estimatedCostPln',
  );
  @override
  late final GeneratedColumn<String> estimatedCostPln = GeneratedColumn<String>(
    'estimated_cost_pln',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diyEsp32TipPlMeta = const VerificationMeta(
    'diyEsp32TipPl',
  );
  @override
  late final GeneratedColumn<String> diyEsp32TipPl = GeneratedColumn<String>(
    'diy_esp32_tip_pl',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    aquariumId,
    titlePl,
    descriptionPl,
    category,
    priority,
    isCompleted,
    dueDate,
    linkedSensorId,
    estimatedCostPln,
    diyEsp32TipPl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sensor_todo_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<SensorTodoItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('aquarium_id')) {
      context.handle(
        _aquariumIdMeta,
        aquariumId.isAcceptableOrUnknown(data['aquarium_id']!, _aquariumIdMeta),
      );
    } else if (isInserting) {
      context.missing(_aquariumIdMeta);
    }
    if (data.containsKey('title_pl')) {
      context.handle(
        _titlePlMeta,
        titlePl.isAcceptableOrUnknown(data['title_pl']!, _titlePlMeta),
      );
    } else if (isInserting) {
      context.missing(_titlePlMeta);
    }
    if (data.containsKey('description_pl')) {
      context.handle(
        _descriptionPlMeta,
        descriptionPl.isAcceptableOrUnknown(
          data['description_pl']!,
          _descriptionPlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionPlMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isCompletedMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    }
    if (data.containsKey('linked_sensor_id')) {
      context.handle(
        _linkedSensorIdMeta,
        linkedSensorId.isAcceptableOrUnknown(
          data['linked_sensor_id']!,
          _linkedSensorIdMeta,
        ),
      );
    }
    if (data.containsKey('estimated_cost_pln')) {
      context.handle(
        _estimatedCostPlnMeta,
        estimatedCostPln.isAcceptableOrUnknown(
          data['estimated_cost_pln']!,
          _estimatedCostPlnMeta,
        ),
      );
    }
    if (data.containsKey('diy_esp32_tip_pl')) {
      context.handle(
        _diyEsp32TipPlMeta,
        diyEsp32TipPl.isAcceptableOrUnknown(
          data['diy_esp32_tip_pl']!,
          _diyEsp32TipPlMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SensorTodoItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SensorTodoItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      aquariumId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aquarium_id'],
      )!,
      titlePl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_pl'],
      )!,
      descriptionPl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_pl'],
      )!,
      category: $SensorTodoItemsTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      priority: $SensorTodoItemsTable.$converterpriority.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}priority'],
        )!,
      ),
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_date'],
      ),
      linkedSensorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_sensor_id'],
      ),
      estimatedCostPln: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estimated_cost_pln'],
      ),
      diyEsp32TipPl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diy_esp32_tip_pl'],
      ),
    );
  }

  @override
  $SensorTodoItemsTable createAlias(String alias) {
    return $SensorTodoItemsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TodoCategory, String, String> $convertercategory =
      const EnumNameConverter<TodoCategory>(TodoCategory.values);
  static JsonTypeConverter2<TodoPriority, String, String> $converterpriority =
      const EnumNameConverter<TodoPriority>(TodoPriority.values);
}

class SensorTodoItemsCompanion extends UpdateCompanion<SensorTodoItem> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<String> titlePl;
  final Value<String> descriptionPl;
  final Value<TodoCategory> category;
  final Value<TodoPriority> priority;
  final Value<bool> isCompleted;
  final Value<DateTime?> dueDate;
  final Value<String?> linkedSensorId;
  final Value<String?> estimatedCostPln;
  final Value<String?> diyEsp32TipPl;
  final Value<int> rowid;
  const SensorTodoItemsCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.titlePl = const Value.absent(),
    this.descriptionPl = const Value.absent(),
    this.category = const Value.absent(),
    this.priority = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.linkedSensorId = const Value.absent(),
    this.estimatedCostPln = const Value.absent(),
    this.diyEsp32TipPl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SensorTodoItemsCompanion.insert({
    required String id,
    required String aquariumId,
    required String titlePl,
    required String descriptionPl,
    required TodoCategory category,
    required TodoPriority priority,
    required bool isCompleted,
    this.dueDate = const Value.absent(),
    this.linkedSensorId = const Value.absent(),
    this.estimatedCostPln = const Value.absent(),
    this.diyEsp32TipPl = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       titlePl = Value(titlePl),
       descriptionPl = Value(descriptionPl),
       category = Value(category),
       priority = Value(priority),
       isCompleted = Value(isCompleted);
  static Insertable<SensorTodoItem> custom({
    Expression<String>? id,
    Expression<String>? aquariumId,
    Expression<String>? titlePl,
    Expression<String>? descriptionPl,
    Expression<String>? category,
    Expression<String>? priority,
    Expression<bool>? isCompleted,
    Expression<DateTime>? dueDate,
    Expression<String>? linkedSensorId,
    Expression<String>? estimatedCostPln,
    Expression<String>? diyEsp32TipPl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (aquariumId != null) 'aquarium_id': aquariumId,
      if (titlePl != null) 'title_pl': titlePl,
      if (descriptionPl != null) 'description_pl': descriptionPl,
      if (category != null) 'category': category,
      if (priority != null) 'priority': priority,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (dueDate != null) 'due_date': dueDate,
      if (linkedSensorId != null) 'linked_sensor_id': linkedSensorId,
      if (estimatedCostPln != null) 'estimated_cost_pln': estimatedCostPln,
      if (diyEsp32TipPl != null) 'diy_esp32_tip_pl': diyEsp32TipPl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SensorTodoItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<String>? titlePl,
    Value<String>? descriptionPl,
    Value<TodoCategory>? category,
    Value<TodoPriority>? priority,
    Value<bool>? isCompleted,
    Value<DateTime?>? dueDate,
    Value<String?>? linkedSensorId,
    Value<String?>? estimatedCostPln,
    Value<String?>? diyEsp32TipPl,
    Value<int>? rowid,
  }) {
    return SensorTodoItemsCompanion(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      titlePl: titlePl ?? this.titlePl,
      descriptionPl: descriptionPl ?? this.descriptionPl,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
      dueDate: dueDate ?? this.dueDate,
      linkedSensorId: linkedSensorId ?? this.linkedSensorId,
      estimatedCostPln: estimatedCostPln ?? this.estimatedCostPln,
      diyEsp32TipPl: diyEsp32TipPl ?? this.diyEsp32TipPl,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (aquariumId.present) {
      map['aquarium_id'] = Variable<String>(aquariumId.value);
    }
    if (titlePl.present) {
      map['title_pl'] = Variable<String>(titlePl.value);
    }
    if (descriptionPl.present) {
      map['description_pl'] = Variable<String>(descriptionPl.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(
        $SensorTodoItemsTable.$convertercategory.toSql(category.value),
      );
    }
    if (priority.present) {
      map['priority'] = Variable<String>(
        $SensorTodoItemsTable.$converterpriority.toSql(priority.value),
      );
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (linkedSensorId.present) {
      map['linked_sensor_id'] = Variable<String>(linkedSensorId.value);
    }
    if (estimatedCostPln.present) {
      map['estimated_cost_pln'] = Variable<String>(estimatedCostPln.value);
    }
    if (diyEsp32TipPl.present) {
      map['diy_esp32_tip_pl'] = Variable<String>(diyEsp32TipPl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SensorTodoItemsCompanion(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('titlePl: $titlePl, ')
          ..write('descriptionPl: $descriptionPl, ')
          ..write('category: $category, ')
          ..write('priority: $priority, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('dueDate: $dueDate, ')
          ..write('linkedSensorId: $linkedSensorId, ')
          ..write('estimatedCostPln: $estimatedCostPln, ')
          ..write('diyEsp32TipPl: $diyEsp32TipPl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$SensorTodoItemInsertable implements Insertable<SensorTodoItem> {
  SensorTodoItem _object;
  _$SensorTodoItemInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return SensorTodoItemsCompanion(
      id: Value(_object.id),
      aquariumId: Value(_object.aquariumId),
      titlePl: Value(_object.titlePl),
      descriptionPl: Value(_object.descriptionPl),
      category: Value(_object.category),
      priority: Value(_object.priority),
      isCompleted: Value(_object.isCompleted),
      dueDate: Value(_object.dueDate),
      linkedSensorId: Value(_object.linkedSensorId),
      estimatedCostPln: Value(_object.estimatedCostPln),
      diyEsp32TipPl: Value(_object.diyEsp32TipPl),
    ).toColumns(false);
  }
}

extension SensorTodoItemToInsertable on SensorTodoItem {
  _$SensorTodoItemInsertable toInsertable() {
    return _$SensorTodoItemInsertable(this);
  }
}

class $UserContextLogsTable extends UserContextLogs
    with TableInfo<$UserContextLogsTable, UserContextLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserContextLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aquariumIdMeta = const VerificationMeta(
    'aquariumId',
  );
  @override
  late final GeneratedColumn<String> aquariumId = GeneratedColumn<String>(
    'aquarium_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES aquariums (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ContextCategory, String>
  category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<ContextCategory>($UserContextLogsTable.$convertercategory);
  static const VerificationMeta _titlePlMeta = const VerificationMeta(
    'titlePl',
  );
  @override
  late final GeneratedColumn<String> titlePl = GeneratedColumn<String>(
    'title_pl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailsPlMeta = const VerificationMeta(
    'detailsPl',
  );
  @override
  late final GeneratedColumn<String> detailsPl = GeneratedColumn<String>(
    'details_pl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _metadataJsonMeta = const VerificationMeta(
    'metadataJson',
  );
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
    'metadata_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    aquariumId,
    timestamp,
    category,
    titlePl,
    detailsPl,
    metadataJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_context_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserContextLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('aquarium_id')) {
      context.handle(
        _aquariumIdMeta,
        aquariumId.isAcceptableOrUnknown(data['aquarium_id']!, _aquariumIdMeta),
      );
    } else if (isInserting) {
      context.missing(_aquariumIdMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('title_pl')) {
      context.handle(
        _titlePlMeta,
        titlePl.isAcceptableOrUnknown(data['title_pl']!, _titlePlMeta),
      );
    } else if (isInserting) {
      context.missing(_titlePlMeta);
    }
    if (data.containsKey('details_pl')) {
      context.handle(
        _detailsPlMeta,
        detailsPl.isAcceptableOrUnknown(data['details_pl']!, _detailsPlMeta),
      );
    } else if (isInserting) {
      context.missing(_detailsPlMeta);
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
        _metadataJsonMeta,
        metadataJson.isAcceptableOrUnknown(
          data['metadata_json']!,
          _metadataJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserContextLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserContextLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      aquariumId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aquarium_id'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      category: $UserContextLogsTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      titlePl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_pl'],
      )!,
      detailsPl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details_pl'],
      )!,
      metadataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata_json'],
      ),
    );
  }

  @override
  $UserContextLogsTable createAlias(String alias) {
    return $UserContextLogsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ContextCategory, String, String>
  $convertercategory = const EnumNameConverter<ContextCategory>(
    ContextCategory.values,
  );
}

class UserContextLogsCompanion extends UpdateCompanion<UserContextLog> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<DateTime> timestamp;
  final Value<ContextCategory> category;
  final Value<String> titlePl;
  final Value<String> detailsPl;
  final Value<String?> metadataJson;
  final Value<int> rowid;
  const UserContextLogsCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.category = const Value.absent(),
    this.titlePl = const Value.absent(),
    this.detailsPl = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserContextLogsCompanion.insert({
    required String id,
    required String aquariumId,
    required DateTime timestamp,
    required ContextCategory category,
    required String titlePl,
    required String detailsPl,
    this.metadataJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       timestamp = Value(timestamp),
       category = Value(category),
       titlePl = Value(titlePl),
       detailsPl = Value(detailsPl);
  static Insertable<UserContextLog> custom({
    Expression<String>? id,
    Expression<String>? aquariumId,
    Expression<DateTime>? timestamp,
    Expression<String>? category,
    Expression<String>? titlePl,
    Expression<String>? detailsPl,
    Expression<String>? metadataJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (aquariumId != null) 'aquarium_id': aquariumId,
      if (timestamp != null) 'timestamp': timestamp,
      if (category != null) 'category': category,
      if (titlePl != null) 'title_pl': titlePl,
      if (detailsPl != null) 'details_pl': detailsPl,
      if (metadataJson != null) 'metadata_json': metadataJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserContextLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<DateTime>? timestamp,
    Value<ContextCategory>? category,
    Value<String>? titlePl,
    Value<String>? detailsPl,
    Value<String?>? metadataJson,
    Value<int>? rowid,
  }) {
    return UserContextLogsCompanion(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      timestamp: timestamp ?? this.timestamp,
      category: category ?? this.category,
      titlePl: titlePl ?? this.titlePl,
      detailsPl: detailsPl ?? this.detailsPl,
      metadataJson: metadataJson ?? this.metadataJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (aquariumId.present) {
      map['aquarium_id'] = Variable<String>(aquariumId.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(
        $UserContextLogsTable.$convertercategory.toSql(category.value),
      );
    }
    if (titlePl.present) {
      map['title_pl'] = Variable<String>(titlePl.value);
    }
    if (detailsPl.present) {
      map['details_pl'] = Variable<String>(detailsPl.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserContextLogsCompanion(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('timestamp: $timestamp, ')
          ..write('category: $category, ')
          ..write('titlePl: $titlePl, ')
          ..write('detailsPl: $detailsPl, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$UserContextLogInsertable implements Insertable<UserContextLog> {
  UserContextLog _object;
  _$UserContextLogInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return UserContextLogsCompanion(
      id: Value(_object.id),
      aquariumId: Value(_object.aquariumId),
      timestamp: Value(_object.timestamp),
      category: Value(_object.category),
      titlePl: Value(_object.titlePl),
      detailsPl: Value(_object.detailsPl),
      metadataJson: Value(_object.metadataJson),
    ).toColumns(false);
  }
}

extension UserContextLogToInsertable on UserContextLog {
  _$UserContextLogInsertable toInsertable() {
    return _$UserContextLogInsertable(this);
  }
}

class $AlertNotificationsTable extends AlertNotifications
    with TableInfo<$AlertNotificationsTable, AlertNotification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlertNotificationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aquariumIdMeta = const VerificationMeta(
    'aquariumId',
  );
  @override
  late final GeneratedColumn<String> aquariumId = GeneratedColumn<String>(
    'aquarium_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES aquariums (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Severity, String> tier =
      GeneratedColumn<String>(
        'tier',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Severity>($AlertNotificationsTable.$convertertier);
  @override
  late final GeneratedColumnWithTypeConverter<AlertSource, String>
  sourceModule = GeneratedColumn<String>(
    'source_module',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<AlertSource>($AlertNotificationsTable.$convertersourceModule);
  static const VerificationMeta _titlePlMeta = const VerificationMeta(
    'titlePl',
  );
  @override
  late final GeneratedColumn<String> titlePl = GeneratedColumn<String>(
    'title_pl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messagePlMeta = const VerificationMeta(
    'messagePl',
  );
  @override
  late final GeneratedColumn<String> messagePl = GeneratedColumn<String>(
    'message_pl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deepLinkRouteMeta = const VerificationMeta(
    'deepLinkRoute',
  );
  @override
  late final GeneratedColumn<String> deepLinkRoute = GeneratedColumn<String>(
    'deep_link_route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  @override
  late final GeneratedColumn<bool> isRead = GeneratedColumn<bool>(
    'is_read',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_read" IN (0, 1))',
    ),
  );
  static const VerificationMeta _isAcknowledgedMeta = const VerificationMeta(
    'isAcknowledged',
  );
  @override
  late final GeneratedColumn<bool> isAcknowledged = GeneratedColumn<bool>(
    'is_acknowledged',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_acknowledged" IN (0, 1))',
    ),
  );
  static const VerificationMeta _snoozedUntilMeta = const VerificationMeta(
    'snoozedUntil',
  );
  @override
  late final GeneratedColumn<DateTime> snoozedUntil = GeneratedColumn<DateTime>(
    'snoozed_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dedupKeyMeta = const VerificationMeta(
    'dedupKey',
  );
  @override
  late final GeneratedColumn<String> dedupKey = GeneratedColumn<String>(
    'dedup_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    aquariumId,
    createdAt,
    tier,
    sourceModule,
    titlePl,
    messagePl,
    deepLinkRoute,
    isRead,
    isAcknowledged,
    snoozedUntil,
    dedupKey,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alert_notifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlertNotification> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('aquarium_id')) {
      context.handle(
        _aquariumIdMeta,
        aquariumId.isAcceptableOrUnknown(data['aquarium_id']!, _aquariumIdMeta),
      );
    } else if (isInserting) {
      context.missing(_aquariumIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('title_pl')) {
      context.handle(
        _titlePlMeta,
        titlePl.isAcceptableOrUnknown(data['title_pl']!, _titlePlMeta),
      );
    } else if (isInserting) {
      context.missing(_titlePlMeta);
    }
    if (data.containsKey('message_pl')) {
      context.handle(
        _messagePlMeta,
        messagePl.isAcceptableOrUnknown(data['message_pl']!, _messagePlMeta),
      );
    } else if (isInserting) {
      context.missing(_messagePlMeta);
    }
    if (data.containsKey('deep_link_route')) {
      context.handle(
        _deepLinkRouteMeta,
        deepLinkRoute.isAcceptableOrUnknown(
          data['deep_link_route']!,
          _deepLinkRouteMeta,
        ),
      );
    }
    if (data.containsKey('is_read')) {
      context.handle(
        _isReadMeta,
        isRead.isAcceptableOrUnknown(data['is_read']!, _isReadMeta),
      );
    } else if (isInserting) {
      context.missing(_isReadMeta);
    }
    if (data.containsKey('is_acknowledged')) {
      context.handle(
        _isAcknowledgedMeta,
        isAcknowledged.isAcceptableOrUnknown(
          data['is_acknowledged']!,
          _isAcknowledgedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isAcknowledgedMeta);
    }
    if (data.containsKey('snoozed_until')) {
      context.handle(
        _snoozedUntilMeta,
        snoozedUntil.isAcceptableOrUnknown(
          data['snoozed_until']!,
          _snoozedUntilMeta,
        ),
      );
    }
    if (data.containsKey('dedup_key')) {
      context.handle(
        _dedupKeyMeta,
        dedupKey.isAcceptableOrUnknown(data['dedup_key']!, _dedupKeyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AlertNotification map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlertNotification(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      aquariumId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aquarium_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      tier: $AlertNotificationsTable.$convertertier.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tier'],
        )!,
      ),
      sourceModule: $AlertNotificationsTable.$convertersourceModule.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source_module'],
        )!,
      ),
      titlePl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_pl'],
      )!,
      messagePl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_pl'],
      )!,
      deepLinkRoute: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deep_link_route'],
      ),
      isRead: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_read'],
      )!,
      isAcknowledged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_acknowledged'],
      )!,
      snoozedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}snoozed_until'],
      ),
      dedupKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dedup_key'],
      ),
    );
  }

  @override
  $AlertNotificationsTable createAlias(String alias) {
    return $AlertNotificationsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Severity, String, String> $convertertier =
      const EnumNameConverter<Severity>(Severity.values);
  static JsonTypeConverter2<AlertSource, String, String>
  $convertersourceModule = const EnumNameConverter<AlertSource>(
    AlertSource.values,
  );
}

class AlertNotificationsCompanion extends UpdateCompanion<AlertNotification> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<DateTime> createdAt;
  final Value<Severity> tier;
  final Value<AlertSource> sourceModule;
  final Value<String> titlePl;
  final Value<String> messagePl;
  final Value<String?> deepLinkRoute;
  final Value<bool> isRead;
  final Value<bool> isAcknowledged;
  final Value<DateTime?> snoozedUntil;
  final Value<String?> dedupKey;
  final Value<int> rowid;
  const AlertNotificationsCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.tier = const Value.absent(),
    this.sourceModule = const Value.absent(),
    this.titlePl = const Value.absent(),
    this.messagePl = const Value.absent(),
    this.deepLinkRoute = const Value.absent(),
    this.isRead = const Value.absent(),
    this.isAcknowledged = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.dedupKey = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AlertNotificationsCompanion.insert({
    required String id,
    required String aquariumId,
    required DateTime createdAt,
    required Severity tier,
    required AlertSource sourceModule,
    required String titlePl,
    required String messagePl,
    this.deepLinkRoute = const Value.absent(),
    required bool isRead,
    required bool isAcknowledged,
    this.snoozedUntil = const Value.absent(),
    this.dedupKey = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       createdAt = Value(createdAt),
       tier = Value(tier),
       sourceModule = Value(sourceModule),
       titlePl = Value(titlePl),
       messagePl = Value(messagePl),
       isRead = Value(isRead),
       isAcknowledged = Value(isAcknowledged);
  static Insertable<AlertNotification> custom({
    Expression<String>? id,
    Expression<String>? aquariumId,
    Expression<DateTime>? createdAt,
    Expression<String>? tier,
    Expression<String>? sourceModule,
    Expression<String>? titlePl,
    Expression<String>? messagePl,
    Expression<String>? deepLinkRoute,
    Expression<bool>? isRead,
    Expression<bool>? isAcknowledged,
    Expression<DateTime>? snoozedUntil,
    Expression<String>? dedupKey,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (aquariumId != null) 'aquarium_id': aquariumId,
      if (createdAt != null) 'created_at': createdAt,
      if (tier != null) 'tier': tier,
      if (sourceModule != null) 'source_module': sourceModule,
      if (titlePl != null) 'title_pl': titlePl,
      if (messagePl != null) 'message_pl': messagePl,
      if (deepLinkRoute != null) 'deep_link_route': deepLinkRoute,
      if (isRead != null) 'is_read': isRead,
      if (isAcknowledged != null) 'is_acknowledged': isAcknowledged,
      if (snoozedUntil != null) 'snoozed_until': snoozedUntil,
      if (dedupKey != null) 'dedup_key': dedupKey,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AlertNotificationsCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<DateTime>? createdAt,
    Value<Severity>? tier,
    Value<AlertSource>? sourceModule,
    Value<String>? titlePl,
    Value<String>? messagePl,
    Value<String?>? deepLinkRoute,
    Value<bool>? isRead,
    Value<bool>? isAcknowledged,
    Value<DateTime?>? snoozedUntil,
    Value<String?>? dedupKey,
    Value<int>? rowid,
  }) {
    return AlertNotificationsCompanion(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      createdAt: createdAt ?? this.createdAt,
      tier: tier ?? this.tier,
      sourceModule: sourceModule ?? this.sourceModule,
      titlePl: titlePl ?? this.titlePl,
      messagePl: messagePl ?? this.messagePl,
      deepLinkRoute: deepLinkRoute ?? this.deepLinkRoute,
      isRead: isRead ?? this.isRead,
      isAcknowledged: isAcknowledged ?? this.isAcknowledged,
      snoozedUntil: snoozedUntil ?? this.snoozedUntil,
      dedupKey: dedupKey ?? this.dedupKey,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (aquariumId.present) {
      map['aquarium_id'] = Variable<String>(aquariumId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (tier.present) {
      map['tier'] = Variable<String>(
        $AlertNotificationsTable.$convertertier.toSql(tier.value),
      );
    }
    if (sourceModule.present) {
      map['source_module'] = Variable<String>(
        $AlertNotificationsTable.$convertersourceModule.toSql(
          sourceModule.value,
        ),
      );
    }
    if (titlePl.present) {
      map['title_pl'] = Variable<String>(titlePl.value);
    }
    if (messagePl.present) {
      map['message_pl'] = Variable<String>(messagePl.value);
    }
    if (deepLinkRoute.present) {
      map['deep_link_route'] = Variable<String>(deepLinkRoute.value);
    }
    if (isRead.present) {
      map['is_read'] = Variable<bool>(isRead.value);
    }
    if (isAcknowledged.present) {
      map['is_acknowledged'] = Variable<bool>(isAcknowledged.value);
    }
    if (snoozedUntil.present) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil.value);
    }
    if (dedupKey.present) {
      map['dedup_key'] = Variable<String>(dedupKey.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlertNotificationsCompanion(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('createdAt: $createdAt, ')
          ..write('tier: $tier, ')
          ..write('sourceModule: $sourceModule, ')
          ..write('titlePl: $titlePl, ')
          ..write('messagePl: $messagePl, ')
          ..write('deepLinkRoute: $deepLinkRoute, ')
          ..write('isRead: $isRead, ')
          ..write('isAcknowledged: $isAcknowledged, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('dedupKey: $dedupKey, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$AlertNotificationInsertable implements Insertable<AlertNotification> {
  AlertNotification _object;
  _$AlertNotificationInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return AlertNotificationsCompanion(
      id: Value(_object.id),
      aquariumId: Value(_object.aquariumId),
      createdAt: Value(_object.createdAt),
      tier: Value(_object.tier),
      sourceModule: Value(_object.sourceModule),
      titlePl: Value(_object.titlePl),
      messagePl: Value(_object.messagePl),
      deepLinkRoute: Value(_object.deepLinkRoute),
      isRead: Value(_object.isRead),
      isAcknowledged: Value(_object.isAcknowledged),
      snoozedUntil: Value(_object.snoozedUntil),
      dedupKey: Value(_object.dedupKey),
    ).toColumns(false);
  }
}

extension AlertNotificationToInsertable on AlertNotification {
  _$AlertNotificationInsertable toInsertable() {
    return _$AlertNotificationInsertable(this);
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AquariumsTable aquariums = $AquariumsTable(this);
  late final $FishSpeciesTableTable fishSpeciesTable = $FishSpeciesTableTable(
    this,
  );
  late final $TankInhabitantsTable tankInhabitants = $TankInhabitantsTable(
    this,
  );
  late final $WaterReadingsTable waterReadings = $WaterReadingsTable(this);
  late final $VideoEventLogsTable videoEventLogs = $VideoEventLogsTable(this);
  late final $BehaviorSnapshotsTable behaviorSnapshots =
      $BehaviorSnapshotsTable(this);
  late final $AdvisorRecommendationsTable advisorRecommendations =
      $AdvisorRecommendationsTable(this);
  late final $SensorDevicesTable sensorDevices = $SensorDevicesTable(this);
  late final $SensorTodoItemsTable sensorTodoItems = $SensorTodoItemsTable(
    this,
  );
  late final $UserContextLogsTable userContextLogs = $UserContextLogsTable(
    this,
  );
  late final $AlertNotificationsTable alertNotifications =
      $AlertNotificationsTable(this);
  late final AquariumDao aquariumDao = AquariumDao(this as AppDatabase);
  late final SpeciesDao speciesDao = SpeciesDao(this as AppDatabase);
  late final InhabitantDao inhabitantDao = InhabitantDao(this as AppDatabase);
  late final WaterDao waterDao = WaterDao(this as AppDatabase);
  late final VideoEventDao videoEventDao = VideoEventDao(this as AppDatabase);
  late final BehaviorDao behaviorDao = BehaviorDao(this as AppDatabase);
  late final AdvisorDao advisorDao = AdvisorDao(this as AppDatabase);
  late final SensorDao sensorDao = SensorDao(this as AppDatabase);
  late final SensorTodoDao sensorTodoDao = SensorTodoDao(this as AppDatabase);
  late final ContextDao contextDao = ContextDao(this as AppDatabase);
  late final AlertDao alertDao = AlertDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    aquariums,
    fishSpeciesTable,
    tankInhabitants,
    waterReadings,
    videoEventLogs,
    behaviorSnapshots,
    advisorRecommendations,
    sensorDevices,
    sensorTodoItems,
    userContextLogs,
    alertNotifications,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'aquariums',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('tank_inhabitants', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'aquariums',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('water_readings', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'aquariums',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('video_event_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'aquariums',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('behavior_snapshots', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'aquariums',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('advisor_recommendations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'aquariums',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sensor_devices', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'aquariums',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sensor_todo_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'aquariums',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('user_context_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'aquariums',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('alert_notifications', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$AquariumsTableCreateCompanionBuilder = AquariumsCompanion Function({
  required String id,
  required String name,
  required TankType tankType,
  required double volumeLiters,
  required double lengthCm,
  required double widthCm,
  required double heightCm,
  required DateTime setupDate,
  required CyclingStatus cyclingStatus,
  required String filterDescription,
  required int heaterWattage,
  required bool co2Enabled,
  required double lightingHoursPerDay,
  required String substrateType,
  required PlantDensity plantDensity,
  required WaterSource waterSource,
  required String feedingSchedule,
  required CameraSourceMode cameraSourceMode,
  Value<String?> rtspUrl,
  required bool is24x7MonitoringEnabled,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$AquariumsTableUpdateCompanionBuilder = AquariumsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<TankType> tankType,
  Value<double> volumeLiters,
  Value<double> lengthCm,
  Value<double> widthCm,
  Value<double> heightCm,
  Value<DateTime> setupDate,
  Value<CyclingStatus> cyclingStatus,
  Value<String> filterDescription,
  Value<int> heaterWattage,
  Value<bool> co2Enabled,
  Value<double> lightingHoursPerDay,
  Value<String> substrateType,
  Value<PlantDensity> plantDensity,
  Value<WaterSource> waterSource,
  Value<String> feedingSchedule,
  Value<CameraSourceMode> cameraSourceMode,
  Value<String?> rtspUrl,
  Value<bool> is24x7MonitoringEnabled,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$AquariumsTableReferences
    extends BaseReferences<_$AppDatabase, $AquariumsTable, Aquarium> {
  $$AquariumsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TankInhabitantsTable, List<TankInhabitant>>
  _tankInhabitantsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tankInhabitants,
    aliasName: 'aquariums__id__tank_inhabitants__aquarium_id',
  );

  $$TankInhabitantsTableProcessedTableManager get tankInhabitantsRefs {
    final manager = $$TankInhabitantsTableTableManager(
      $_db,
      $_db.tankInhabitants,
    ).filter((f) => f.aquariumId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _tankInhabitantsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WaterReadingsTable, List<WaterReading>>
  _waterReadingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.waterReadings,
    aliasName: 'aquariums__id__water_readings__aquarium_id',
  );

  $$WaterReadingsTableProcessedTableManager get waterReadingsRefs {
    final manager = $$WaterReadingsTableTableManager(
      $_db,
      $_db.waterReadings,
    ).filter((f) => f.aquariumId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_waterReadingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VideoEventLogsTable, List<VideoEventLog>>
  _videoEventLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.videoEventLogs,
    aliasName: 'aquariums__id__video_event_logs__aquarium_id',
  );

  $$VideoEventLogsTableProcessedTableManager get videoEventLogsRefs {
    final manager = $$VideoEventLogsTableTableManager(
      $_db,
      $_db.videoEventLogs,
    ).filter((f) => f.aquariumId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_videoEventLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BehaviorSnapshotsTable, List<BehaviorSnapshot>>
  _behaviorSnapshotsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.behaviorSnapshots,
        aliasName: 'aquariums__id__behavior_snapshots__aquarium_id',
      );

  $$BehaviorSnapshotsTableProcessedTableManager get behaviorSnapshotsRefs {
    final manager = $$BehaviorSnapshotsTableTableManager(
      $_db,
      $_db.behaviorSnapshots,
    ).filter((f) => f.aquariumId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _behaviorSnapshotsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $AdvisorRecommendationsTable,
    List<AdvisorRecommendation>
  >
  _advisorRecommendationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.advisorRecommendations,
        aliasName: 'aquariums__id__advisor_recommendations__aquarium_id',
      );

  $$AdvisorRecommendationsTableProcessedTableManager
  get advisorRecommendationsRefs {
    final manager = $$AdvisorRecommendationsTableTableManager(
      $_db,
      $_db.advisorRecommendations,
    ).filter((f) => f.aquariumId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _advisorRecommendationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SensorDevicesTable, List<SensorDevice>>
  _sensorDevicesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sensorDevices,
    aliasName: 'aquariums__id__sensor_devices__aquarium_id',
  );

  $$SensorDevicesTableProcessedTableManager get sensorDevicesRefs {
    final manager = $$SensorDevicesTableTableManager(
      $_db,
      $_db.sensorDevices,
    ).filter((f) => f.aquariumId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sensorDevicesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SensorTodoItemsTable, List<SensorTodoItem>>
  _sensorTodoItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sensorTodoItems,
    aliasName: 'aquariums__id__sensor_todo_items__aquarium_id',
  );

  $$SensorTodoItemsTableProcessedTableManager get sensorTodoItemsRefs {
    final manager = $$SensorTodoItemsTableTableManager(
      $_db,
      $_db.sensorTodoItems,
    ).filter((f) => f.aquariumId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _sensorTodoItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$UserContextLogsTable, List<UserContextLog>>
  _userContextLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.userContextLogs,
    aliasName: 'aquariums__id__user_context_logs__aquarium_id',
  );

  $$UserContextLogsTableProcessedTableManager get userContextLogsRefs {
    final manager = $$UserContextLogsTableTableManager(
      $_db,
      $_db.userContextLogs,
    ).filter((f) => f.aquariumId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _userContextLogsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AlertNotificationsTable, List<AlertNotification>>
  _alertNotificationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.alertNotifications,
        aliasName: 'aquariums__id__alert_notifications__aquarium_id',
      );

  $$AlertNotificationsTableProcessedTableManager get alertNotificationsRefs {
    final manager = $$AlertNotificationsTableTableManager(
      $_db,
      $_db.alertNotifications,
    ).filter((f) => f.aquariumId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _alertNotificationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AquariumsTableFilterComposer
    extends Composer<_$AppDatabase, $AquariumsTable> {
  $$AquariumsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TankType, TankType, String> get tankType =>
      $composableBuilder(
        column: $table.tankType,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get volumeLiters => $composableBuilder(
    column: $table.volumeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lengthCm => $composableBuilder(
    column: $table.lengthCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get widthCm => $composableBuilder(
    column: $table.widthCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get setupDate => $composableBuilder(
    column: $table.setupDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CyclingStatus, CyclingStatus, String>
  get cyclingStatus => $composableBuilder(
    column: $table.cyclingStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get filterDescription => $composableBuilder(
    column: $table.filterDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get heaterWattage => $composableBuilder(
    column: $table.heaterWattage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get co2Enabled => $composableBuilder(
    column: $table.co2Enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lightingHoursPerDay => $composableBuilder(
    column: $table.lightingHoursPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get substrateType => $composableBuilder(
    column: $table.substrateType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PlantDensity, PlantDensity, String>
  get plantDensity => $composableBuilder(
    column: $table.plantDensity,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<WaterSource, WaterSource, String>
  get waterSource => $composableBuilder(
    column: $table.waterSource,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get feedingSchedule => $composableBuilder(
    column: $table.feedingSchedule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CameraSourceMode, CameraSourceMode, String>
  get cameraSourceMode => $composableBuilder(
    column: $table.cameraSourceMode,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get rtspUrl => $composableBuilder(
    column: $table.rtspUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get is24x7MonitoringEnabled => $composableBuilder(
    column: $table.is24x7MonitoringEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> tankInhabitantsRefs(
    Expression<bool> Function($$TankInhabitantsTableFilterComposer f) f,
  ) {
    final $$TankInhabitantsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tankInhabitants,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TankInhabitantsTableFilterComposer(
            $db: $db,
            $table: $db.tankInhabitants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> waterReadingsRefs(
    Expression<bool> Function($$WaterReadingsTableFilterComposer f) f,
  ) {
    final $$WaterReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.waterReadings,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WaterReadingsTableFilterComposer(
            $db: $db,
            $table: $db.waterReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> videoEventLogsRefs(
    Expression<bool> Function($$VideoEventLogsTableFilterComposer f) f,
  ) {
    final $$VideoEventLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoEventLogs,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoEventLogsTableFilterComposer(
            $db: $db,
            $table: $db.videoEventLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> behaviorSnapshotsRefs(
    Expression<bool> Function($$BehaviorSnapshotsTableFilterComposer f) f,
  ) {
    final $$BehaviorSnapshotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.behaviorSnapshots,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BehaviorSnapshotsTableFilterComposer(
            $db: $db,
            $table: $db.behaviorSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> advisorRecommendationsRefs(
    Expression<bool> Function($$AdvisorRecommendationsTableFilterComposer f) f,
  ) {
    final $$AdvisorRecommendationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.advisorRecommendations,
          getReferencedColumn: (t) => t.aquariumId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AdvisorRecommendationsTableFilterComposer(
                $db: $db,
                $table: $db.advisorRecommendations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> sensorDevicesRefs(
    Expression<bool> Function($$SensorDevicesTableFilterComposer f) f,
  ) {
    final $$SensorDevicesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sensorDevices,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SensorDevicesTableFilterComposer(
            $db: $db,
            $table: $db.sensorDevices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sensorTodoItemsRefs(
    Expression<bool> Function($$SensorTodoItemsTableFilterComposer f) f,
  ) {
    final $$SensorTodoItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sensorTodoItems,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SensorTodoItemsTableFilterComposer(
            $db: $db,
            $table: $db.sensorTodoItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> userContextLogsRefs(
    Expression<bool> Function($$UserContextLogsTableFilterComposer f) f,
  ) {
    final $$UserContextLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userContextLogs,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserContextLogsTableFilterComposer(
            $db: $db,
            $table: $db.userContextLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> alertNotificationsRefs(
    Expression<bool> Function($$AlertNotificationsTableFilterComposer f) f,
  ) {
    final $$AlertNotificationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.alertNotifications,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlertNotificationsTableFilterComposer(
            $db: $db,
            $table: $db.alertNotifications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AquariumsTableOrderingComposer
    extends Composer<_$AppDatabase, $AquariumsTable> {
  $$AquariumsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tankType => $composableBuilder(
    column: $table.tankType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volumeLiters => $composableBuilder(
    column: $table.volumeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lengthCm => $composableBuilder(
    column: $table.lengthCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get widthCm => $composableBuilder(
    column: $table.widthCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get setupDate => $composableBuilder(
    column: $table.setupDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cyclingStatus => $composableBuilder(
    column: $table.cyclingStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filterDescription => $composableBuilder(
    column: $table.filterDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get heaterWattage => $composableBuilder(
    column: $table.heaterWattage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get co2Enabled => $composableBuilder(
    column: $table.co2Enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lightingHoursPerDay => $composableBuilder(
    column: $table.lightingHoursPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get substrateType => $composableBuilder(
    column: $table.substrateType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plantDensity => $composableBuilder(
    column: $table.plantDensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get waterSource => $composableBuilder(
    column: $table.waterSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feedingSchedule => $composableBuilder(
    column: $table.feedingSchedule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cameraSourceMode => $composableBuilder(
    column: $table.cameraSourceMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rtspUrl => $composableBuilder(
    column: $table.rtspUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get is24x7MonitoringEnabled => $composableBuilder(
    column: $table.is24x7MonitoringEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AquariumsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AquariumsTable> {
  $$AquariumsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TankType, String> get tankType =>
      $composableBuilder(column: $table.tankType, builder: (column) => column);

  GeneratedColumn<double> get volumeLiters => $composableBuilder(
    column: $table.volumeLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lengthCm =>
      $composableBuilder(column: $table.lengthCm, builder: (column) => column);

  GeneratedColumn<double> get widthCm =>
      $composableBuilder(column: $table.widthCm, builder: (column) => column);

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<DateTime> get setupDate =>
      $composableBuilder(column: $table.setupDate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CyclingStatus, String> get cyclingStatus =>
      $composableBuilder(
        column: $table.cyclingStatus,
        builder: (column) => column,
      );

  GeneratedColumn<String> get filterDescription => $composableBuilder(
    column: $table.filterDescription,
    builder: (column) => column,
  );

  GeneratedColumn<int> get heaterWattage => $composableBuilder(
    column: $table.heaterWattage,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get co2Enabled => $composableBuilder(
    column: $table.co2Enabled,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lightingHoursPerDay => $composableBuilder(
    column: $table.lightingHoursPerDay,
    builder: (column) => column,
  );

  GeneratedColumn<String> get substrateType => $composableBuilder(
    column: $table.substrateType,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<PlantDensity, String> get plantDensity =>
      $composableBuilder(
        column: $table.plantDensity,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<WaterSource, String> get waterSource =>
      $composableBuilder(
        column: $table.waterSource,
        builder: (column) => column,
      );

  GeneratedColumn<String> get feedingSchedule => $composableBuilder(
    column: $table.feedingSchedule,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<CameraSourceMode, String>
  get cameraSourceMode => $composableBuilder(
    column: $table.cameraSourceMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rtspUrl =>
      $composableBuilder(column: $table.rtspUrl, builder: (column) => column);

  GeneratedColumn<bool> get is24x7MonitoringEnabled => $composableBuilder(
    column: $table.is24x7MonitoringEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> tankInhabitantsRefs<T extends Object>(
    Expression<T> Function($$TankInhabitantsTableAnnotationComposer a) f,
  ) {
    final $$TankInhabitantsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tankInhabitants,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TankInhabitantsTableAnnotationComposer(
            $db: $db,
            $table: $db.tankInhabitants,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> waterReadingsRefs<T extends Object>(
    Expression<T> Function($$WaterReadingsTableAnnotationComposer a) f,
  ) {
    final $$WaterReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.waterReadings,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WaterReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.waterReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> videoEventLogsRefs<T extends Object>(
    Expression<T> Function($$VideoEventLogsTableAnnotationComposer a) f,
  ) {
    final $$VideoEventLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoEventLogs,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoEventLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.videoEventLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> behaviorSnapshotsRefs<T extends Object>(
    Expression<T> Function($$BehaviorSnapshotsTableAnnotationComposer a) f,
  ) {
    final $$BehaviorSnapshotsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.behaviorSnapshots,
          getReferencedColumn: (t) => t.aquariumId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$BehaviorSnapshotsTableAnnotationComposer(
                $db: $db,
                $table: $db.behaviorSnapshots,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> advisorRecommendationsRefs<T extends Object>(
    Expression<T> Function($$AdvisorRecommendationsTableAnnotationComposer a) f,
  ) {
    final $$AdvisorRecommendationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.advisorRecommendations,
          getReferencedColumn: (t) => t.aquariumId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AdvisorRecommendationsTableAnnotationComposer(
                $db: $db,
                $table: $db.advisorRecommendations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> sensorDevicesRefs<T extends Object>(
    Expression<T> Function($$SensorDevicesTableAnnotationComposer a) f,
  ) {
    final $$SensorDevicesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sensorDevices,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SensorDevicesTableAnnotationComposer(
            $db: $db,
            $table: $db.sensorDevices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sensorTodoItemsRefs<T extends Object>(
    Expression<T> Function($$SensorTodoItemsTableAnnotationComposer a) f,
  ) {
    final $$SensorTodoItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sensorTodoItems,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SensorTodoItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.sensorTodoItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> userContextLogsRefs<T extends Object>(
    Expression<T> Function($$UserContextLogsTableAnnotationComposer a) f,
  ) {
    final $$UserContextLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userContextLogs,
      getReferencedColumn: (t) => t.aquariumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserContextLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.userContextLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> alertNotificationsRefs<T extends Object>(
    Expression<T> Function($$AlertNotificationsTableAnnotationComposer a) f,
  ) {
    final $$AlertNotificationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.alertNotifications,
          getReferencedColumn: (t) => t.aquariumId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AlertNotificationsTableAnnotationComposer(
                $db: $db,
                $table: $db.alertNotifications,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$AquariumsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AquariumsTable,
          Aquarium,
          $$AquariumsTableFilterComposer,
          $$AquariumsTableOrderingComposer,
          $$AquariumsTableAnnotationComposer,
          $$AquariumsTableCreateCompanionBuilder,
          $$AquariumsTableUpdateCompanionBuilder,
          (Aquarium, $$AquariumsTableReferences),
          Aquarium,
          PrefetchHooks Function({
            bool tankInhabitantsRefs,
            bool waterReadingsRefs,
            bool videoEventLogsRefs,
            bool behaviorSnapshotsRefs,
            bool advisorRecommendationsRefs,
            bool sensorDevicesRefs,
            bool sensorTodoItemsRefs,
            bool userContextLogsRefs,
            bool alertNotificationsRefs,
          })
        > {
  $$AquariumsTableTableManager(_$AppDatabase db, $AquariumsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AquariumsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AquariumsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AquariumsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<TankType> tankType = const Value.absent(),
                Value<double> volumeLiters = const Value.absent(),
                Value<double> lengthCm = const Value.absent(),
                Value<double> widthCm = const Value.absent(),
                Value<double> heightCm = const Value.absent(),
                Value<DateTime> setupDate = const Value.absent(),
                Value<CyclingStatus> cyclingStatus = const Value.absent(),
                Value<String> filterDescription = const Value.absent(),
                Value<int> heaterWattage = const Value.absent(),
                Value<bool> co2Enabled = const Value.absent(),
                Value<double> lightingHoursPerDay = const Value.absent(),
                Value<String> substrateType = const Value.absent(),
                Value<PlantDensity> plantDensity = const Value.absent(),
                Value<WaterSource> waterSource = const Value.absent(),
                Value<String> feedingSchedule = const Value.absent(),
                Value<CameraSourceMode> cameraSourceMode = const Value.absent(),
                Value<String?> rtspUrl = const Value.absent(),
                Value<bool> is24x7MonitoringEnabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AquariumsCompanion(
                id: id,
                name: name,
                tankType: tankType,
                volumeLiters: volumeLiters,
                lengthCm: lengthCm,
                widthCm: widthCm,
                heightCm: heightCm,
                setupDate: setupDate,
                cyclingStatus: cyclingStatus,
                filterDescription: filterDescription,
                heaterWattage: heaterWattage,
                co2Enabled: co2Enabled,
                lightingHoursPerDay: lightingHoursPerDay,
                substrateType: substrateType,
                plantDensity: plantDensity,
                waterSource: waterSource,
                feedingSchedule: feedingSchedule,
                cameraSourceMode: cameraSourceMode,
                rtspUrl: rtspUrl,
                is24x7MonitoringEnabled: is24x7MonitoringEnabled,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required TankType tankType,
                required double volumeLiters,
                required double lengthCm,
                required double widthCm,
                required double heightCm,
                required DateTime setupDate,
                required CyclingStatus cyclingStatus,
                required String filterDescription,
                required int heaterWattage,
                required bool co2Enabled,
                required double lightingHoursPerDay,
                required String substrateType,
                required PlantDensity plantDensity,
                required WaterSource waterSource,
                required String feedingSchedule,
                required CameraSourceMode cameraSourceMode,
                Value<String?> rtspUrl = const Value.absent(),
                required bool is24x7MonitoringEnabled,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => AquariumsCompanion.insert(
                id: id,
                name: name,
                tankType: tankType,
                volumeLiters: volumeLiters,
                lengthCm: lengthCm,
                widthCm: widthCm,
                heightCm: heightCm,
                setupDate: setupDate,
                cyclingStatus: cyclingStatus,
                filterDescription: filterDescription,
                heaterWattage: heaterWattage,
                co2Enabled: co2Enabled,
                lightingHoursPerDay: lightingHoursPerDay,
                substrateType: substrateType,
                plantDensity: plantDensity,
                waterSource: waterSource,
                feedingSchedule: feedingSchedule,
                cameraSourceMode: cameraSourceMode,
                rtspUrl: rtspUrl,
                is24x7MonitoringEnabled: is24x7MonitoringEnabled,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AquariumsTable, Aquarium>(table),
                  $$AquariumsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                tankInhabitantsRefs = false,
                waterReadingsRefs = false,
                videoEventLogsRefs = false,
                behaviorSnapshotsRefs = false,
                advisorRecommendationsRefs = false,
                sensorDevicesRefs = false,
                sensorTodoItemsRefs = false,
                userContextLogsRefs = false,
                alertNotificationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (tankInhabitantsRefs) db.tankInhabitants,
                    if (waterReadingsRefs) db.waterReadings,
                    if (videoEventLogsRefs) db.videoEventLogs,
                    if (behaviorSnapshotsRefs) db.behaviorSnapshots,
                    if (advisorRecommendationsRefs) db.advisorRecommendations,
                    if (sensorDevicesRefs) db.sensorDevices,
                    if (sensorTodoItemsRefs) db.sensorTodoItems,
                    if (userContextLogsRefs) db.userContextLogs,
                    if (alertNotificationsRefs) db.alertNotifications,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (tankInhabitantsRefs)
                        await $_getPrefetchedDataByColumns<
                          Aquarium,
                          $AquariumsTable,
                          TankInhabitant,
                          $TankInhabitantsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AquariumsTableReferences
                              ._tankInhabitantsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AquariumsTableReferences(
                                db,
                                table,
                                p0,
                              ).tankInhabitantsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'aquarium_id',
                          typedResults: items,
                        ),
                      if (waterReadingsRefs)
                        await $_getPrefetchedDataByColumns<
                          Aquarium,
                          $AquariumsTable,
                          WaterReading,
                          $WaterReadingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AquariumsTableReferences
                              ._waterReadingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AquariumsTableReferences(
                                db,
                                table,
                                p0,
                              ).waterReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'aquarium_id',
                          typedResults: items,
                        ),
                      if (videoEventLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          Aquarium,
                          $AquariumsTable,
                          VideoEventLog,
                          $VideoEventLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AquariumsTableReferences
                              ._videoEventLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AquariumsTableReferences(
                                db,
                                table,
                                p0,
                              ).videoEventLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'aquarium_id',
                          typedResults: items,
                        ),
                      if (behaviorSnapshotsRefs)
                        await $_getPrefetchedDataByColumns<
                          Aquarium,
                          $AquariumsTable,
                          BehaviorSnapshot,
                          $BehaviorSnapshotsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AquariumsTableReferences
                              ._behaviorSnapshotsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AquariumsTableReferences(
                                db,
                                table,
                                p0,
                              ).behaviorSnapshotsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'aquarium_id',
                          typedResults: items,
                        ),
                      if (advisorRecommendationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Aquarium,
                          $AquariumsTable,
                          AdvisorRecommendation,
                          $AdvisorRecommendationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AquariumsTableReferences
                              ._advisorRecommendationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AquariumsTableReferences(
                                db,
                                table,
                                p0,
                              ).advisorRecommendationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'aquarium_id',
                          typedResults: items,
                        ),
                      if (sensorDevicesRefs)
                        await $_getPrefetchedDataByColumns<
                          Aquarium,
                          $AquariumsTable,
                          SensorDevice,
                          $SensorDevicesTable
                        >(
                          currentTable: table,
                          referencedTable: $$AquariumsTableReferences
                              ._sensorDevicesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AquariumsTableReferences(
                                db,
                                table,
                                p0,
                              ).sensorDevicesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'aquarium_id',
                          typedResults: items,
                        ),
                      if (sensorTodoItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Aquarium,
                          $AquariumsTable,
                          SensorTodoItem,
                          $SensorTodoItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AquariumsTableReferences
                              ._sensorTodoItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AquariumsTableReferences(
                                db,
                                table,
                                p0,
                              ).sensorTodoItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'aquarium_id',
                          typedResults: items,
                        ),
                      if (userContextLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          Aquarium,
                          $AquariumsTable,
                          UserContextLog,
                          $UserContextLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AquariumsTableReferences
                              ._userContextLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AquariumsTableReferences(
                                db,
                                table,
                                p0,
                              ).userContextLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'aquarium_id',
                          typedResults: items,
                        ),
                      if (alertNotificationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Aquarium,
                          $AquariumsTable,
                          AlertNotification,
                          $AlertNotificationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AquariumsTableReferences
                              ._alertNotificationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AquariumsTableReferences(
                                db,
                                table,
                                p0,
                              ).alertNotificationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'aquarium_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AquariumsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AquariumsTable,
      Aquarium,
      $$AquariumsTableFilterComposer,
      $$AquariumsTableOrderingComposer,
      $$AquariumsTableAnnotationComposer,
      $$AquariumsTableCreateCompanionBuilder,
      $$AquariumsTableUpdateCompanionBuilder,
      (Aquarium, $$AquariumsTableReferences),
      Aquarium,
      PrefetchHooks Function({
        bool tankInhabitantsRefs,
        bool waterReadingsRefs,
        bool videoEventLogsRefs,
        bool behaviorSnapshotsRefs,
        bool advisorRecommendationsRefs,
        bool sensorDevicesRefs,
        bool sensorTodoItemsRefs,
        bool userContextLogsRefs,
        bool alertNotificationsRefs,
      })
    >;
typedef $$FishSpeciesTableTableCreateCompanionBuilder =
    FishSpeciesTableCompanion Function({
      required String id,
      required String polishName,
      required String scientificName,
      required SpeciesCategory category,
      required WaterType waterType,
      required int minTankLiters,
      required double tempMinC,
      required double tempMaxC,
      required double phMin,
      required double phMax,
      required double ghMin,
      required double ghMax,
      required Temperament temperament,
      required SwimmingZone swimmingZone,
      required int minSchoolSize,
      required double maxLengthCm,
      required double bioloadScore,
      required CareDifficulty careDifficulty,
      required String diet,
      required bool invertebrateSafe,
      required bool plantSafe,
      required String compatibilityNotesPl,
      Value<bool> finNipper,
      Value<bool> longFinned,
      Value<bool> medicationSensitive,
      Value<int> rowid,
    });
typedef $$FishSpeciesTableTableUpdateCompanionBuilder =
    FishSpeciesTableCompanion Function({
      Value<String> id,
      Value<String> polishName,
      Value<String> scientificName,
      Value<SpeciesCategory> category,
      Value<WaterType> waterType,
      Value<int> minTankLiters,
      Value<double> tempMinC,
      Value<double> tempMaxC,
      Value<double> phMin,
      Value<double> phMax,
      Value<double> ghMin,
      Value<double> ghMax,
      Value<Temperament> temperament,
      Value<SwimmingZone> swimmingZone,
      Value<int> minSchoolSize,
      Value<double> maxLengthCm,
      Value<double> bioloadScore,
      Value<CareDifficulty> careDifficulty,
      Value<String> diet,
      Value<bool> invertebrateSafe,
      Value<bool> plantSafe,
      Value<String> compatibilityNotesPl,
      Value<bool> finNipper,
      Value<bool> longFinned,
      Value<bool> medicationSensitive,
      Value<int> rowid,
    });

class $$FishSpeciesTableTableFilterComposer
    extends Composer<_$AppDatabase, $FishSpeciesTableTable> {
  $$FishSpeciesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get polishName => $composableBuilder(
    column: $table.polishName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SpeciesCategory, SpeciesCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<WaterType, WaterType, String> get waterType =>
      $composableBuilder(
        column: $table.waterType,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get minTankLiters => $composableBuilder(
    column: $table.minTankLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tempMinC => $composableBuilder(
    column: $table.tempMinC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tempMaxC => $composableBuilder(
    column: $table.tempMaxC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get phMin => $composableBuilder(
    column: $table.phMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get phMax => $composableBuilder(
    column: $table.phMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ghMin => $composableBuilder(
    column: $table.ghMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ghMax => $composableBuilder(
    column: $table.ghMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Temperament, Temperament, String>
  get temperament => $composableBuilder(
    column: $table.temperament,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<SwimmingZone, SwimmingZone, String>
  get swimmingZone => $composableBuilder(
    column: $table.swimmingZone,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get minSchoolSize => $composableBuilder(
    column: $table.minSchoolSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxLengthCm => $composableBuilder(
    column: $table.maxLengthCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bioloadScore => $composableBuilder(
    column: $table.bioloadScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CareDifficulty, CareDifficulty, String>
  get careDifficulty => $composableBuilder(
    column: $table.careDifficulty,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get diet => $composableBuilder(
    column: $table.diet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get invertebrateSafe => $composableBuilder(
    column: $table.invertebrateSafe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get plantSafe => $composableBuilder(
    column: $table.plantSafe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get compatibilityNotesPl => $composableBuilder(
    column: $table.compatibilityNotesPl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get finNipper => $composableBuilder(
    column: $table.finNipper,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get longFinned => $composableBuilder(
    column: $table.longFinned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get medicationSensitive => $composableBuilder(
    column: $table.medicationSensitive,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FishSpeciesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FishSpeciesTableTable> {
  $$FishSpeciesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get polishName => $composableBuilder(
    column: $table.polishName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get waterType => $composableBuilder(
    column: $table.waterType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minTankLiters => $composableBuilder(
    column: $table.minTankLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tempMinC => $composableBuilder(
    column: $table.tempMinC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tempMaxC => $composableBuilder(
    column: $table.tempMaxC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get phMin => $composableBuilder(
    column: $table.phMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get phMax => $composableBuilder(
    column: $table.phMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ghMin => $composableBuilder(
    column: $table.ghMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ghMax => $composableBuilder(
    column: $table.ghMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get temperament => $composableBuilder(
    column: $table.temperament,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get swimmingZone => $composableBuilder(
    column: $table.swimmingZone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minSchoolSize => $composableBuilder(
    column: $table.minSchoolSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxLengthCm => $composableBuilder(
    column: $table.maxLengthCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bioloadScore => $composableBuilder(
    column: $table.bioloadScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get careDifficulty => $composableBuilder(
    column: $table.careDifficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diet => $composableBuilder(
    column: $table.diet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get invertebrateSafe => $composableBuilder(
    column: $table.invertebrateSafe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get plantSafe => $composableBuilder(
    column: $table.plantSafe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get compatibilityNotesPl => $composableBuilder(
    column: $table.compatibilityNotesPl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get finNipper => $composableBuilder(
    column: $table.finNipper,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get longFinned => $composableBuilder(
    column: $table.longFinned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get medicationSensitive => $composableBuilder(
    column: $table.medicationSensitive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FishSpeciesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FishSpeciesTableTable> {
  $$FishSpeciesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get polishName => $composableBuilder(
    column: $table.polishName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<SpeciesCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumnWithTypeConverter<WaterType, String> get waterType =>
      $composableBuilder(column: $table.waterType, builder: (column) => column);

  GeneratedColumn<int> get minTankLiters => $composableBuilder(
    column: $table.minTankLiters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get tempMinC =>
      $composableBuilder(column: $table.tempMinC, builder: (column) => column);

  GeneratedColumn<double> get tempMaxC =>
      $composableBuilder(column: $table.tempMaxC, builder: (column) => column);

  GeneratedColumn<double> get phMin =>
      $composableBuilder(column: $table.phMin, builder: (column) => column);

  GeneratedColumn<double> get phMax =>
      $composableBuilder(column: $table.phMax, builder: (column) => column);

  GeneratedColumn<double> get ghMin =>
      $composableBuilder(column: $table.ghMin, builder: (column) => column);

  GeneratedColumn<double> get ghMax =>
      $composableBuilder(column: $table.ghMax, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Temperament, String> get temperament =>
      $composableBuilder(
        column: $table.temperament,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<SwimmingZone, String> get swimmingZone =>
      $composableBuilder(
        column: $table.swimmingZone,
        builder: (column) => column,
      );

  GeneratedColumn<int> get minSchoolSize => $composableBuilder(
    column: $table.minSchoolSize,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxLengthCm => $composableBuilder(
    column: $table.maxLengthCm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bioloadScore => $composableBuilder(
    column: $table.bioloadScore,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<CareDifficulty, String> get careDifficulty =>
      $composableBuilder(
        column: $table.careDifficulty,
        builder: (column) => column,
      );

  GeneratedColumn<String> get diet =>
      $composableBuilder(column: $table.diet, builder: (column) => column);

  GeneratedColumn<bool> get invertebrateSafe => $composableBuilder(
    column: $table.invertebrateSafe,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get plantSafe =>
      $composableBuilder(column: $table.plantSafe, builder: (column) => column);

  GeneratedColumn<String> get compatibilityNotesPl => $composableBuilder(
    column: $table.compatibilityNotesPl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get finNipper =>
      $composableBuilder(column: $table.finNipper, builder: (column) => column);

  GeneratedColumn<bool> get longFinned => $composableBuilder(
    column: $table.longFinned,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get medicationSensitive => $composableBuilder(
    column: $table.medicationSensitive,
    builder: (column) => column,
  );
}

class $$FishSpeciesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FishSpeciesTableTable,
          FishSpecies,
          $$FishSpeciesTableTableFilterComposer,
          $$FishSpeciesTableTableOrderingComposer,
          $$FishSpeciesTableTableAnnotationComposer,
          $$FishSpeciesTableTableCreateCompanionBuilder,
          $$FishSpeciesTableTableUpdateCompanionBuilder,
          (
            FishSpecies,
            BaseReferences<_$AppDatabase, $FishSpeciesTableTable, FishSpecies>,
          ),
          FishSpecies,
          PrefetchHooks Function()
        > {
  $$FishSpeciesTableTableTableManager(
    _$AppDatabase db,
    $FishSpeciesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FishSpeciesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FishSpeciesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FishSpeciesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> polishName = const Value.absent(),
                Value<String> scientificName = const Value.absent(),
                Value<SpeciesCategory> category = const Value.absent(),
                Value<WaterType> waterType = const Value.absent(),
                Value<int> minTankLiters = const Value.absent(),
                Value<double> tempMinC = const Value.absent(),
                Value<double> tempMaxC = const Value.absent(),
                Value<double> phMin = const Value.absent(),
                Value<double> phMax = const Value.absent(),
                Value<double> ghMin = const Value.absent(),
                Value<double> ghMax = const Value.absent(),
                Value<Temperament> temperament = const Value.absent(),
                Value<SwimmingZone> swimmingZone = const Value.absent(),
                Value<int> minSchoolSize = const Value.absent(),
                Value<double> maxLengthCm = const Value.absent(),
                Value<double> bioloadScore = const Value.absent(),
                Value<CareDifficulty> careDifficulty = const Value.absent(),
                Value<String> diet = const Value.absent(),
                Value<bool> invertebrateSafe = const Value.absent(),
                Value<bool> plantSafe = const Value.absent(),
                Value<String> compatibilityNotesPl = const Value.absent(),
                Value<bool> finNipper = const Value.absent(),
                Value<bool> longFinned = const Value.absent(),
                Value<bool> medicationSensitive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FishSpeciesTableCompanion(
                id: id,
                polishName: polishName,
                scientificName: scientificName,
                category: category,
                waterType: waterType,
                minTankLiters: minTankLiters,
                tempMinC: tempMinC,
                tempMaxC: tempMaxC,
                phMin: phMin,
                phMax: phMax,
                ghMin: ghMin,
                ghMax: ghMax,
                temperament: temperament,
                swimmingZone: swimmingZone,
                minSchoolSize: minSchoolSize,
                maxLengthCm: maxLengthCm,
                bioloadScore: bioloadScore,
                careDifficulty: careDifficulty,
                diet: diet,
                invertebrateSafe: invertebrateSafe,
                plantSafe: plantSafe,
                compatibilityNotesPl: compatibilityNotesPl,
                finNipper: finNipper,
                longFinned: longFinned,
                medicationSensitive: medicationSensitive,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String polishName,
                required String scientificName,
                required SpeciesCategory category,
                required WaterType waterType,
                required int minTankLiters,
                required double tempMinC,
                required double tempMaxC,
                required double phMin,
                required double phMax,
                required double ghMin,
                required double ghMax,
                required Temperament temperament,
                required SwimmingZone swimmingZone,
                required int minSchoolSize,
                required double maxLengthCm,
                required double bioloadScore,
                required CareDifficulty careDifficulty,
                required String diet,
                required bool invertebrateSafe,
                required bool plantSafe,
                required String compatibilityNotesPl,
                Value<bool> finNipper = const Value.absent(),
                Value<bool> longFinned = const Value.absent(),
                Value<bool> medicationSensitive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FishSpeciesTableCompanion.insert(
                id: id,
                polishName: polishName,
                scientificName: scientificName,
                category: category,
                waterType: waterType,
                minTankLiters: minTankLiters,
                tempMinC: tempMinC,
                tempMaxC: tempMaxC,
                phMin: phMin,
                phMax: phMax,
                ghMin: ghMin,
                ghMax: ghMax,
                temperament: temperament,
                swimmingZone: swimmingZone,
                minSchoolSize: minSchoolSize,
                maxLengthCm: maxLengthCm,
                bioloadScore: bioloadScore,
                careDifficulty: careDifficulty,
                diet: diet,
                invertebrateSafe: invertebrateSafe,
                plantSafe: plantSafe,
                compatibilityNotesPl: compatibilityNotesPl,
                finNipper: finNipper,
                longFinned: longFinned,
                medicationSensitive: medicationSensitive,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FishSpeciesTableTable, FishSpecies>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FishSpeciesTableTable,
                    FishSpecies
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FishSpeciesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FishSpeciesTableTable,
      FishSpecies,
      $$FishSpeciesTableTableFilterComposer,
      $$FishSpeciesTableTableOrderingComposer,
      $$FishSpeciesTableTableAnnotationComposer,
      $$FishSpeciesTableTableCreateCompanionBuilder,
      $$FishSpeciesTableTableUpdateCompanionBuilder,
      (
        FishSpecies,
        BaseReferences<_$AppDatabase, $FishSpeciesTableTable, FishSpecies>,
      ),
      FishSpecies,
      PrefetchHooks Function()
    >;
typedef $$TankInhabitantsTableCreateCompanionBuilder =
    TankInhabitantsCompanion Function({
      required String id,
      required String aquariumId,
      required String speciesId,
      required int quantity,
      required DateTime addedAt,
      required DiscoverySource discoverySource,
      Value<double?> detectionConfidence,
      required HealthState healthState,
      Value<String> notes,
      Value<int> rowid,
    });
typedef $$TankInhabitantsTableUpdateCompanionBuilder =
    TankInhabitantsCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<String> speciesId,
      Value<int> quantity,
      Value<DateTime> addedAt,
      Value<DiscoverySource> discoverySource,
      Value<double?> detectionConfidence,
      Value<HealthState> healthState,
      Value<String> notes,
      Value<int> rowid,
    });

final class $$TankInhabitantsTableReferences
    extends
        BaseReferences<_$AppDatabase, $TankInhabitantsTable, TankInhabitant> {
  $$TankInhabitantsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AquariumsTable _aquariumIdTable(_$AppDatabase db) =>
      db.aquariums.createAlias('tank_inhabitants__aquarium_id__aquariums__id');

  $$AquariumsTableProcessedTableManager get aquariumId {
    final $_column = $_itemColumn<String>('aquarium_id')!;

    final manager = $$AquariumsTableTableManager(
      $_db,
      $_db.aquariums,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_aquariumIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TankInhabitantsTableFilterComposer
    extends Composer<_$AppDatabase, $TankInhabitantsTable> {
  $$TankInhabitantsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DiscoverySource, DiscoverySource, String>
  get discoverySource => $composableBuilder(
    column: $table.discoverySource,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get detectionConfidence => $composableBuilder(
    column: $table.detectionConfidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<HealthState, HealthState, String>
  get healthState => $composableBuilder(
    column: $table.healthState,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$AquariumsTableFilterComposer get aquariumId {
    final $$AquariumsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableFilterComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TankInhabitantsTableOrderingComposer
    extends Composer<_$AppDatabase, $TankInhabitantsTable> {
  $$TankInhabitantsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get discoverySource => $composableBuilder(
    column: $table.discoverySource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get detectionConfidence => $composableBuilder(
    column: $table.detectionConfidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthState => $composableBuilder(
    column: $table.healthState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$AquariumsTableOrderingComposer get aquariumId {
    final $$AquariumsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableOrderingComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TankInhabitantsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TankInhabitantsTable> {
  $$TankInhabitantsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get speciesId =>
      $composableBuilder(column: $table.speciesId, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DiscoverySource, String>
  get discoverySource => $composableBuilder(
    column: $table.discoverySource,
    builder: (column) => column,
  );

  GeneratedColumn<double> get detectionConfidence => $composableBuilder(
    column: $table.detectionConfidence,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<HealthState, String> get healthState =>
      $composableBuilder(
        column: $table.healthState,
        builder: (column) => column,
      );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$AquariumsTableAnnotationComposer get aquariumId {
    final $$AquariumsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableAnnotationComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TankInhabitantsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TankInhabitantsTable,
          TankInhabitant,
          $$TankInhabitantsTableFilterComposer,
          $$TankInhabitantsTableOrderingComposer,
          $$TankInhabitantsTableAnnotationComposer,
          $$TankInhabitantsTableCreateCompanionBuilder,
          $$TankInhabitantsTableUpdateCompanionBuilder,
          (TankInhabitant, $$TankInhabitantsTableReferences),
          TankInhabitant,
          PrefetchHooks Function({bool aquariumId})
        > {
  $$TankInhabitantsTableTableManager(
    _$AppDatabase db,
    $TankInhabitantsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TankInhabitantsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TankInhabitantsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TankInhabitantsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<String> speciesId = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<DiscoverySource> discoverySource = const Value.absent(),
                Value<double?> detectionConfidence = const Value.absent(),
                Value<HealthState> healthState = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TankInhabitantsCompanion(
                id: id,
                aquariumId: aquariumId,
                speciesId: speciesId,
                quantity: quantity,
                addedAt: addedAt,
                discoverySource: discoverySource,
                detectionConfidence: detectionConfidence,
                healthState: healthState,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required String speciesId,
                required int quantity,
                required DateTime addedAt,
                required DiscoverySource discoverySource,
                Value<double?> detectionConfidence = const Value.absent(),
                required HealthState healthState,
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TankInhabitantsCompanion.insert(
                id: id,
                aquariumId: aquariumId,
                speciesId: speciesId,
                quantity: quantity,
                addedAt: addedAt,
                discoverySource: discoverySource,
                detectionConfidence: detectionConfidence,
                healthState: healthState,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TankInhabitantsTable, TankInhabitant>(table),
                  $$TankInhabitantsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({aquariumId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (aquariumId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.aquariumId,
                        referencedTable: $$TankInhabitantsTableReferences
                            ._aquariumIdTable(db),
                        referencedColumn: $$TankInhabitantsTableReferences
                            ._aquariumIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TankInhabitantsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TankInhabitantsTable,
      TankInhabitant,
      $$TankInhabitantsTableFilterComposer,
      $$TankInhabitantsTableOrderingComposer,
      $$TankInhabitantsTableAnnotationComposer,
      $$TankInhabitantsTableCreateCompanionBuilder,
      $$TankInhabitantsTableUpdateCompanionBuilder,
      (TankInhabitant, $$TankInhabitantsTableReferences),
      TankInhabitant,
      PrefetchHooks Function({bool aquariumId})
    >;
typedef $$WaterReadingsTableCreateCompanionBuilder =
    WaterReadingsCompanion Function({
      required String id,
      required String aquariumId,
      required DateTime recordedAt,
      required ReadingSource source,
      Value<double?> tempC,
      Value<double?> ph,
      Value<double?> nh3MgL,
      Value<double?> no2MgL,
      Value<double?> no3MgL,
      Value<double?> ghDgh,
      Value<double?> khDkh,
      Value<double?> tdsPpm,
      Value<double?> salinityPpt,
      Value<double?> dissolvedO2MgL,
      Value<double?> co2Ppm,
      Value<int> rowid,
    });
typedef $$WaterReadingsTableUpdateCompanionBuilder =
    WaterReadingsCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<DateTime> recordedAt,
      Value<ReadingSource> source,
      Value<double?> tempC,
      Value<double?> ph,
      Value<double?> nh3MgL,
      Value<double?> no2MgL,
      Value<double?> no3MgL,
      Value<double?> ghDgh,
      Value<double?> khDkh,
      Value<double?> tdsPpm,
      Value<double?> salinityPpt,
      Value<double?> dissolvedO2MgL,
      Value<double?> co2Ppm,
      Value<int> rowid,
    });

final class $$WaterReadingsTableReferences
    extends BaseReferences<_$AppDatabase, $WaterReadingsTable, WaterReading> {
  $$WaterReadingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AquariumsTable _aquariumIdTable(_$AppDatabase db) =>
      db.aquariums.createAlias('water_readings__aquarium_id__aquariums__id');

  $$AquariumsTableProcessedTableManager get aquariumId {
    final $_column = $_itemColumn<String>('aquarium_id')!;

    final manager = $$AquariumsTableTableManager(
      $_db,
      $_db.aquariums,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_aquariumIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WaterReadingsTableFilterComposer
    extends Composer<_$AppDatabase, $WaterReadingsTable> {
  $$WaterReadingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ReadingSource, ReadingSource, String>
  get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get tempC => $composableBuilder(
    column: $table.tempC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ph => $composableBuilder(
    column: $table.ph,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nh3MgL => $composableBuilder(
    column: $table.nh3MgL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get no2MgL => $composableBuilder(
    column: $table.no2MgL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get no3MgL => $composableBuilder(
    column: $table.no3MgL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ghDgh => $composableBuilder(
    column: $table.ghDgh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get khDkh => $composableBuilder(
    column: $table.khDkh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tdsPpm => $composableBuilder(
    column: $table.tdsPpm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get salinityPpt => $composableBuilder(
    column: $table.salinityPpt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dissolvedO2MgL => $composableBuilder(
    column: $table.dissolvedO2MgL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get co2Ppm => $composableBuilder(
    column: $table.co2Ppm,
    builder: (column) => ColumnFilters(column),
  );

  $$AquariumsTableFilterComposer get aquariumId {
    final $$AquariumsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableFilterComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WaterReadingsTableOrderingComposer
    extends Composer<_$AppDatabase, $WaterReadingsTable> {
  $$WaterReadingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tempC => $composableBuilder(
    column: $table.tempC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ph => $composableBuilder(
    column: $table.ph,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nh3MgL => $composableBuilder(
    column: $table.nh3MgL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get no2MgL => $composableBuilder(
    column: $table.no2MgL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get no3MgL => $composableBuilder(
    column: $table.no3MgL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ghDgh => $composableBuilder(
    column: $table.ghDgh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get khDkh => $composableBuilder(
    column: $table.khDkh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tdsPpm => $composableBuilder(
    column: $table.tdsPpm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get salinityPpt => $composableBuilder(
    column: $table.salinityPpt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dissolvedO2MgL => $composableBuilder(
    column: $table.dissolvedO2MgL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get co2Ppm => $composableBuilder(
    column: $table.co2Ppm,
    builder: (column) => ColumnOrderings(column),
  );

  $$AquariumsTableOrderingComposer get aquariumId {
    final $$AquariumsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableOrderingComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WaterReadingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WaterReadingsTable> {
  $$WaterReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<ReadingSource, String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<double> get tempC =>
      $composableBuilder(column: $table.tempC, builder: (column) => column);

  GeneratedColumn<double> get ph =>
      $composableBuilder(column: $table.ph, builder: (column) => column);

  GeneratedColumn<double> get nh3MgL =>
      $composableBuilder(column: $table.nh3MgL, builder: (column) => column);

  GeneratedColumn<double> get no2MgL =>
      $composableBuilder(column: $table.no2MgL, builder: (column) => column);

  GeneratedColumn<double> get no3MgL =>
      $composableBuilder(column: $table.no3MgL, builder: (column) => column);

  GeneratedColumn<double> get ghDgh =>
      $composableBuilder(column: $table.ghDgh, builder: (column) => column);

  GeneratedColumn<double> get khDkh =>
      $composableBuilder(column: $table.khDkh, builder: (column) => column);

  GeneratedColumn<double> get tdsPpm =>
      $composableBuilder(column: $table.tdsPpm, builder: (column) => column);

  GeneratedColumn<double> get salinityPpt => $composableBuilder(
    column: $table.salinityPpt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dissolvedO2MgL => $composableBuilder(
    column: $table.dissolvedO2MgL,
    builder: (column) => column,
  );

  GeneratedColumn<double> get co2Ppm =>
      $composableBuilder(column: $table.co2Ppm, builder: (column) => column);

  $$AquariumsTableAnnotationComposer get aquariumId {
    final $$AquariumsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableAnnotationComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WaterReadingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WaterReadingsTable,
          WaterReading,
          $$WaterReadingsTableFilterComposer,
          $$WaterReadingsTableOrderingComposer,
          $$WaterReadingsTableAnnotationComposer,
          $$WaterReadingsTableCreateCompanionBuilder,
          $$WaterReadingsTableUpdateCompanionBuilder,
          (WaterReading, $$WaterReadingsTableReferences),
          WaterReading,
          PrefetchHooks Function({bool aquariumId})
        > {
  $$WaterReadingsTableTableManager(_$AppDatabase db, $WaterReadingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WaterReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WaterReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WaterReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<ReadingSource> source = const Value.absent(),
                Value<double?> tempC = const Value.absent(),
                Value<double?> ph = const Value.absent(),
                Value<double?> nh3MgL = const Value.absent(),
                Value<double?> no2MgL = const Value.absent(),
                Value<double?> no3MgL = const Value.absent(),
                Value<double?> ghDgh = const Value.absent(),
                Value<double?> khDkh = const Value.absent(),
                Value<double?> tdsPpm = const Value.absent(),
                Value<double?> salinityPpt = const Value.absent(),
                Value<double?> dissolvedO2MgL = const Value.absent(),
                Value<double?> co2Ppm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterReadingsCompanion(
                id: id,
                aquariumId: aquariumId,
                recordedAt: recordedAt,
                source: source,
                tempC: tempC,
                ph: ph,
                nh3MgL: nh3MgL,
                no2MgL: no2MgL,
                no3MgL: no3MgL,
                ghDgh: ghDgh,
                khDkh: khDkh,
                tdsPpm: tdsPpm,
                salinityPpt: salinityPpt,
                dissolvedO2MgL: dissolvedO2MgL,
                co2Ppm: co2Ppm,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required DateTime recordedAt,
                required ReadingSource source,
                Value<double?> tempC = const Value.absent(),
                Value<double?> ph = const Value.absent(),
                Value<double?> nh3MgL = const Value.absent(),
                Value<double?> no2MgL = const Value.absent(),
                Value<double?> no3MgL = const Value.absent(),
                Value<double?> ghDgh = const Value.absent(),
                Value<double?> khDkh = const Value.absent(),
                Value<double?> tdsPpm = const Value.absent(),
                Value<double?> salinityPpt = const Value.absent(),
                Value<double?> dissolvedO2MgL = const Value.absent(),
                Value<double?> co2Ppm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterReadingsCompanion.insert(
                id: id,
                aquariumId: aquariumId,
                recordedAt: recordedAt,
                source: source,
                tempC: tempC,
                ph: ph,
                nh3MgL: nh3MgL,
                no2MgL: no2MgL,
                no3MgL: no3MgL,
                ghDgh: ghDgh,
                khDkh: khDkh,
                tdsPpm: tdsPpm,
                salinityPpt: salinityPpt,
                dissolvedO2MgL: dissolvedO2MgL,
                co2Ppm: co2Ppm,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WaterReadingsTable, WaterReading>(table),
                  $$WaterReadingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({aquariumId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (aquariumId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.aquariumId,
                        referencedTable: $$WaterReadingsTableReferences
                            ._aquariumIdTable(db),
                        referencedColumn: $$WaterReadingsTableReferences
                            ._aquariumIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$WaterReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WaterReadingsTable,
      WaterReading,
      $$WaterReadingsTableFilterComposer,
      $$WaterReadingsTableOrderingComposer,
      $$WaterReadingsTableAnnotationComposer,
      $$WaterReadingsTableCreateCompanionBuilder,
      $$WaterReadingsTableUpdateCompanionBuilder,
      (WaterReading, $$WaterReadingsTableReferences),
      WaterReading,
      PrefetchHooks Function({bool aquariumId})
    >;
typedef $$VideoEventLogsTableCreateCompanionBuilder =
    VideoEventLogsCompanion Function({
      required String id,
      required String aquariumId,
      required DateTime timestamp,
      required VideoEventType eventType,
      required Severity severity,
      required String titlePl,
      required String summaryPl,
      required double confidence,
      Value<String?> snapshotRef,
      Value<String?> detectionsJson,
      required bool isReviewed,
      Value<DiseaseFlag?> diseaseFlag,
      Value<DiseaseStatus?> diseaseStatus,
      Value<String?> speciesId,
      Value<int> rowid,
    });
typedef $$VideoEventLogsTableUpdateCompanionBuilder =
    VideoEventLogsCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<DateTime> timestamp,
      Value<VideoEventType> eventType,
      Value<Severity> severity,
      Value<String> titlePl,
      Value<String> summaryPl,
      Value<double> confidence,
      Value<String?> snapshotRef,
      Value<String?> detectionsJson,
      Value<bool> isReviewed,
      Value<DiseaseFlag?> diseaseFlag,
      Value<DiseaseStatus?> diseaseStatus,
      Value<String?> speciesId,
      Value<int> rowid,
    });

final class $$VideoEventLogsTableReferences
    extends BaseReferences<_$AppDatabase, $VideoEventLogsTable, VideoEventLog> {
  $$VideoEventLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AquariumsTable _aquariumIdTable(_$AppDatabase db) =>
      db.aquariums.createAlias('video_event_logs__aquarium_id__aquariums__id');

  $$AquariumsTableProcessedTableManager get aquariumId {
    final $_column = $_itemColumn<String>('aquarium_id')!;

    final manager = $$AquariumsTableTableManager(
      $_db,
      $_db.aquariums,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_aquariumIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VideoEventLogsTableFilterComposer
    extends Composer<_$AppDatabase, $VideoEventLogsTable> {
  $$VideoEventLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<VideoEventType, VideoEventType, String>
  get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Severity, Severity, String> get severity =>
      $composableBuilder(
        column: $table.severity,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summaryPl => $composableBuilder(
    column: $table.summaryPl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshotRef => $composableBuilder(
    column: $table.snapshotRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detectionsJson => $composableBuilder(
    column: $table.detectionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReviewed => $composableBuilder(
    column: $table.isReviewed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DiseaseFlag?, DiseaseFlag, String>
  get diseaseFlag => $composableBuilder(
    column: $table.diseaseFlag,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DiseaseStatus?, DiseaseStatus, String>
  get diseaseStatus => $composableBuilder(
    column: $table.diseaseStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnFilters(column),
  );

  $$AquariumsTableFilterComposer get aquariumId {
    final $$AquariumsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableFilterComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoEventLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $VideoEventLogsTable> {
  $$VideoEventLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summaryPl => $composableBuilder(
    column: $table.summaryPl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotRef => $composableBuilder(
    column: $table.snapshotRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detectionsJson => $composableBuilder(
    column: $table.detectionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReviewed => $composableBuilder(
    column: $table.isReviewed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diseaseFlag => $composableBuilder(
    column: $table.diseaseFlag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diseaseStatus => $composableBuilder(
    column: $table.diseaseStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnOrderings(column),
  );

  $$AquariumsTableOrderingComposer get aquariumId {
    final $$AquariumsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableOrderingComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoEventLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VideoEventLogsTable> {
  $$VideoEventLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumnWithTypeConverter<VideoEventType, String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Severity, String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<String> get titlePl =>
      $composableBuilder(column: $table.titlePl, builder: (column) => column);

  GeneratedColumn<String> get summaryPl =>
      $composableBuilder(column: $table.summaryPl, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get snapshotRef => $composableBuilder(
    column: $table.snapshotRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get detectionsJson => $composableBuilder(
    column: $table.detectionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isReviewed => $composableBuilder(
    column: $table.isReviewed,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DiseaseFlag?, String> get diseaseFlag =>
      $composableBuilder(
        column: $table.diseaseFlag,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DiseaseStatus?, String> get diseaseStatus =>
      $composableBuilder(
        column: $table.diseaseStatus,
        builder: (column) => column,
      );

  GeneratedColumn<String> get speciesId =>
      $composableBuilder(column: $table.speciesId, builder: (column) => column);

  $$AquariumsTableAnnotationComposer get aquariumId {
    final $$AquariumsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableAnnotationComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoEventLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VideoEventLogsTable,
          VideoEventLog,
          $$VideoEventLogsTableFilterComposer,
          $$VideoEventLogsTableOrderingComposer,
          $$VideoEventLogsTableAnnotationComposer,
          $$VideoEventLogsTableCreateCompanionBuilder,
          $$VideoEventLogsTableUpdateCompanionBuilder,
          (VideoEventLog, $$VideoEventLogsTableReferences),
          VideoEventLog,
          PrefetchHooks Function({bool aquariumId})
        > {
  $$VideoEventLogsTableTableManager(
    _$AppDatabase db,
    $VideoEventLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VideoEventLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VideoEventLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VideoEventLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<VideoEventType> eventType = const Value.absent(),
                Value<Severity> severity = const Value.absent(),
                Value<String> titlePl = const Value.absent(),
                Value<String> summaryPl = const Value.absent(),
                Value<double> confidence = const Value.absent(),
                Value<String?> snapshotRef = const Value.absent(),
                Value<String?> detectionsJson = const Value.absent(),
                Value<bool> isReviewed = const Value.absent(),
                Value<DiseaseFlag?> diseaseFlag = const Value.absent(),
                Value<DiseaseStatus?> diseaseStatus = const Value.absent(),
                Value<String?> speciesId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VideoEventLogsCompanion(
                id: id,
                aquariumId: aquariumId,
                timestamp: timestamp,
                eventType: eventType,
                severity: severity,
                titlePl: titlePl,
                summaryPl: summaryPl,
                confidence: confidence,
                snapshotRef: snapshotRef,
                detectionsJson: detectionsJson,
                isReviewed: isReviewed,
                diseaseFlag: diseaseFlag,
                diseaseStatus: diseaseStatus,
                speciesId: speciesId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required DateTime timestamp,
                required VideoEventType eventType,
                required Severity severity,
                required String titlePl,
                required String summaryPl,
                required double confidence,
                Value<String?> snapshotRef = const Value.absent(),
                Value<String?> detectionsJson = const Value.absent(),
                required bool isReviewed,
                Value<DiseaseFlag?> diseaseFlag = const Value.absent(),
                Value<DiseaseStatus?> diseaseStatus = const Value.absent(),
                Value<String?> speciesId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VideoEventLogsCompanion.insert(
                id: id,
                aquariumId: aquariumId,
                timestamp: timestamp,
                eventType: eventType,
                severity: severity,
                titlePl: titlePl,
                summaryPl: summaryPl,
                confidence: confidence,
                snapshotRef: snapshotRef,
                detectionsJson: detectionsJson,
                isReviewed: isReviewed,
                diseaseFlag: diseaseFlag,
                diseaseStatus: diseaseStatus,
                speciesId: speciesId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VideoEventLogsTable, VideoEventLog>(table),
                  $$VideoEventLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({aquariumId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (aquariumId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.aquariumId,
                        referencedTable: $$VideoEventLogsTableReferences
                            ._aquariumIdTable(db),
                        referencedColumn: $$VideoEventLogsTableReferences
                            ._aquariumIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VideoEventLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VideoEventLogsTable,
      VideoEventLog,
      $$VideoEventLogsTableFilterComposer,
      $$VideoEventLogsTableOrderingComposer,
      $$VideoEventLogsTableAnnotationComposer,
      $$VideoEventLogsTableCreateCompanionBuilder,
      $$VideoEventLogsTableUpdateCompanionBuilder,
      (VideoEventLog, $$VideoEventLogsTableReferences),
      VideoEventLog,
      PrefetchHooks Function({bool aquariumId})
    >;
typedef $$BehaviorSnapshotsTableCreateCompanionBuilder =
    BehaviorSnapshotsCompanion Function({
      required String id,
      required String aquariumId,
      required DateTime timestamp,
      required double activityIndex,
      required double baselineActivityIndex,
      required double surfaceTimePct,
      required double hidingTimePct,
      required int aggressionEventsCount,
      required int flashingEventsCount,
      required double schoolingCohesion,
      required double anomalyScore,
      Value<int> rowid,
    });
typedef $$BehaviorSnapshotsTableUpdateCompanionBuilder =
    BehaviorSnapshotsCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<DateTime> timestamp,
      Value<double> activityIndex,
      Value<double> baselineActivityIndex,
      Value<double> surfaceTimePct,
      Value<double> hidingTimePct,
      Value<int> aggressionEventsCount,
      Value<int> flashingEventsCount,
      Value<double> schoolingCohesion,
      Value<double> anomalyScore,
      Value<int> rowid,
    });

final class $$BehaviorSnapshotsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $BehaviorSnapshotsTable,
          BehaviorSnapshot
        > {
  $$BehaviorSnapshotsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AquariumsTable _aquariumIdTable(_$AppDatabase db) => db.aquariums
      .createAlias('behavior_snapshots__aquarium_id__aquariums__id');

  $$AquariumsTableProcessedTableManager get aquariumId {
    final $_column = $_itemColumn<String>('aquarium_id')!;

    final manager = $$AquariumsTableTableManager(
      $_db,
      $_db.aquariums,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_aquariumIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BehaviorSnapshotsTableFilterComposer
    extends Composer<_$AppDatabase, $BehaviorSnapshotsTable> {
  $$BehaviorSnapshotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get activityIndex => $composableBuilder(
    column: $table.activityIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get baselineActivityIndex => $composableBuilder(
    column: $table.baselineActivityIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get surfaceTimePct => $composableBuilder(
    column: $table.surfaceTimePct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hidingTimePct => $composableBuilder(
    column: $table.hidingTimePct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get aggressionEventsCount => $composableBuilder(
    column: $table.aggressionEventsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get flashingEventsCount => $composableBuilder(
    column: $table.flashingEventsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get schoolingCohesion => $composableBuilder(
    column: $table.schoolingCohesion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get anomalyScore => $composableBuilder(
    column: $table.anomalyScore,
    builder: (column) => ColumnFilters(column),
  );

  $$AquariumsTableFilterComposer get aquariumId {
    final $$AquariumsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableFilterComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BehaviorSnapshotsTableOrderingComposer
    extends Composer<_$AppDatabase, $BehaviorSnapshotsTable> {
  $$BehaviorSnapshotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get activityIndex => $composableBuilder(
    column: $table.activityIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get baselineActivityIndex => $composableBuilder(
    column: $table.baselineActivityIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get surfaceTimePct => $composableBuilder(
    column: $table.surfaceTimePct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hidingTimePct => $composableBuilder(
    column: $table.hidingTimePct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get aggressionEventsCount => $composableBuilder(
    column: $table.aggressionEventsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get flashingEventsCount => $composableBuilder(
    column: $table.flashingEventsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get schoolingCohesion => $composableBuilder(
    column: $table.schoolingCohesion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get anomalyScore => $composableBuilder(
    column: $table.anomalyScore,
    builder: (column) => ColumnOrderings(column),
  );

  $$AquariumsTableOrderingComposer get aquariumId {
    final $$AquariumsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableOrderingComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BehaviorSnapshotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BehaviorSnapshotsTable> {
  $$BehaviorSnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<double> get activityIndex => $composableBuilder(
    column: $table.activityIndex,
    builder: (column) => column,
  );

  GeneratedColumn<double> get baselineActivityIndex => $composableBuilder(
    column: $table.baselineActivityIndex,
    builder: (column) => column,
  );

  GeneratedColumn<double> get surfaceTimePct => $composableBuilder(
    column: $table.surfaceTimePct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get hidingTimePct => $composableBuilder(
    column: $table.hidingTimePct,
    builder: (column) => column,
  );

  GeneratedColumn<int> get aggressionEventsCount => $composableBuilder(
    column: $table.aggressionEventsCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get flashingEventsCount => $composableBuilder(
    column: $table.flashingEventsCount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get schoolingCohesion => $composableBuilder(
    column: $table.schoolingCohesion,
    builder: (column) => column,
  );

  GeneratedColumn<double> get anomalyScore => $composableBuilder(
    column: $table.anomalyScore,
    builder: (column) => column,
  );

  $$AquariumsTableAnnotationComposer get aquariumId {
    final $$AquariumsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableAnnotationComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BehaviorSnapshotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BehaviorSnapshotsTable,
          BehaviorSnapshot,
          $$BehaviorSnapshotsTableFilterComposer,
          $$BehaviorSnapshotsTableOrderingComposer,
          $$BehaviorSnapshotsTableAnnotationComposer,
          $$BehaviorSnapshotsTableCreateCompanionBuilder,
          $$BehaviorSnapshotsTableUpdateCompanionBuilder,
          (BehaviorSnapshot, $$BehaviorSnapshotsTableReferences),
          BehaviorSnapshot,
          PrefetchHooks Function({bool aquariumId})
        > {
  $$BehaviorSnapshotsTableTableManager(
    _$AppDatabase db,
    $BehaviorSnapshotsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BehaviorSnapshotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BehaviorSnapshotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BehaviorSnapshotsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<double> activityIndex = const Value.absent(),
                Value<double> baselineActivityIndex = const Value.absent(),
                Value<double> surfaceTimePct = const Value.absent(),
                Value<double> hidingTimePct = const Value.absent(),
                Value<int> aggressionEventsCount = const Value.absent(),
                Value<int> flashingEventsCount = const Value.absent(),
                Value<double> schoolingCohesion = const Value.absent(),
                Value<double> anomalyScore = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BehaviorSnapshotsCompanion(
                id: id,
                aquariumId: aquariumId,
                timestamp: timestamp,
                activityIndex: activityIndex,
                baselineActivityIndex: baselineActivityIndex,
                surfaceTimePct: surfaceTimePct,
                hidingTimePct: hidingTimePct,
                aggressionEventsCount: aggressionEventsCount,
                flashingEventsCount: flashingEventsCount,
                schoolingCohesion: schoolingCohesion,
                anomalyScore: anomalyScore,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required DateTime timestamp,
                required double activityIndex,
                required double baselineActivityIndex,
                required double surfaceTimePct,
                required double hidingTimePct,
                required int aggressionEventsCount,
                required int flashingEventsCount,
                required double schoolingCohesion,
                required double anomalyScore,
                Value<int> rowid = const Value.absent(),
              }) => BehaviorSnapshotsCompanion.insert(
                id: id,
                aquariumId: aquariumId,
                timestamp: timestamp,
                activityIndex: activityIndex,
                baselineActivityIndex: baselineActivityIndex,
                surfaceTimePct: surfaceTimePct,
                hidingTimePct: hidingTimePct,
                aggressionEventsCount: aggressionEventsCount,
                flashingEventsCount: flashingEventsCount,
                schoolingCohesion: schoolingCohesion,
                anomalyScore: anomalyScore,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BehaviorSnapshotsTable, BehaviorSnapshot>(table),
                  $$BehaviorSnapshotsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({aquariumId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (aquariumId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.aquariumId,
                        referencedTable: $$BehaviorSnapshotsTableReferences
                            ._aquariumIdTable(db),
                        referencedColumn: $$BehaviorSnapshotsTableReferences
                            ._aquariumIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BehaviorSnapshotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BehaviorSnapshotsTable,
      BehaviorSnapshot,
      $$BehaviorSnapshotsTableFilterComposer,
      $$BehaviorSnapshotsTableOrderingComposer,
      $$BehaviorSnapshotsTableAnnotationComposer,
      $$BehaviorSnapshotsTableCreateCompanionBuilder,
      $$BehaviorSnapshotsTableUpdateCompanionBuilder,
      (BehaviorSnapshot, $$BehaviorSnapshotsTableReferences),
      BehaviorSnapshot,
      PrefetchHooks Function({bool aquariumId})
    >;
typedef $$AdvisorRecommendationsTableCreateCompanionBuilder =
    AdvisorRecommendationsCompanion Function({
      required String id,
      required String aquariumId,
      required DateTime createdAt,
      required String ruleKey,
      required String titlePl,
      required Severity severity,
      required List<String> correlatedTriggers,
      required String rootCauseExplanationPl,
      required List<ActionStep> steps,
      required List<String> safetyWarningsPl,
      Value<double?> suggestedWaterChangePct,
      Value<double?> suggestedWaterChangeLiters,
      required List<ContextQuestion> followUpQuestions,
      required RecommendationStatus status,
      Value<int> rowid,
    });
typedef $$AdvisorRecommendationsTableUpdateCompanionBuilder =
    AdvisorRecommendationsCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<DateTime> createdAt,
      Value<String> ruleKey,
      Value<String> titlePl,
      Value<Severity> severity,
      Value<List<String>> correlatedTriggers,
      Value<String> rootCauseExplanationPl,
      Value<List<ActionStep>> steps,
      Value<List<String>> safetyWarningsPl,
      Value<double?> suggestedWaterChangePct,
      Value<double?> suggestedWaterChangeLiters,
      Value<List<ContextQuestion>> followUpQuestions,
      Value<RecommendationStatus> status,
      Value<int> rowid,
    });

final class $$AdvisorRecommendationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AdvisorRecommendationsTable,
          AdvisorRecommendation
        > {
  $$AdvisorRecommendationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AquariumsTable _aquariumIdTable(_$AppDatabase db) => db.aquariums
      .createAlias('advisor_recommendations__aquarium_id__aquariums__id');

  $$AquariumsTableProcessedTableManager get aquariumId {
    final $_column = $_itemColumn<String>('aquarium_id')!;

    final manager = $$AquariumsTableTableManager(
      $_db,
      $_db.aquariums,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_aquariumIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AdvisorRecommendationsTableFilterComposer
    extends Composer<_$AppDatabase, $AdvisorRecommendationsTable> {
  $$AdvisorRecommendationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ruleKey => $composableBuilder(
    column: $table.ruleKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Severity, Severity, String> get severity =>
      $composableBuilder(
        column: $table.severity,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get correlatedTriggers => $composableBuilder(
    column: $table.correlatedTriggers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get rootCauseExplanationPl => $composableBuilder(
    column: $table.rootCauseExplanationPl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<ActionStep>, List<ActionStep>, String>
  get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get safetyWarningsPl => $composableBuilder(
    column: $table.safetyWarningsPl,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get suggestedWaterChangePct => $composableBuilder(
    column: $table.suggestedWaterChangePct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get suggestedWaterChangeLiters => $composableBuilder(
    column: $table.suggestedWaterChangeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    List<ContextQuestion>,
    List<ContextQuestion>,
    String
  >
  get followUpQuestions => $composableBuilder(
    column: $table.followUpQuestions,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    RecommendationStatus,
    RecommendationStatus,
    String
  >
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$AquariumsTableFilterComposer get aquariumId {
    final $$AquariumsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableFilterComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AdvisorRecommendationsTableOrderingComposer
    extends Composer<_$AppDatabase, $AdvisorRecommendationsTable> {
  $$AdvisorRecommendationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ruleKey => $composableBuilder(
    column: $table.ruleKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get correlatedTriggers => $composableBuilder(
    column: $table.correlatedTriggers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rootCauseExplanationPl => $composableBuilder(
    column: $table.rootCauseExplanationPl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get safetyWarningsPl => $composableBuilder(
    column: $table.safetyWarningsPl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get suggestedWaterChangePct => $composableBuilder(
    column: $table.suggestedWaterChangePct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get suggestedWaterChangeLiters => $composableBuilder(
    column: $table.suggestedWaterChangeLiters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get followUpQuestions => $composableBuilder(
    column: $table.followUpQuestions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$AquariumsTableOrderingComposer get aquariumId {
    final $$AquariumsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableOrderingComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AdvisorRecommendationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AdvisorRecommendationsTable> {
  $$AdvisorRecommendationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get ruleKey =>
      $composableBuilder(column: $table.ruleKey, builder: (column) => column);

  GeneratedColumn<String> get titlePl =>
      $composableBuilder(column: $table.titlePl, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Severity, String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String>
  get correlatedTriggers => $composableBuilder(
    column: $table.correlatedTriggers,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rootCauseExplanationPl => $composableBuilder(
    column: $table.rootCauseExplanationPl,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<ActionStep>, String> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get safetyWarningsPl =>
      $composableBuilder(
        column: $table.safetyWarningsPl,
        builder: (column) => column,
      );

  GeneratedColumn<double> get suggestedWaterChangePct => $composableBuilder(
    column: $table.suggestedWaterChangePct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get suggestedWaterChangeLiters => $composableBuilder(
    column: $table.suggestedWaterChangeLiters,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<ContextQuestion>, String>
  get followUpQuestions => $composableBuilder(
    column: $table.followUpQuestions,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<RecommendationStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$AquariumsTableAnnotationComposer get aquariumId {
    final $$AquariumsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableAnnotationComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AdvisorRecommendationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AdvisorRecommendationsTable,
          AdvisorRecommendation,
          $$AdvisorRecommendationsTableFilterComposer,
          $$AdvisorRecommendationsTableOrderingComposer,
          $$AdvisorRecommendationsTableAnnotationComposer,
          $$AdvisorRecommendationsTableCreateCompanionBuilder,
          $$AdvisorRecommendationsTableUpdateCompanionBuilder,
          (AdvisorRecommendation, $$AdvisorRecommendationsTableReferences),
          AdvisorRecommendation,
          PrefetchHooks Function({bool aquariumId})
        > {
  $$AdvisorRecommendationsTableTableManager(
    _$AppDatabase db,
    $AdvisorRecommendationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AdvisorRecommendationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AdvisorRecommendationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AdvisorRecommendationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> ruleKey = const Value.absent(),
                Value<String> titlePl = const Value.absent(),
                Value<Severity> severity = const Value.absent(),
                Value<List<String>> correlatedTriggers = const Value.absent(),
                Value<String> rootCauseExplanationPl = const Value.absent(),
                Value<List<ActionStep>> steps = const Value.absent(),
                Value<List<String>> safetyWarningsPl = const Value.absent(),
                Value<double?> suggestedWaterChangePct = const Value.absent(),
                Value<double?> suggestedWaterChangeLiters =
                    const Value.absent(),
                Value<List<ContextQuestion>> followUpQuestions =
                    const Value.absent(),
                Value<RecommendationStatus> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AdvisorRecommendationsCompanion(
                id: id,
                aquariumId: aquariumId,
                createdAt: createdAt,
                ruleKey: ruleKey,
                titlePl: titlePl,
                severity: severity,
                correlatedTriggers: correlatedTriggers,
                rootCauseExplanationPl: rootCauseExplanationPl,
                steps: steps,
                safetyWarningsPl: safetyWarningsPl,
                suggestedWaterChangePct: suggestedWaterChangePct,
                suggestedWaterChangeLiters: suggestedWaterChangeLiters,
                followUpQuestions: followUpQuestions,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required DateTime createdAt,
                required String ruleKey,
                required String titlePl,
                required Severity severity,
                required List<String> correlatedTriggers,
                required String rootCauseExplanationPl,
                required List<ActionStep> steps,
                required List<String> safetyWarningsPl,
                Value<double?> suggestedWaterChangePct = const Value.absent(),
                Value<double?> suggestedWaterChangeLiters =
                    const Value.absent(),
                required List<ContextQuestion> followUpQuestions,
                required RecommendationStatus status,
                Value<int> rowid = const Value.absent(),
              }) => AdvisorRecommendationsCompanion.insert(
                id: id,
                aquariumId: aquariumId,
                createdAt: createdAt,
                ruleKey: ruleKey,
                titlePl: titlePl,
                severity: severity,
                correlatedTriggers: correlatedTriggers,
                rootCauseExplanationPl: rootCauseExplanationPl,
                steps: steps,
                safetyWarningsPl: safetyWarningsPl,
                suggestedWaterChangePct: suggestedWaterChangePct,
                suggestedWaterChangeLiters: suggestedWaterChangeLiters,
                followUpQuestions: followUpQuestions,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AdvisorRecommendationsTable,
                    AdvisorRecommendation
                  >(table),
                  $$AdvisorRecommendationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({aquariumId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (aquariumId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.aquariumId,
                        referencedTable: $$AdvisorRecommendationsTableReferences
                            ._aquariumIdTable(db),
                        referencedColumn:
                            $$AdvisorRecommendationsTableReferences
                                ._aquariumIdTable(db)
                                .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AdvisorRecommendationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AdvisorRecommendationsTable,
      AdvisorRecommendation,
      $$AdvisorRecommendationsTableFilterComposer,
      $$AdvisorRecommendationsTableOrderingComposer,
      $$AdvisorRecommendationsTableAnnotationComposer,
      $$AdvisorRecommendationsTableCreateCompanionBuilder,
      $$AdvisorRecommendationsTableUpdateCompanionBuilder,
      (AdvisorRecommendation, $$AdvisorRecommendationsTableReferences),
      AdvisorRecommendation,
      PrefetchHooks Function({bool aquariumId})
    >;
typedef $$SensorDevicesTableCreateCompanionBuilder =
    SensorDevicesCompanion Function({
      required String id,
      required String aquariumId,
      required String namePl,
      required SensorType sensorType,
      required ConnectionMode connectionMode,
      required SensorStatus status,
      Value<double?> currentValue,
      required String unit,
      Value<int?> batteryPct,
      required DateTime lastUpdatedAt,
      Value<DateTime?> lastCalibratedAt,
      Value<DateTime?> nextCalibrationDue,
      Value<String?> mqttTopicPlaceholder,
      Value<String?> endpointUrl,
      Value<int> rowid,
    });
typedef $$SensorDevicesTableUpdateCompanionBuilder =
    SensorDevicesCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<String> namePl,
      Value<SensorType> sensorType,
      Value<ConnectionMode> connectionMode,
      Value<SensorStatus> status,
      Value<double?> currentValue,
      Value<String> unit,
      Value<int?> batteryPct,
      Value<DateTime> lastUpdatedAt,
      Value<DateTime?> lastCalibratedAt,
      Value<DateTime?> nextCalibrationDue,
      Value<String?> mqttTopicPlaceholder,
      Value<String?> endpointUrl,
      Value<int> rowid,
    });

final class $$SensorDevicesTableReferences
    extends BaseReferences<_$AppDatabase, $SensorDevicesTable, SensorDevice> {
  $$SensorDevicesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AquariumsTable _aquariumIdTable(_$AppDatabase db) =>
      db.aquariums.createAlias('sensor_devices__aquarium_id__aquariums__id');

  $$AquariumsTableProcessedTableManager get aquariumId {
    final $_column = $_itemColumn<String>('aquarium_id')!;

    final manager = $$AquariumsTableTableManager(
      $_db,
      $_db.aquariums,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_aquariumIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SensorDevicesTableFilterComposer
    extends Composer<_$AppDatabase, $SensorDevicesTable> {
  $$SensorDevicesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namePl => $composableBuilder(
    column: $table.namePl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SensorType, SensorType, String>
  get sensorType => $composableBuilder(
    column: $table.sensorType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<ConnectionMode, ConnectionMode, String>
  get connectionMode => $composableBuilder(
    column: $table.connectionMode,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<SensorStatus, SensorStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batteryPct => $composableBuilder(
    column: $table.batteryPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCalibratedAt => $composableBuilder(
    column: $table.lastCalibratedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextCalibrationDue => $composableBuilder(
    column: $table.nextCalibrationDue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mqttTopicPlaceholder => $composableBuilder(
    column: $table.mqttTopicPlaceholder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endpointUrl => $composableBuilder(
    column: $table.endpointUrl,
    builder: (column) => ColumnFilters(column),
  );

  $$AquariumsTableFilterComposer get aquariumId {
    final $$AquariumsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableFilterComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SensorDevicesTableOrderingComposer
    extends Composer<_$AppDatabase, $SensorDevicesTable> {
  $$SensorDevicesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namePl => $composableBuilder(
    column: $table.namePl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sensorType => $composableBuilder(
    column: $table.sensorType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get connectionMode => $composableBuilder(
    column: $table.connectionMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batteryPct => $composableBuilder(
    column: $table.batteryPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCalibratedAt => $composableBuilder(
    column: $table.lastCalibratedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextCalibrationDue => $composableBuilder(
    column: $table.nextCalibrationDue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mqttTopicPlaceholder => $composableBuilder(
    column: $table.mqttTopicPlaceholder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endpointUrl => $composableBuilder(
    column: $table.endpointUrl,
    builder: (column) => ColumnOrderings(column),
  );

  $$AquariumsTableOrderingComposer get aquariumId {
    final $$AquariumsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableOrderingComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SensorDevicesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SensorDevicesTable> {
  $$SensorDevicesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get namePl =>
      $composableBuilder(column: $table.namePl, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SensorType, String> get sensorType =>
      $composableBuilder(
        column: $table.sensorType,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<ConnectionMode, String> get connectionMode =>
      $composableBuilder(
        column: $table.connectionMode,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<SensorStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<int> get batteryPct => $composableBuilder(
    column: $table.batteryPct,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastCalibratedAt => $composableBuilder(
    column: $table.lastCalibratedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextCalibrationDue => $composableBuilder(
    column: $table.nextCalibrationDue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mqttTopicPlaceholder => $composableBuilder(
    column: $table.mqttTopicPlaceholder,
    builder: (column) => column,
  );

  GeneratedColumn<String> get endpointUrl => $composableBuilder(
    column: $table.endpointUrl,
    builder: (column) => column,
  );

  $$AquariumsTableAnnotationComposer get aquariumId {
    final $$AquariumsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableAnnotationComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SensorDevicesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SensorDevicesTable,
          SensorDevice,
          $$SensorDevicesTableFilterComposer,
          $$SensorDevicesTableOrderingComposer,
          $$SensorDevicesTableAnnotationComposer,
          $$SensorDevicesTableCreateCompanionBuilder,
          $$SensorDevicesTableUpdateCompanionBuilder,
          (SensorDevice, $$SensorDevicesTableReferences),
          SensorDevice,
          PrefetchHooks Function({bool aquariumId})
        > {
  $$SensorDevicesTableTableManager(_$AppDatabase db, $SensorDevicesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SensorDevicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SensorDevicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SensorDevicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<String> namePl = const Value.absent(),
                Value<SensorType> sensorType = const Value.absent(),
                Value<ConnectionMode> connectionMode = const Value.absent(),
                Value<SensorStatus> status = const Value.absent(),
                Value<double?> currentValue = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<int?> batteryPct = const Value.absent(),
                Value<DateTime> lastUpdatedAt = const Value.absent(),
                Value<DateTime?> lastCalibratedAt = const Value.absent(),
                Value<DateTime?> nextCalibrationDue = const Value.absent(),
                Value<String?> mqttTopicPlaceholder = const Value.absent(),
                Value<String?> endpointUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SensorDevicesCompanion(
                id: id,
                aquariumId: aquariumId,
                namePl: namePl,
                sensorType: sensorType,
                connectionMode: connectionMode,
                status: status,
                currentValue: currentValue,
                unit: unit,
                batteryPct: batteryPct,
                lastUpdatedAt: lastUpdatedAt,
                lastCalibratedAt: lastCalibratedAt,
                nextCalibrationDue: nextCalibrationDue,
                mqttTopicPlaceholder: mqttTopicPlaceholder,
                endpointUrl: endpointUrl,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required String namePl,
                required SensorType sensorType,
                required ConnectionMode connectionMode,
                required SensorStatus status,
                Value<double?> currentValue = const Value.absent(),
                required String unit,
                Value<int?> batteryPct = const Value.absent(),
                required DateTime lastUpdatedAt,
                Value<DateTime?> lastCalibratedAt = const Value.absent(),
                Value<DateTime?> nextCalibrationDue = const Value.absent(),
                Value<String?> mqttTopicPlaceholder = const Value.absent(),
                Value<String?> endpointUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SensorDevicesCompanion.insert(
                id: id,
                aquariumId: aquariumId,
                namePl: namePl,
                sensorType: sensorType,
                connectionMode: connectionMode,
                status: status,
                currentValue: currentValue,
                unit: unit,
                batteryPct: batteryPct,
                lastUpdatedAt: lastUpdatedAt,
                lastCalibratedAt: lastCalibratedAt,
                nextCalibrationDue: nextCalibrationDue,
                mqttTopicPlaceholder: mqttTopicPlaceholder,
                endpointUrl: endpointUrl,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SensorDevicesTable, SensorDevice>(table),
                  $$SensorDevicesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({aquariumId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (aquariumId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.aquariumId,
                        referencedTable: $$SensorDevicesTableReferences
                            ._aquariumIdTable(db),
                        referencedColumn: $$SensorDevicesTableReferences
                            ._aquariumIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SensorDevicesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SensorDevicesTable,
      SensorDevice,
      $$SensorDevicesTableFilterComposer,
      $$SensorDevicesTableOrderingComposer,
      $$SensorDevicesTableAnnotationComposer,
      $$SensorDevicesTableCreateCompanionBuilder,
      $$SensorDevicesTableUpdateCompanionBuilder,
      (SensorDevice, $$SensorDevicesTableReferences),
      SensorDevice,
      PrefetchHooks Function({bool aquariumId})
    >;
typedef $$SensorTodoItemsTableCreateCompanionBuilder =
    SensorTodoItemsCompanion Function({
      required String id,
      required String aquariumId,
      required String titlePl,
      required String descriptionPl,
      required TodoCategory category,
      required TodoPriority priority,
      required bool isCompleted,
      Value<DateTime?> dueDate,
      Value<String?> linkedSensorId,
      Value<String?> estimatedCostPln,
      Value<String?> diyEsp32TipPl,
      Value<int> rowid,
    });
typedef $$SensorTodoItemsTableUpdateCompanionBuilder =
    SensorTodoItemsCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<String> titlePl,
      Value<String> descriptionPl,
      Value<TodoCategory> category,
      Value<TodoPriority> priority,
      Value<bool> isCompleted,
      Value<DateTime?> dueDate,
      Value<String?> linkedSensorId,
      Value<String?> estimatedCostPln,
      Value<String?> diyEsp32TipPl,
      Value<int> rowid,
    });

final class $$SensorTodoItemsTableReferences
    extends
        BaseReferences<_$AppDatabase, $SensorTodoItemsTable, SensorTodoItem> {
  $$SensorTodoItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AquariumsTable _aquariumIdTable(_$AppDatabase db) =>
      db.aquariums.createAlias('sensor_todo_items__aquarium_id__aquariums__id');

  $$AquariumsTableProcessedTableManager get aquariumId {
    final $_column = $_itemColumn<String>('aquarium_id')!;

    final manager = $$AquariumsTableTableManager(
      $_db,
      $_db.aquariums,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_aquariumIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SensorTodoItemsTableFilterComposer
    extends Composer<_$AppDatabase, $SensorTodoItemsTable> {
  $$SensorTodoItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionPl => $composableBuilder(
    column: $table.descriptionPl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TodoCategory, TodoCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<TodoPriority, TodoPriority, String>
  get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedSensorId => $composableBuilder(
    column: $table.linkedSensorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estimatedCostPln => $composableBuilder(
    column: $table.estimatedCostPln,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diyEsp32TipPl => $composableBuilder(
    column: $table.diyEsp32TipPl,
    builder: (column) => ColumnFilters(column),
  );

  $$AquariumsTableFilterComposer get aquariumId {
    final $$AquariumsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableFilterComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SensorTodoItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $SensorTodoItemsTable> {
  $$SensorTodoItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionPl => $composableBuilder(
    column: $table.descriptionPl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedSensorId => $composableBuilder(
    column: $table.linkedSensorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estimatedCostPln => $composableBuilder(
    column: $table.estimatedCostPln,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diyEsp32TipPl => $composableBuilder(
    column: $table.diyEsp32TipPl,
    builder: (column) => ColumnOrderings(column),
  );

  $$AquariumsTableOrderingComposer get aquariumId {
    final $$AquariumsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableOrderingComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SensorTodoItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SensorTodoItemsTable> {
  $$SensorTodoItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get titlePl =>
      $composableBuilder(column: $table.titlePl, builder: (column) => column);

  GeneratedColumn<String> get descriptionPl => $composableBuilder(
    column: $table.descriptionPl,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<TodoCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TodoPriority, String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get linkedSensorId => $composableBuilder(
    column: $table.linkedSensorId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estimatedCostPln => $composableBuilder(
    column: $table.estimatedCostPln,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diyEsp32TipPl => $composableBuilder(
    column: $table.diyEsp32TipPl,
    builder: (column) => column,
  );

  $$AquariumsTableAnnotationComposer get aquariumId {
    final $$AquariumsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableAnnotationComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SensorTodoItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SensorTodoItemsTable,
          SensorTodoItem,
          $$SensorTodoItemsTableFilterComposer,
          $$SensorTodoItemsTableOrderingComposer,
          $$SensorTodoItemsTableAnnotationComposer,
          $$SensorTodoItemsTableCreateCompanionBuilder,
          $$SensorTodoItemsTableUpdateCompanionBuilder,
          (SensorTodoItem, $$SensorTodoItemsTableReferences),
          SensorTodoItem,
          PrefetchHooks Function({bool aquariumId})
        > {
  $$SensorTodoItemsTableTableManager(
    _$AppDatabase db,
    $SensorTodoItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SensorTodoItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SensorTodoItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SensorTodoItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<String> titlePl = const Value.absent(),
                Value<String> descriptionPl = const Value.absent(),
                Value<TodoCategory> category = const Value.absent(),
                Value<TodoPriority> priority = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> dueDate = const Value.absent(),
                Value<String?> linkedSensorId = const Value.absent(),
                Value<String?> estimatedCostPln = const Value.absent(),
                Value<String?> diyEsp32TipPl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SensorTodoItemsCompanion(
                id: id,
                aquariumId: aquariumId,
                titlePl: titlePl,
                descriptionPl: descriptionPl,
                category: category,
                priority: priority,
                isCompleted: isCompleted,
                dueDate: dueDate,
                linkedSensorId: linkedSensorId,
                estimatedCostPln: estimatedCostPln,
                diyEsp32TipPl: diyEsp32TipPl,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required String titlePl,
                required String descriptionPl,
                required TodoCategory category,
                required TodoPriority priority,
                required bool isCompleted,
                Value<DateTime?> dueDate = const Value.absent(),
                Value<String?> linkedSensorId = const Value.absent(),
                Value<String?> estimatedCostPln = const Value.absent(),
                Value<String?> diyEsp32TipPl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SensorTodoItemsCompanion.insert(
                id: id,
                aquariumId: aquariumId,
                titlePl: titlePl,
                descriptionPl: descriptionPl,
                category: category,
                priority: priority,
                isCompleted: isCompleted,
                dueDate: dueDate,
                linkedSensorId: linkedSensorId,
                estimatedCostPln: estimatedCostPln,
                diyEsp32TipPl: diyEsp32TipPl,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SensorTodoItemsTable, SensorTodoItem>(table),
                  $$SensorTodoItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({aquariumId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (aquariumId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.aquariumId,
                        referencedTable: $$SensorTodoItemsTableReferences
                            ._aquariumIdTable(db),
                        referencedColumn: $$SensorTodoItemsTableReferences
                            ._aquariumIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SensorTodoItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SensorTodoItemsTable,
      SensorTodoItem,
      $$SensorTodoItemsTableFilterComposer,
      $$SensorTodoItemsTableOrderingComposer,
      $$SensorTodoItemsTableAnnotationComposer,
      $$SensorTodoItemsTableCreateCompanionBuilder,
      $$SensorTodoItemsTableUpdateCompanionBuilder,
      (SensorTodoItem, $$SensorTodoItemsTableReferences),
      SensorTodoItem,
      PrefetchHooks Function({bool aquariumId})
    >;
typedef $$UserContextLogsTableCreateCompanionBuilder =
    UserContextLogsCompanion Function({
      required String id,
      required String aquariumId,
      required DateTime timestamp,
      required ContextCategory category,
      required String titlePl,
      required String detailsPl,
      Value<String?> metadataJson,
      Value<int> rowid,
    });
typedef $$UserContextLogsTableUpdateCompanionBuilder =
    UserContextLogsCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<DateTime> timestamp,
      Value<ContextCategory> category,
      Value<String> titlePl,
      Value<String> detailsPl,
      Value<String?> metadataJson,
      Value<int> rowid,
    });

final class $$UserContextLogsTableReferences
    extends
        BaseReferences<_$AppDatabase, $UserContextLogsTable, UserContextLog> {
  $$UserContextLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AquariumsTable _aquariumIdTable(_$AppDatabase db) =>
      db.aquariums.createAlias('user_context_logs__aquarium_id__aquariums__id');

  $$AquariumsTableProcessedTableManager get aquariumId {
    final $_column = $_itemColumn<String>('aquarium_id')!;

    final manager = $$AquariumsTableTableManager(
      $_db,
      $_db.aquariums,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_aquariumIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$UserContextLogsTableFilterComposer
    extends Composer<_$AppDatabase, $UserContextLogsTable> {
  $$UserContextLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ContextCategory, ContextCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detailsPl => $composableBuilder(
    column: $table.detailsPl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnFilters(column),
  );

  $$AquariumsTableFilterComposer get aquariumId {
    final $$AquariumsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableFilterComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserContextLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserContextLogsTable> {
  $$UserContextLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detailsPl => $composableBuilder(
    column: $table.detailsPl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$AquariumsTableOrderingComposer get aquariumId {
    final $$AquariumsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableOrderingComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserContextLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserContextLogsTable> {
  $$UserContextLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ContextCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get titlePl =>
      $composableBuilder(column: $table.titlePl, builder: (column) => column);

  GeneratedColumn<String> get detailsPl =>
      $composableBuilder(column: $table.detailsPl, builder: (column) => column);

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );

  $$AquariumsTableAnnotationComposer get aquariumId {
    final $$AquariumsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableAnnotationComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserContextLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserContextLogsTable,
          UserContextLog,
          $$UserContextLogsTableFilterComposer,
          $$UserContextLogsTableOrderingComposer,
          $$UserContextLogsTableAnnotationComposer,
          $$UserContextLogsTableCreateCompanionBuilder,
          $$UserContextLogsTableUpdateCompanionBuilder,
          (UserContextLog, $$UserContextLogsTableReferences),
          UserContextLog,
          PrefetchHooks Function({bool aquariumId})
        > {
  $$UserContextLogsTableTableManager(
    _$AppDatabase db,
    $UserContextLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserContextLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserContextLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserContextLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<ContextCategory> category = const Value.absent(),
                Value<String> titlePl = const Value.absent(),
                Value<String> detailsPl = const Value.absent(),
                Value<String?> metadataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserContextLogsCompanion(
                id: id,
                aquariumId: aquariumId,
                timestamp: timestamp,
                category: category,
                titlePl: titlePl,
                detailsPl: detailsPl,
                metadataJson: metadataJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required DateTime timestamp,
                required ContextCategory category,
                required String titlePl,
                required String detailsPl,
                Value<String?> metadataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserContextLogsCompanion.insert(
                id: id,
                aquariumId: aquariumId,
                timestamp: timestamp,
                category: category,
                titlePl: titlePl,
                detailsPl: detailsPl,
                metadataJson: metadataJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserContextLogsTable, UserContextLog>(table),
                  $$UserContextLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({aquariumId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (aquariumId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.aquariumId,
                        referencedTable: $$UserContextLogsTableReferences
                            ._aquariumIdTable(db),
                        referencedColumn: $$UserContextLogsTableReferences
                            ._aquariumIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$UserContextLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserContextLogsTable,
      UserContextLog,
      $$UserContextLogsTableFilterComposer,
      $$UserContextLogsTableOrderingComposer,
      $$UserContextLogsTableAnnotationComposer,
      $$UserContextLogsTableCreateCompanionBuilder,
      $$UserContextLogsTableUpdateCompanionBuilder,
      (UserContextLog, $$UserContextLogsTableReferences),
      UserContextLog,
      PrefetchHooks Function({bool aquariumId})
    >;
typedef $$AlertNotificationsTableCreateCompanionBuilder =
    AlertNotificationsCompanion Function({
      required String id,
      required String aquariumId,
      required DateTime createdAt,
      required Severity tier,
      required AlertSource sourceModule,
      required String titlePl,
      required String messagePl,
      Value<String?> deepLinkRoute,
      required bool isRead,
      required bool isAcknowledged,
      Value<DateTime?> snoozedUntil,
      Value<String?> dedupKey,
      Value<int> rowid,
    });
typedef $$AlertNotificationsTableUpdateCompanionBuilder =
    AlertNotificationsCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<DateTime> createdAt,
      Value<Severity> tier,
      Value<AlertSource> sourceModule,
      Value<String> titlePl,
      Value<String> messagePl,
      Value<String?> deepLinkRoute,
      Value<bool> isRead,
      Value<bool> isAcknowledged,
      Value<DateTime?> snoozedUntil,
      Value<String?> dedupKey,
      Value<int> rowid,
    });

final class $$AlertNotificationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AlertNotificationsTable,
          AlertNotification
        > {
  $$AlertNotificationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AquariumsTable _aquariumIdTable(_$AppDatabase db) => db.aquariums
      .createAlias('alert_notifications__aquarium_id__aquariums__id');

  $$AquariumsTableProcessedTableManager get aquariumId {
    final $_column = $_itemColumn<String>('aquarium_id')!;

    final manager = $$AquariumsTableTableManager(
      $_db,
      $_db.aquariums,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_aquariumIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AlertNotificationsTableFilterComposer
    extends Composer<_$AppDatabase, $AlertNotificationsTable> {
  $$AlertNotificationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Severity, Severity, String> get tier =>
      $composableBuilder(
        column: $table.tier,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<AlertSource, AlertSource, String>
  get sourceModule => $composableBuilder(
    column: $table.sourceModule,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get messagePl => $composableBuilder(
    column: $table.messagePl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deepLinkRoute => $composableBuilder(
    column: $table.deepLinkRoute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAcknowledged => $composableBuilder(
    column: $table.isAcknowledged,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dedupKey => $composableBuilder(
    column: $table.dedupKey,
    builder: (column) => ColumnFilters(column),
  );

  $$AquariumsTableFilterComposer get aquariumId {
    final $$AquariumsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableFilterComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlertNotificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $AlertNotificationsTable> {
  $$AlertNotificationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tier => $composableBuilder(
    column: $table.tier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceModule => $composableBuilder(
    column: $table.sourceModule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get messagePl => $composableBuilder(
    column: $table.messagePl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deepLinkRoute => $composableBuilder(
    column: $table.deepLinkRoute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAcknowledged => $composableBuilder(
    column: $table.isAcknowledged,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dedupKey => $composableBuilder(
    column: $table.dedupKey,
    builder: (column) => ColumnOrderings(column),
  );

  $$AquariumsTableOrderingComposer get aquariumId {
    final $$AquariumsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableOrderingComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlertNotificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlertNotificationsTable> {
  $$AlertNotificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Severity, String> get tier =>
      $composableBuilder(column: $table.tier, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AlertSource, String> get sourceModule =>
      $composableBuilder(
        column: $table.sourceModule,
        builder: (column) => column,
      );

  GeneratedColumn<String> get titlePl =>
      $composableBuilder(column: $table.titlePl, builder: (column) => column);

  GeneratedColumn<String> get messagePl =>
      $composableBuilder(column: $table.messagePl, builder: (column) => column);

  GeneratedColumn<String> get deepLinkRoute => $composableBuilder(
    column: $table.deepLinkRoute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);

  GeneratedColumn<bool> get isAcknowledged => $composableBuilder(
    column: $table.isAcknowledged,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dedupKey =>
      $composableBuilder(column: $table.dedupKey, builder: (column) => column);

  $$AquariumsTableAnnotationComposer get aquariumId {
    final $$AquariumsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aquariumId,
      referencedTable: $db.aquariums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AquariumsTableAnnotationComposer(
            $db: $db,
            $table: $db.aquariums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlertNotificationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlertNotificationsTable,
          AlertNotification,
          $$AlertNotificationsTableFilterComposer,
          $$AlertNotificationsTableOrderingComposer,
          $$AlertNotificationsTableAnnotationComposer,
          $$AlertNotificationsTableCreateCompanionBuilder,
          $$AlertNotificationsTableUpdateCompanionBuilder,
          (AlertNotification, $$AlertNotificationsTableReferences),
          AlertNotification,
          PrefetchHooks Function({bool aquariumId})
        > {
  $$AlertNotificationsTableTableManager(
    _$AppDatabase db,
    $AlertNotificationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlertNotificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlertNotificationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlertNotificationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<Severity> tier = const Value.absent(),
                Value<AlertSource> sourceModule = const Value.absent(),
                Value<String> titlePl = const Value.absent(),
                Value<String> messagePl = const Value.absent(),
                Value<String?> deepLinkRoute = const Value.absent(),
                Value<bool> isRead = const Value.absent(),
                Value<bool> isAcknowledged = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<String?> dedupKey = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlertNotificationsCompanion(
                id: id,
                aquariumId: aquariumId,
                createdAt: createdAt,
                tier: tier,
                sourceModule: sourceModule,
                titlePl: titlePl,
                messagePl: messagePl,
                deepLinkRoute: deepLinkRoute,
                isRead: isRead,
                isAcknowledged: isAcknowledged,
                snoozedUntil: snoozedUntil,
                dedupKey: dedupKey,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required DateTime createdAt,
                required Severity tier,
                required AlertSource sourceModule,
                required String titlePl,
                required String messagePl,
                Value<String?> deepLinkRoute = const Value.absent(),
                required bool isRead,
                required bool isAcknowledged,
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<String?> dedupKey = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlertNotificationsCompanion.insert(
                id: id,
                aquariumId: aquariumId,
                createdAt: createdAt,
                tier: tier,
                sourceModule: sourceModule,
                titlePl: titlePl,
                messagePl: messagePl,
                deepLinkRoute: deepLinkRoute,
                isRead: isRead,
                isAcknowledged: isAcknowledged,
                snoozedUntil: snoozedUntil,
                dedupKey: dedupKey,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AlertNotificationsTable, AlertNotification>(
                    table,
                  ),
                  $$AlertNotificationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({aquariumId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (aquariumId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.aquariumId,
                        referencedTable: $$AlertNotificationsTableReferences
                            ._aquariumIdTable(db),
                        referencedColumn: $$AlertNotificationsTableReferences
                            ._aquariumIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AlertNotificationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlertNotificationsTable,
      AlertNotification,
      $$AlertNotificationsTableFilterComposer,
      $$AlertNotificationsTableOrderingComposer,
      $$AlertNotificationsTableAnnotationComposer,
      $$AlertNotificationsTableCreateCompanionBuilder,
      $$AlertNotificationsTableUpdateCompanionBuilder,
      (AlertNotification, $$AlertNotificationsTableReferences),
      AlertNotification,
      PrefetchHooks Function({bool aquariumId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AquariumsTableTableManager get aquariums =>
      $$AquariumsTableTableManager(_db, _db.aquariums);
  $$FishSpeciesTableTableTableManager get fishSpeciesTable =>
      $$FishSpeciesTableTableTableManager(_db, _db.fishSpeciesTable);
  $$TankInhabitantsTableTableManager get tankInhabitants =>
      $$TankInhabitantsTableTableManager(_db, _db.tankInhabitants);
  $$WaterReadingsTableTableManager get waterReadings =>
      $$WaterReadingsTableTableManager(_db, _db.waterReadings);
  $$VideoEventLogsTableTableManager get videoEventLogs =>
      $$VideoEventLogsTableTableManager(_db, _db.videoEventLogs);
  $$BehaviorSnapshotsTableTableManager get behaviorSnapshots =>
      $$BehaviorSnapshotsTableTableManager(_db, _db.behaviorSnapshots);
  $$AdvisorRecommendationsTableTableManager get advisorRecommendations =>
      $$AdvisorRecommendationsTableTableManager(
        _db,
        _db.advisorRecommendations,
      );
  $$SensorDevicesTableTableManager get sensorDevices =>
      $$SensorDevicesTableTableManager(_db, _db.sensorDevices);
  $$SensorTodoItemsTableTableManager get sensorTodoItems =>
      $$SensorTodoItemsTableTableManager(_db, _db.sensorTodoItems);
  $$UserContextLogsTableTableManager get userContextLogs =>
      $$UserContextLogsTableTableManager(_db, _db.userContextLogs);
  $$AlertNotificationsTableTableManager get alertNotifications =>
      $$AlertNotificationsTableTableManager(_db, _db.alertNotifications);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AquariumsTableTable extends AquariumsTable
    with TableInfo<$AquariumsTableTable, AquariumsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AquariumsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tankTypeMeta = const VerificationMeta(
    'tankType',
  );
  @override
  late final GeneratedColumn<String> tankType = GeneratedColumn<String>(
    'tank_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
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
  static const VerificationMeta _cyclingStatusMeta = const VerificationMeta(
    'cyclingStatus',
  );
  @override
  late final GeneratedColumn<String> cyclingStatus = GeneratedColumn<String>(
    'cycling_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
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
  static const VerificationMeta _plantDensityMeta = const VerificationMeta(
    'plantDensity',
  );
  @override
  late final GeneratedColumn<String> plantDensity = GeneratedColumn<String>(
    'plant_density',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waterSourceMeta = const VerificationMeta(
    'waterSource',
  );
  @override
  late final GeneratedColumn<String> waterSource = GeneratedColumn<String>(
    'water_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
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
  static const VerificationMeta _cameraSourceModeMeta = const VerificationMeta(
    'cameraSourceMode',
  );
  @override
  late final GeneratedColumn<String> cameraSourceMode = GeneratedColumn<String>(
    'camera_source_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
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
  static const VerificationMeta _closerMonitoringEnabledMeta =
      const VerificationMeta('closerMonitoringEnabled');
  @override
  late final GeneratedColumn<bool> closerMonitoringEnabled =
      GeneratedColumn<bool>(
        'closer_monitoring_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("closer_monitoring_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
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
    closerMonitoringEnabled,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'aquariums_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AquariumsTableData> instance, {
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
    if (data.containsKey('tank_type')) {
      context.handle(
        _tankTypeMeta,
        tankType.isAcceptableOrUnknown(data['tank_type']!, _tankTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_tankTypeMeta);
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
    if (data.containsKey('cycling_status')) {
      context.handle(
        _cyclingStatusMeta,
        cyclingStatus.isAcceptableOrUnknown(
          data['cycling_status']!,
          _cyclingStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cyclingStatusMeta);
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
    if (data.containsKey('plant_density')) {
      context.handle(
        _plantDensityMeta,
        plantDensity.isAcceptableOrUnknown(
          data['plant_density']!,
          _plantDensityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plantDensityMeta);
    }
    if (data.containsKey('water_source')) {
      context.handle(
        _waterSourceMeta,
        waterSource.isAcceptableOrUnknown(
          data['water_source']!,
          _waterSourceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_waterSourceMeta);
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
    if (data.containsKey('camera_source_mode')) {
      context.handle(
        _cameraSourceModeMeta,
        cameraSourceMode.isAcceptableOrUnknown(
          data['camera_source_mode']!,
          _cameraSourceModeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cameraSourceModeMeta);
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
    if (data.containsKey('closer_monitoring_enabled')) {
      context.handle(
        _closerMonitoringEnabledMeta,
        closerMonitoringEnabled.isAcceptableOrUnknown(
          data['closer_monitoring_enabled']!,
          _closerMonitoringEnabledMeta,
        ),
      );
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
  AquariumsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AquariumsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      tankType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tank_type'],
      )!,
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
      cyclingStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cycling_status'],
      )!,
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
      plantDensity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plant_density'],
      )!,
      waterSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}water_source'],
      )!,
      feedingSchedule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feeding_schedule'],
      )!,
      cameraSourceMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}camera_source_mode'],
      )!,
      rtspUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rtsp_url'],
      ),
      is24x7MonitoringEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is24x7_monitoring_enabled'],
      )!,
      closerMonitoringEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}closer_monitoring_enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AquariumsTableTable createAlias(String alias) {
    return $AquariumsTableTable(attachedDatabase, alias);
  }
}

class AquariumsTableData extends DataClass
    implements Insertable<AquariumsTableData> {
  final String id;
  final String name;
  final String tankType;
  final double volumeLiters;
  final double lengthCm;
  final double widthCm;
  final double heightCm;
  final DateTime setupDate;
  final String cyclingStatus;
  final String filterDescription;
  final int heaterWattage;
  final bool co2Enabled;
  final double lightingHoursPerDay;
  final String substrateType;
  final String plantDensity;
  final String waterSource;
  final String feedingSchedule;
  final String cameraSourceMode;
  final String? rtspUrl;
  final bool is24x7MonitoringEnabled;
  final bool closerMonitoringEnabled;
  final DateTime createdAt;
  const AquariumsTableData({
    required this.id,
    required this.name,
    required this.tankType,
    required this.volumeLiters,
    required this.lengthCm,
    required this.widthCm,
    required this.heightCm,
    required this.setupDate,
    required this.cyclingStatus,
    required this.filterDescription,
    required this.heaterWattage,
    required this.co2Enabled,
    required this.lightingHoursPerDay,
    required this.substrateType,
    required this.plantDensity,
    required this.waterSource,
    required this.feedingSchedule,
    required this.cameraSourceMode,
    this.rtspUrl,
    required this.is24x7MonitoringEnabled,
    required this.closerMonitoringEnabled,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['tank_type'] = Variable<String>(tankType);
    map['volume_liters'] = Variable<double>(volumeLiters);
    map['length_cm'] = Variable<double>(lengthCm);
    map['width_cm'] = Variable<double>(widthCm);
    map['height_cm'] = Variable<double>(heightCm);
    map['setup_date'] = Variable<DateTime>(setupDate);
    map['cycling_status'] = Variable<String>(cyclingStatus);
    map['filter_description'] = Variable<String>(filterDescription);
    map['heater_wattage'] = Variable<int>(heaterWattage);
    map['co2_enabled'] = Variable<bool>(co2Enabled);
    map['lighting_hours_per_day'] = Variable<double>(lightingHoursPerDay);
    map['substrate_type'] = Variable<String>(substrateType);
    map['plant_density'] = Variable<String>(plantDensity);
    map['water_source'] = Variable<String>(waterSource);
    map['feeding_schedule'] = Variable<String>(feedingSchedule);
    map['camera_source_mode'] = Variable<String>(cameraSourceMode);
    if (!nullToAbsent || rtspUrl != null) {
      map['rtsp_url'] = Variable<String>(rtspUrl);
    }
    map['is24x7_monitoring_enabled'] = Variable<bool>(is24x7MonitoringEnabled);
    map['closer_monitoring_enabled'] = Variable<bool>(closerMonitoringEnabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AquariumsTableCompanion toCompanion(bool nullToAbsent) {
    return AquariumsTableCompanion(
      id: Value(id),
      name: Value(name),
      tankType: Value(tankType),
      volumeLiters: Value(volumeLiters),
      lengthCm: Value(lengthCm),
      widthCm: Value(widthCm),
      heightCm: Value(heightCm),
      setupDate: Value(setupDate),
      cyclingStatus: Value(cyclingStatus),
      filterDescription: Value(filterDescription),
      heaterWattage: Value(heaterWattage),
      co2Enabled: Value(co2Enabled),
      lightingHoursPerDay: Value(lightingHoursPerDay),
      substrateType: Value(substrateType),
      plantDensity: Value(plantDensity),
      waterSource: Value(waterSource),
      feedingSchedule: Value(feedingSchedule),
      cameraSourceMode: Value(cameraSourceMode),
      rtspUrl: rtspUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(rtspUrl),
      is24x7MonitoringEnabled: Value(is24x7MonitoringEnabled),
      closerMonitoringEnabled: Value(closerMonitoringEnabled),
      createdAt: Value(createdAt),
    );
  }

  factory AquariumsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AquariumsTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      tankType: serializer.fromJson<String>(json['tankType']),
      volumeLiters: serializer.fromJson<double>(json['volumeLiters']),
      lengthCm: serializer.fromJson<double>(json['lengthCm']),
      widthCm: serializer.fromJson<double>(json['widthCm']),
      heightCm: serializer.fromJson<double>(json['heightCm']),
      setupDate: serializer.fromJson<DateTime>(json['setupDate']),
      cyclingStatus: serializer.fromJson<String>(json['cyclingStatus']),
      filterDescription: serializer.fromJson<String>(json['filterDescription']),
      heaterWattage: serializer.fromJson<int>(json['heaterWattage']),
      co2Enabled: serializer.fromJson<bool>(json['co2Enabled']),
      lightingHoursPerDay: serializer.fromJson<double>(
        json['lightingHoursPerDay'],
      ),
      substrateType: serializer.fromJson<String>(json['substrateType']),
      plantDensity: serializer.fromJson<String>(json['plantDensity']),
      waterSource: serializer.fromJson<String>(json['waterSource']),
      feedingSchedule: serializer.fromJson<String>(json['feedingSchedule']),
      cameraSourceMode: serializer.fromJson<String>(json['cameraSourceMode']),
      rtspUrl: serializer.fromJson<String?>(json['rtspUrl']),
      is24x7MonitoringEnabled: serializer.fromJson<bool>(
        json['is24x7MonitoringEnabled'],
      ),
      closerMonitoringEnabled: serializer.fromJson<bool>(
        json['closerMonitoringEnabled'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'tankType': serializer.toJson<String>(tankType),
      'volumeLiters': serializer.toJson<double>(volumeLiters),
      'lengthCm': serializer.toJson<double>(lengthCm),
      'widthCm': serializer.toJson<double>(widthCm),
      'heightCm': serializer.toJson<double>(heightCm),
      'setupDate': serializer.toJson<DateTime>(setupDate),
      'cyclingStatus': serializer.toJson<String>(cyclingStatus),
      'filterDescription': serializer.toJson<String>(filterDescription),
      'heaterWattage': serializer.toJson<int>(heaterWattage),
      'co2Enabled': serializer.toJson<bool>(co2Enabled),
      'lightingHoursPerDay': serializer.toJson<double>(lightingHoursPerDay),
      'substrateType': serializer.toJson<String>(substrateType),
      'plantDensity': serializer.toJson<String>(plantDensity),
      'waterSource': serializer.toJson<String>(waterSource),
      'feedingSchedule': serializer.toJson<String>(feedingSchedule),
      'cameraSourceMode': serializer.toJson<String>(cameraSourceMode),
      'rtspUrl': serializer.toJson<String?>(rtspUrl),
      'is24x7MonitoringEnabled': serializer.toJson<bool>(
        is24x7MonitoringEnabled,
      ),
      'closerMonitoringEnabled': serializer.toJson<bool>(
        closerMonitoringEnabled,
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AquariumsTableData copyWith({
    String? id,
    String? name,
    String? tankType,
    double? volumeLiters,
    double? lengthCm,
    double? widthCm,
    double? heightCm,
    DateTime? setupDate,
    String? cyclingStatus,
    String? filterDescription,
    int? heaterWattage,
    bool? co2Enabled,
    double? lightingHoursPerDay,
    String? substrateType,
    String? plantDensity,
    String? waterSource,
    String? feedingSchedule,
    String? cameraSourceMode,
    Value<String?> rtspUrl = const Value.absent(),
    bool? is24x7MonitoringEnabled,
    bool? closerMonitoringEnabled,
    DateTime? createdAt,
  }) => AquariumsTableData(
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
    rtspUrl: rtspUrl.present ? rtspUrl.value : this.rtspUrl,
    is24x7MonitoringEnabled:
        is24x7MonitoringEnabled ?? this.is24x7MonitoringEnabled,
    closerMonitoringEnabled:
        closerMonitoringEnabled ?? this.closerMonitoringEnabled,
    createdAt: createdAt ?? this.createdAt,
  );
  AquariumsTableData copyWithCompanion(AquariumsTableCompanion data) {
    return AquariumsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      tankType: data.tankType.present ? data.tankType.value : this.tankType,
      volumeLiters: data.volumeLiters.present
          ? data.volumeLiters.value
          : this.volumeLiters,
      lengthCm: data.lengthCm.present ? data.lengthCm.value : this.lengthCm,
      widthCm: data.widthCm.present ? data.widthCm.value : this.widthCm,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      setupDate: data.setupDate.present ? data.setupDate.value : this.setupDate,
      cyclingStatus: data.cyclingStatus.present
          ? data.cyclingStatus.value
          : this.cyclingStatus,
      filterDescription: data.filterDescription.present
          ? data.filterDescription.value
          : this.filterDescription,
      heaterWattage: data.heaterWattage.present
          ? data.heaterWattage.value
          : this.heaterWattage,
      co2Enabled: data.co2Enabled.present
          ? data.co2Enabled.value
          : this.co2Enabled,
      lightingHoursPerDay: data.lightingHoursPerDay.present
          ? data.lightingHoursPerDay.value
          : this.lightingHoursPerDay,
      substrateType: data.substrateType.present
          ? data.substrateType.value
          : this.substrateType,
      plantDensity: data.plantDensity.present
          ? data.plantDensity.value
          : this.plantDensity,
      waterSource: data.waterSource.present
          ? data.waterSource.value
          : this.waterSource,
      feedingSchedule: data.feedingSchedule.present
          ? data.feedingSchedule.value
          : this.feedingSchedule,
      cameraSourceMode: data.cameraSourceMode.present
          ? data.cameraSourceMode.value
          : this.cameraSourceMode,
      rtspUrl: data.rtspUrl.present ? data.rtspUrl.value : this.rtspUrl,
      is24x7MonitoringEnabled: data.is24x7MonitoringEnabled.present
          ? data.is24x7MonitoringEnabled.value
          : this.is24x7MonitoringEnabled,
      closerMonitoringEnabled: data.closerMonitoringEnabled.present
          ? data.closerMonitoringEnabled.value
          : this.closerMonitoringEnabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AquariumsTableData(')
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
          ..write('closerMonitoringEnabled: $closerMonitoringEnabled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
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
    closerMonitoringEnabled,
    createdAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AquariumsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.tankType == this.tankType &&
          other.volumeLiters == this.volumeLiters &&
          other.lengthCm == this.lengthCm &&
          other.widthCm == this.widthCm &&
          other.heightCm == this.heightCm &&
          other.setupDate == this.setupDate &&
          other.cyclingStatus == this.cyclingStatus &&
          other.filterDescription == this.filterDescription &&
          other.heaterWattage == this.heaterWattage &&
          other.co2Enabled == this.co2Enabled &&
          other.lightingHoursPerDay == this.lightingHoursPerDay &&
          other.substrateType == this.substrateType &&
          other.plantDensity == this.plantDensity &&
          other.waterSource == this.waterSource &&
          other.feedingSchedule == this.feedingSchedule &&
          other.cameraSourceMode == this.cameraSourceMode &&
          other.rtspUrl == this.rtspUrl &&
          other.is24x7MonitoringEnabled == this.is24x7MonitoringEnabled &&
          other.closerMonitoringEnabled == this.closerMonitoringEnabled &&
          other.createdAt == this.createdAt);
}

class AquariumsTableCompanion extends UpdateCompanion<AquariumsTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> tankType;
  final Value<double> volumeLiters;
  final Value<double> lengthCm;
  final Value<double> widthCm;
  final Value<double> heightCm;
  final Value<DateTime> setupDate;
  final Value<String> cyclingStatus;
  final Value<String> filterDescription;
  final Value<int> heaterWattage;
  final Value<bool> co2Enabled;
  final Value<double> lightingHoursPerDay;
  final Value<String> substrateType;
  final Value<String> plantDensity;
  final Value<String> waterSource;
  final Value<String> feedingSchedule;
  final Value<String> cameraSourceMode;
  final Value<String?> rtspUrl;
  final Value<bool> is24x7MonitoringEnabled;
  final Value<bool> closerMonitoringEnabled;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AquariumsTableCompanion({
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
    this.closerMonitoringEnabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AquariumsTableCompanion.insert({
    required String id,
    required String name,
    required String tankType,
    required double volumeLiters,
    required double lengthCm,
    required double widthCm,
    required double heightCm,
    required DateTime setupDate,
    required String cyclingStatus,
    required String filterDescription,
    required int heaterWattage,
    required bool co2Enabled,
    required double lightingHoursPerDay,
    required String substrateType,
    required String plantDensity,
    required String waterSource,
    required String feedingSchedule,
    required String cameraSourceMode,
    this.rtspUrl = const Value.absent(),
    required bool is24x7MonitoringEnabled,
    this.closerMonitoringEnabled = const Value.absent(),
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
  static Insertable<AquariumsTableData> custom({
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
    Expression<bool>? closerMonitoringEnabled,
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
      if (closerMonitoringEnabled != null)
        'closer_monitoring_enabled': closerMonitoringEnabled,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AquariumsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? tankType,
    Value<double>? volumeLiters,
    Value<double>? lengthCm,
    Value<double>? widthCm,
    Value<double>? heightCm,
    Value<DateTime>? setupDate,
    Value<String>? cyclingStatus,
    Value<String>? filterDescription,
    Value<int>? heaterWattage,
    Value<bool>? co2Enabled,
    Value<double>? lightingHoursPerDay,
    Value<String>? substrateType,
    Value<String>? plantDensity,
    Value<String>? waterSource,
    Value<String>? feedingSchedule,
    Value<String>? cameraSourceMode,
    Value<String?>? rtspUrl,
    Value<bool>? is24x7MonitoringEnabled,
    Value<bool>? closerMonitoringEnabled,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AquariumsTableCompanion(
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
      closerMonitoringEnabled:
          closerMonitoringEnabled ?? this.closerMonitoringEnabled,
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
      map['tank_type'] = Variable<String>(tankType.value);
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
      map['cycling_status'] = Variable<String>(cyclingStatus.value);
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
      map['plant_density'] = Variable<String>(plantDensity.value);
    }
    if (waterSource.present) {
      map['water_source'] = Variable<String>(waterSource.value);
    }
    if (feedingSchedule.present) {
      map['feeding_schedule'] = Variable<String>(feedingSchedule.value);
    }
    if (cameraSourceMode.present) {
      map['camera_source_mode'] = Variable<String>(cameraSourceMode.value);
    }
    if (rtspUrl.present) {
      map['rtsp_url'] = Variable<String>(rtspUrl.value);
    }
    if (is24x7MonitoringEnabled.present) {
      map['is24x7_monitoring_enabled'] = Variable<bool>(
        is24x7MonitoringEnabled.value,
      );
    }
    if (closerMonitoringEnabled.present) {
      map['closer_monitoring_enabled'] = Variable<bool>(
        closerMonitoringEnabled.value,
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
    return (StringBuffer('AquariumsTableCompanion(')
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
          ..write('closerMonitoringEnabled: $closerMonitoringEnabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FishSpeciesTableTable extends FishSpeciesTable
    with TableInfo<$FishSpeciesTableTable, FishSpeciesTableData> {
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
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waterTypeMeta = const VerificationMeta(
    'waterType',
  );
  @override
  late final GeneratedColumn<String> waterType = GeneratedColumn<String>(
    'water_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minTankLitersMeta = const VerificationMeta(
    'minTankLiters',
  );
  @override
  late final GeneratedColumn<double> minTankLiters = GeneratedColumn<double>(
    'min_tank_liters',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
  static const VerificationMeta _temperamentMeta = const VerificationMeta(
    'temperament',
  );
  @override
  late final GeneratedColumn<String> temperament = GeneratedColumn<String>(
    'temperament',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _swimmingZoneMeta = const VerificationMeta(
    'swimmingZone',
  );
  @override
  late final GeneratedColumn<String> swimmingZone = GeneratedColumn<String>(
    'swimming_zone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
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
  static const VerificationMeta _careDifficultyMeta = const VerificationMeta(
    'careDifficulty',
  );
  @override
  late final GeneratedColumn<String> careDifficulty = GeneratedColumn<String>(
    'care_difficulty',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fish_species_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<FishSpeciesTableData> instance, {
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
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('water_type')) {
      context.handle(
        _waterTypeMeta,
        waterType.isAcceptableOrUnknown(data['water_type']!, _waterTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_waterTypeMeta);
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
    if (data.containsKey('temperament')) {
      context.handle(
        _temperamentMeta,
        temperament.isAcceptableOrUnknown(
          data['temperament']!,
          _temperamentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_temperamentMeta);
    }
    if (data.containsKey('swimming_zone')) {
      context.handle(
        _swimmingZoneMeta,
        swimmingZone.isAcceptableOrUnknown(
          data['swimming_zone']!,
          _swimmingZoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_swimmingZoneMeta);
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
    if (data.containsKey('care_difficulty')) {
      context.handle(
        _careDifficultyMeta,
        careDifficulty.isAcceptableOrUnknown(
          data['care_difficulty']!,
          _careDifficultyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_careDifficultyMeta);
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FishSpeciesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FishSpeciesTableData(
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
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      waterType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}water_type'],
      )!,
      minTankLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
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
      temperament: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}temperament'],
      )!,
      swimmingZone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}swimming_zone'],
      )!,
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
      careDifficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}care_difficulty'],
      )!,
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
    );
  }

  @override
  $FishSpeciesTableTable createAlias(String alias) {
    return $FishSpeciesTableTable(attachedDatabase, alias);
  }
}

class FishSpeciesTableData extends DataClass
    implements Insertable<FishSpeciesTableData> {
  final String id;
  final String polishName;
  final String scientificName;
  final String category;
  final String waterType;
  final double minTankLiters;
  final double tempMinC;
  final double tempMaxC;
  final double phMin;
  final double phMax;
  final double ghMin;
  final double ghMax;
  final String temperament;
  final String swimmingZone;
  final int minSchoolSize;
  final double maxLengthCm;
  final double bioloadScore;
  final String careDifficulty;
  final String diet;
  final bool invertebrateSafe;
  final bool plantSafe;
  final String compatibilityNotesPl;
  const FishSpeciesTableData({
    required this.id,
    required this.polishName,
    required this.scientificName,
    required this.category,
    required this.waterType,
    required this.minTankLiters,
    required this.tempMinC,
    required this.tempMaxC,
    required this.phMin,
    required this.phMax,
    required this.ghMin,
    required this.ghMax,
    required this.temperament,
    required this.swimmingZone,
    required this.minSchoolSize,
    required this.maxLengthCm,
    required this.bioloadScore,
    required this.careDifficulty,
    required this.diet,
    required this.invertebrateSafe,
    required this.plantSafe,
    required this.compatibilityNotesPl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['polish_name'] = Variable<String>(polishName);
    map['scientific_name'] = Variable<String>(scientificName);
    map['category'] = Variable<String>(category);
    map['water_type'] = Variable<String>(waterType);
    map['min_tank_liters'] = Variable<double>(minTankLiters);
    map['temp_min_c'] = Variable<double>(tempMinC);
    map['temp_max_c'] = Variable<double>(tempMaxC);
    map['ph_min'] = Variable<double>(phMin);
    map['ph_max'] = Variable<double>(phMax);
    map['gh_min'] = Variable<double>(ghMin);
    map['gh_max'] = Variable<double>(ghMax);
    map['temperament'] = Variable<String>(temperament);
    map['swimming_zone'] = Variable<String>(swimmingZone);
    map['min_school_size'] = Variable<int>(minSchoolSize);
    map['max_length_cm'] = Variable<double>(maxLengthCm);
    map['bioload_score'] = Variable<double>(bioloadScore);
    map['care_difficulty'] = Variable<String>(careDifficulty);
    map['diet'] = Variable<String>(diet);
    map['invertebrate_safe'] = Variable<bool>(invertebrateSafe);
    map['plant_safe'] = Variable<bool>(plantSafe);
    map['compatibility_notes_pl'] = Variable<String>(compatibilityNotesPl);
    return map;
  }

  FishSpeciesTableCompanion toCompanion(bool nullToAbsent) {
    return FishSpeciesTableCompanion(
      id: Value(id),
      polishName: Value(polishName),
      scientificName: Value(scientificName),
      category: Value(category),
      waterType: Value(waterType),
      minTankLiters: Value(minTankLiters),
      tempMinC: Value(tempMinC),
      tempMaxC: Value(tempMaxC),
      phMin: Value(phMin),
      phMax: Value(phMax),
      ghMin: Value(ghMin),
      ghMax: Value(ghMax),
      temperament: Value(temperament),
      swimmingZone: Value(swimmingZone),
      minSchoolSize: Value(minSchoolSize),
      maxLengthCm: Value(maxLengthCm),
      bioloadScore: Value(bioloadScore),
      careDifficulty: Value(careDifficulty),
      diet: Value(diet),
      invertebrateSafe: Value(invertebrateSafe),
      plantSafe: Value(plantSafe),
      compatibilityNotesPl: Value(compatibilityNotesPl),
    );
  }

  factory FishSpeciesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FishSpeciesTableData(
      id: serializer.fromJson<String>(json['id']),
      polishName: serializer.fromJson<String>(json['polishName']),
      scientificName: serializer.fromJson<String>(json['scientificName']),
      category: serializer.fromJson<String>(json['category']),
      waterType: serializer.fromJson<String>(json['waterType']),
      minTankLiters: serializer.fromJson<double>(json['minTankLiters']),
      tempMinC: serializer.fromJson<double>(json['tempMinC']),
      tempMaxC: serializer.fromJson<double>(json['tempMaxC']),
      phMin: serializer.fromJson<double>(json['phMin']),
      phMax: serializer.fromJson<double>(json['phMax']),
      ghMin: serializer.fromJson<double>(json['ghMin']),
      ghMax: serializer.fromJson<double>(json['ghMax']),
      temperament: serializer.fromJson<String>(json['temperament']),
      swimmingZone: serializer.fromJson<String>(json['swimmingZone']),
      minSchoolSize: serializer.fromJson<int>(json['minSchoolSize']),
      maxLengthCm: serializer.fromJson<double>(json['maxLengthCm']),
      bioloadScore: serializer.fromJson<double>(json['bioloadScore']),
      careDifficulty: serializer.fromJson<String>(json['careDifficulty']),
      diet: serializer.fromJson<String>(json['diet']),
      invertebrateSafe: serializer.fromJson<bool>(json['invertebrateSafe']),
      plantSafe: serializer.fromJson<bool>(json['plantSafe']),
      compatibilityNotesPl: serializer.fromJson<String>(
        json['compatibilityNotesPl'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'polishName': serializer.toJson<String>(polishName),
      'scientificName': serializer.toJson<String>(scientificName),
      'category': serializer.toJson<String>(category),
      'waterType': serializer.toJson<String>(waterType),
      'minTankLiters': serializer.toJson<double>(minTankLiters),
      'tempMinC': serializer.toJson<double>(tempMinC),
      'tempMaxC': serializer.toJson<double>(tempMaxC),
      'phMin': serializer.toJson<double>(phMin),
      'phMax': serializer.toJson<double>(phMax),
      'ghMin': serializer.toJson<double>(ghMin),
      'ghMax': serializer.toJson<double>(ghMax),
      'temperament': serializer.toJson<String>(temperament),
      'swimmingZone': serializer.toJson<String>(swimmingZone),
      'minSchoolSize': serializer.toJson<int>(minSchoolSize),
      'maxLengthCm': serializer.toJson<double>(maxLengthCm),
      'bioloadScore': serializer.toJson<double>(bioloadScore),
      'careDifficulty': serializer.toJson<String>(careDifficulty),
      'diet': serializer.toJson<String>(diet),
      'invertebrateSafe': serializer.toJson<bool>(invertebrateSafe),
      'plantSafe': serializer.toJson<bool>(plantSafe),
      'compatibilityNotesPl': serializer.toJson<String>(compatibilityNotesPl),
    };
  }

  FishSpeciesTableData copyWith({
    String? id,
    String? polishName,
    String? scientificName,
    String? category,
    String? waterType,
    double? minTankLiters,
    double? tempMinC,
    double? tempMaxC,
    double? phMin,
    double? phMax,
    double? ghMin,
    double? ghMax,
    String? temperament,
    String? swimmingZone,
    int? minSchoolSize,
    double? maxLengthCm,
    double? bioloadScore,
    String? careDifficulty,
    String? diet,
    bool? invertebrateSafe,
    bool? plantSafe,
    String? compatibilityNotesPl,
  }) => FishSpeciesTableData(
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
  );
  FishSpeciesTableData copyWithCompanion(FishSpeciesTableCompanion data) {
    return FishSpeciesTableData(
      id: data.id.present ? data.id.value : this.id,
      polishName: data.polishName.present
          ? data.polishName.value
          : this.polishName,
      scientificName: data.scientificName.present
          ? data.scientificName.value
          : this.scientificName,
      category: data.category.present ? data.category.value : this.category,
      waterType: data.waterType.present ? data.waterType.value : this.waterType,
      minTankLiters: data.minTankLiters.present
          ? data.minTankLiters.value
          : this.minTankLiters,
      tempMinC: data.tempMinC.present ? data.tempMinC.value : this.tempMinC,
      tempMaxC: data.tempMaxC.present ? data.tempMaxC.value : this.tempMaxC,
      phMin: data.phMin.present ? data.phMin.value : this.phMin,
      phMax: data.phMax.present ? data.phMax.value : this.phMax,
      ghMin: data.ghMin.present ? data.ghMin.value : this.ghMin,
      ghMax: data.ghMax.present ? data.ghMax.value : this.ghMax,
      temperament: data.temperament.present
          ? data.temperament.value
          : this.temperament,
      swimmingZone: data.swimmingZone.present
          ? data.swimmingZone.value
          : this.swimmingZone,
      minSchoolSize: data.minSchoolSize.present
          ? data.minSchoolSize.value
          : this.minSchoolSize,
      maxLengthCm: data.maxLengthCm.present
          ? data.maxLengthCm.value
          : this.maxLengthCm,
      bioloadScore: data.bioloadScore.present
          ? data.bioloadScore.value
          : this.bioloadScore,
      careDifficulty: data.careDifficulty.present
          ? data.careDifficulty.value
          : this.careDifficulty,
      diet: data.diet.present ? data.diet.value : this.diet,
      invertebrateSafe: data.invertebrateSafe.present
          ? data.invertebrateSafe.value
          : this.invertebrateSafe,
      plantSafe: data.plantSafe.present ? data.plantSafe.value : this.plantSafe,
      compatibilityNotesPl: data.compatibilityNotesPl.present
          ? data.compatibilityNotesPl.value
          : this.compatibilityNotesPl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FishSpeciesTableData(')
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
          ..write('compatibilityNotesPl: $compatibilityNotesPl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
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
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FishSpeciesTableData &&
          other.id == this.id &&
          other.polishName == this.polishName &&
          other.scientificName == this.scientificName &&
          other.category == this.category &&
          other.waterType == this.waterType &&
          other.minTankLiters == this.minTankLiters &&
          other.tempMinC == this.tempMinC &&
          other.tempMaxC == this.tempMaxC &&
          other.phMin == this.phMin &&
          other.phMax == this.phMax &&
          other.ghMin == this.ghMin &&
          other.ghMax == this.ghMax &&
          other.temperament == this.temperament &&
          other.swimmingZone == this.swimmingZone &&
          other.minSchoolSize == this.minSchoolSize &&
          other.maxLengthCm == this.maxLengthCm &&
          other.bioloadScore == this.bioloadScore &&
          other.careDifficulty == this.careDifficulty &&
          other.diet == this.diet &&
          other.invertebrateSafe == this.invertebrateSafe &&
          other.plantSafe == this.plantSafe &&
          other.compatibilityNotesPl == this.compatibilityNotesPl);
}

class FishSpeciesTableCompanion extends UpdateCompanion<FishSpeciesTableData> {
  final Value<String> id;
  final Value<String> polishName;
  final Value<String> scientificName;
  final Value<String> category;
  final Value<String> waterType;
  final Value<double> minTankLiters;
  final Value<double> tempMinC;
  final Value<double> tempMaxC;
  final Value<double> phMin;
  final Value<double> phMax;
  final Value<double> ghMin;
  final Value<double> ghMax;
  final Value<String> temperament;
  final Value<String> swimmingZone;
  final Value<int> minSchoolSize;
  final Value<double> maxLengthCm;
  final Value<double> bioloadScore;
  final Value<String> careDifficulty;
  final Value<String> diet;
  final Value<bool> invertebrateSafe;
  final Value<bool> plantSafe;
  final Value<String> compatibilityNotesPl;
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
    this.rowid = const Value.absent(),
  });
  FishSpeciesTableCompanion.insert({
    required String id,
    required String polishName,
    required String scientificName,
    required String category,
    required String waterType,
    required double minTankLiters,
    required double tempMinC,
    required double tempMaxC,
    required double phMin,
    required double phMax,
    required double ghMin,
    required double ghMax,
    required String temperament,
    required String swimmingZone,
    required int minSchoolSize,
    required double maxLengthCm,
    required double bioloadScore,
    required String careDifficulty,
    required String diet,
    required bool invertebrateSafe,
    required bool plantSafe,
    required String compatibilityNotesPl,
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
  static Insertable<FishSpeciesTableData> custom({
    Expression<String>? id,
    Expression<String>? polishName,
    Expression<String>? scientificName,
    Expression<String>? category,
    Expression<String>? waterType,
    Expression<double>? minTankLiters,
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
      if (rowid != null) 'rowid': rowid,
    });
  }

  FishSpeciesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? polishName,
    Value<String>? scientificName,
    Value<String>? category,
    Value<String>? waterType,
    Value<double>? minTankLiters,
    Value<double>? tempMinC,
    Value<double>? tempMaxC,
    Value<double>? phMin,
    Value<double>? phMax,
    Value<double>? ghMin,
    Value<double>? ghMax,
    Value<String>? temperament,
    Value<String>? swimmingZone,
    Value<int>? minSchoolSize,
    Value<double>? maxLengthCm,
    Value<double>? bioloadScore,
    Value<String>? careDifficulty,
    Value<String>? diet,
    Value<bool>? invertebrateSafe,
    Value<bool>? plantSafe,
    Value<String>? compatibilityNotesPl,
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
      map['category'] = Variable<String>(category.value);
    }
    if (waterType.present) {
      map['water_type'] = Variable<String>(waterType.value);
    }
    if (minTankLiters.present) {
      map['min_tank_liters'] = Variable<double>(minTankLiters.value);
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
      map['temperament'] = Variable<String>(temperament.value);
    }
    if (swimmingZone.present) {
      map['swimming_zone'] = Variable<String>(swimmingZone.value);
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
      map['care_difficulty'] = Variable<String>(careDifficulty.value);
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
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TankInhabitantsTableTable extends TankInhabitantsTable
    with TableInfo<$TankInhabitantsTableTable, TankInhabitantsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TankInhabitantsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _discoverySourceMeta = const VerificationMeta(
    'discoverySource',
  );
  @override
  late final GeneratedColumn<String> discoverySource = GeneratedColumn<String>(
    'discovery_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _healthStateMeta = const VerificationMeta(
    'healthState',
  );
  @override
  late final GeneratedColumn<String> healthState = GeneratedColumn<String>(
    'health_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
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
  static const VerificationMeta _fishNamesJsonMeta = const VerificationMeta(
    'fishNamesJson',
  );
  @override
  late final GeneratedColumn<String> fishNamesJson = GeneratedColumn<String>(
    'fish_names_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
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
    fishNamesJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tank_inhabitants_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TankInhabitantsTableData> instance, {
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
    if (data.containsKey('discovery_source')) {
      context.handle(
        _discoverySourceMeta,
        discoverySource.isAcceptableOrUnknown(
          data['discovery_source']!,
          _discoverySourceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_discoverySourceMeta);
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
    if (data.containsKey('health_state')) {
      context.handle(
        _healthStateMeta,
        healthState.isAcceptableOrUnknown(
          data['health_state']!,
          _healthStateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_healthStateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('fish_names_json')) {
      context.handle(
        _fishNamesJsonMeta,
        fishNamesJson.isAcceptableOrUnknown(
          data['fish_names_json']!,
          _fishNamesJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TankInhabitantsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TankInhabitantsTableData(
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
      discoverySource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discovery_source'],
      )!,
      detectionConfidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}detection_confidence'],
      ),
      healthState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}health_state'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      fishNamesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fish_names_json'],
      )!,
    );
  }

  @override
  $TankInhabitantsTableTable createAlias(String alias) {
    return $TankInhabitantsTableTable(attachedDatabase, alias);
  }
}

class TankInhabitantsTableData extends DataClass
    implements Insertable<TankInhabitantsTableData> {
  final String id;
  final String aquariumId;
  final String speciesId;
  final int quantity;
  final DateTime addedAt;
  final String discoverySource;
  final double? detectionConfidence;
  final String healthState;
  final String notes;

  /// JSON list of individual fish names (schema v3).
  final String fishNamesJson;
  const TankInhabitantsTableData({
    required this.id,
    required this.aquariumId,
    required this.speciesId,
    required this.quantity,
    required this.addedAt,
    required this.discoverySource,
    this.detectionConfidence,
    required this.healthState,
    required this.notes,
    required this.fishNamesJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['aquarium_id'] = Variable<String>(aquariumId);
    map['species_id'] = Variable<String>(speciesId);
    map['quantity'] = Variable<int>(quantity);
    map['added_at'] = Variable<DateTime>(addedAt);
    map['discovery_source'] = Variable<String>(discoverySource);
    if (!nullToAbsent || detectionConfidence != null) {
      map['detection_confidence'] = Variable<double>(detectionConfidence);
    }
    map['health_state'] = Variable<String>(healthState);
    map['notes'] = Variable<String>(notes);
    map['fish_names_json'] = Variable<String>(fishNamesJson);
    return map;
  }

  TankInhabitantsTableCompanion toCompanion(bool nullToAbsent) {
    return TankInhabitantsTableCompanion(
      id: Value(id),
      aquariumId: Value(aquariumId),
      speciesId: Value(speciesId),
      quantity: Value(quantity),
      addedAt: Value(addedAt),
      discoverySource: Value(discoverySource),
      detectionConfidence: detectionConfidence == null && nullToAbsent
          ? const Value.absent()
          : Value(detectionConfidence),
      healthState: Value(healthState),
      notes: Value(notes),
      fishNamesJson: Value(fishNamesJson),
    );
  }

  factory TankInhabitantsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TankInhabitantsTableData(
      id: serializer.fromJson<String>(json['id']),
      aquariumId: serializer.fromJson<String>(json['aquariumId']),
      speciesId: serializer.fromJson<String>(json['speciesId']),
      quantity: serializer.fromJson<int>(json['quantity']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
      discoverySource: serializer.fromJson<String>(json['discoverySource']),
      detectionConfidence: serializer.fromJson<double?>(
        json['detectionConfidence'],
      ),
      healthState: serializer.fromJson<String>(json['healthState']),
      notes: serializer.fromJson<String>(json['notes']),
      fishNamesJson: serializer.fromJson<String>(json['fishNamesJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'aquariumId': serializer.toJson<String>(aquariumId),
      'speciesId': serializer.toJson<String>(speciesId),
      'quantity': serializer.toJson<int>(quantity),
      'addedAt': serializer.toJson<DateTime>(addedAt),
      'discoverySource': serializer.toJson<String>(discoverySource),
      'detectionConfidence': serializer.toJson<double?>(detectionConfidence),
      'healthState': serializer.toJson<String>(healthState),
      'notes': serializer.toJson<String>(notes),
      'fishNamesJson': serializer.toJson<String>(fishNamesJson),
    };
  }

  TankInhabitantsTableData copyWith({
    String? id,
    String? aquariumId,
    String? speciesId,
    int? quantity,
    DateTime? addedAt,
    String? discoverySource,
    Value<double?> detectionConfidence = const Value.absent(),
    String? healthState,
    String? notes,
    String? fishNamesJson,
  }) => TankInhabitantsTableData(
    id: id ?? this.id,
    aquariumId: aquariumId ?? this.aquariumId,
    speciesId: speciesId ?? this.speciesId,
    quantity: quantity ?? this.quantity,
    addedAt: addedAt ?? this.addedAt,
    discoverySource: discoverySource ?? this.discoverySource,
    detectionConfidence: detectionConfidence.present
        ? detectionConfidence.value
        : this.detectionConfidence,
    healthState: healthState ?? this.healthState,
    notes: notes ?? this.notes,
    fishNamesJson: fishNamesJson ?? this.fishNamesJson,
  );
  TankInhabitantsTableData copyWithCompanion(
    TankInhabitantsTableCompanion data,
  ) {
    return TankInhabitantsTableData(
      id: data.id.present ? data.id.value : this.id,
      aquariumId: data.aquariumId.present
          ? data.aquariumId.value
          : this.aquariumId,
      speciesId: data.speciesId.present ? data.speciesId.value : this.speciesId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      discoverySource: data.discoverySource.present
          ? data.discoverySource.value
          : this.discoverySource,
      detectionConfidence: data.detectionConfidence.present
          ? data.detectionConfidence.value
          : this.detectionConfidence,
      healthState: data.healthState.present
          ? data.healthState.value
          : this.healthState,
      notes: data.notes.present ? data.notes.value : this.notes,
      fishNamesJson: data.fishNamesJson.present
          ? data.fishNamesJson.value
          : this.fishNamesJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TankInhabitantsTableData(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('speciesId: $speciesId, ')
          ..write('quantity: $quantity, ')
          ..write('addedAt: $addedAt, ')
          ..write('discoverySource: $discoverySource, ')
          ..write('detectionConfidence: $detectionConfidence, ')
          ..write('healthState: $healthState, ')
          ..write('notes: $notes, ')
          ..write('fishNamesJson: $fishNamesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    aquariumId,
    speciesId,
    quantity,
    addedAt,
    discoverySource,
    detectionConfidence,
    healthState,
    notes,
    fishNamesJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TankInhabitantsTableData &&
          other.id == this.id &&
          other.aquariumId == this.aquariumId &&
          other.speciesId == this.speciesId &&
          other.quantity == this.quantity &&
          other.addedAt == this.addedAt &&
          other.discoverySource == this.discoverySource &&
          other.detectionConfidence == this.detectionConfidence &&
          other.healthState == this.healthState &&
          other.notes == this.notes &&
          other.fishNamesJson == this.fishNamesJson);
}

class TankInhabitantsTableCompanion
    extends UpdateCompanion<TankInhabitantsTableData> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<String> speciesId;
  final Value<int> quantity;
  final Value<DateTime> addedAt;
  final Value<String> discoverySource;
  final Value<double?> detectionConfidence;
  final Value<String> healthState;
  final Value<String> notes;
  final Value<String> fishNamesJson;
  final Value<int> rowid;
  const TankInhabitantsTableCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.discoverySource = const Value.absent(),
    this.detectionConfidence = const Value.absent(),
    this.healthState = const Value.absent(),
    this.notes = const Value.absent(),
    this.fishNamesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TankInhabitantsTableCompanion.insert({
    required String id,
    required String aquariumId,
    required String speciesId,
    required int quantity,
    required DateTime addedAt,
    required String discoverySource,
    this.detectionConfidence = const Value.absent(),
    required String healthState,
    this.notes = const Value.absent(),
    this.fishNamesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       speciesId = Value(speciesId),
       quantity = Value(quantity),
       addedAt = Value(addedAt),
       discoverySource = Value(discoverySource),
       healthState = Value(healthState);
  static Insertable<TankInhabitantsTableData> custom({
    Expression<String>? id,
    Expression<String>? aquariumId,
    Expression<String>? speciesId,
    Expression<int>? quantity,
    Expression<DateTime>? addedAt,
    Expression<String>? discoverySource,
    Expression<double>? detectionConfidence,
    Expression<String>? healthState,
    Expression<String>? notes,
    Expression<String>? fishNamesJson,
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
      if (fishNamesJson != null) 'fish_names_json': fishNamesJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TankInhabitantsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<String>? speciesId,
    Value<int>? quantity,
    Value<DateTime>? addedAt,
    Value<String>? discoverySource,
    Value<double?>? detectionConfidence,
    Value<String>? healthState,
    Value<String>? notes,
    Value<String>? fishNamesJson,
    Value<int>? rowid,
  }) {
    return TankInhabitantsTableCompanion(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      speciesId: speciesId ?? this.speciesId,
      quantity: quantity ?? this.quantity,
      addedAt: addedAt ?? this.addedAt,
      discoverySource: discoverySource ?? this.discoverySource,
      detectionConfidence: detectionConfidence ?? this.detectionConfidence,
      healthState: healthState ?? this.healthState,
      notes: notes ?? this.notes,
      fishNamesJson: fishNamesJson ?? this.fishNamesJson,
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
      map['discovery_source'] = Variable<String>(discoverySource.value);
    }
    if (detectionConfidence.present) {
      map['detection_confidence'] = Variable<double>(detectionConfidence.value);
    }
    if (healthState.present) {
      map['health_state'] = Variable<String>(healthState.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (fishNamesJson.present) {
      map['fish_names_json'] = Variable<String>(fishNamesJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TankInhabitantsTableCompanion(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('speciesId: $speciesId, ')
          ..write('quantity: $quantity, ')
          ..write('addedAt: $addedAt, ')
          ..write('discoverySource: $discoverySource, ')
          ..write('detectionConfidence: $detectionConfidence, ')
          ..write('healthState: $healthState, ')
          ..write('notes: $notes, ')
          ..write('fishNamesJson: $fishNamesJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WaterReadingsTableTable extends WaterReadingsTable
    with TableInfo<$WaterReadingsTableTable, WaterReadingsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WaterReadingsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tempCMeta = const VerificationMeta('tempC');
  @override
  late final GeneratedColumn<double> tempC = GeneratedColumn<double>(
    'temp_c',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phMeta = const VerificationMeta('ph');
  @override
  late final GeneratedColumn<double> ph = GeneratedColumn<double>(
    'ph',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nh3MgLMeta = const VerificationMeta('nh3MgL');
  @override
  late final GeneratedColumn<double> nh3MgL = GeneratedColumn<double>(
    'nh3_mg_l',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _no2MgLMeta = const VerificationMeta('no2MgL');
  @override
  late final GeneratedColumn<double> no2MgL = GeneratedColumn<double>(
    'no2_mg_l',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _no3MgLMeta = const VerificationMeta('no3MgL');
  @override
  late final GeneratedColumn<double> no3MgL = GeneratedColumn<double>(
    'no3_mg_l',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ghDghMeta = const VerificationMeta('ghDgh');
  @override
  late final GeneratedColumn<double> ghDgh = GeneratedColumn<double>(
    'gh_dgh',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _khDkhMeta = const VerificationMeta('khDkh');
  @override
  late final GeneratedColumn<double> khDkh = GeneratedColumn<double>(
    'kh_dkh',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tdsPpmMeta = const VerificationMeta('tdsPpm');
  @override
  late final GeneratedColumn<double> tdsPpm = GeneratedColumn<double>(
    'tds_ppm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _salinityPptMeta = const VerificationMeta(
    'salinityPpt',
  );
  @override
  late final GeneratedColumn<double> salinityPpt = GeneratedColumn<double>(
    'salinity_ppt',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _dissolvedO2MgLMeta = const VerificationMeta(
    'dissolvedO2MgL',
  );
  @override
  late final GeneratedColumn<double> dissolvedO2MgL = GeneratedColumn<double>(
    'dissolved_o2_mg_l',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _co2PpmMeta = const VerificationMeta('co2Ppm');
  @override
  late final GeneratedColumn<double> co2Ppm = GeneratedColumn<double>(
    'co2_ppm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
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
  static const String $name = 'water_readings_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<WaterReadingsTableData> instance, {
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
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('temp_c')) {
      context.handle(
        _tempCMeta,
        tempC.isAcceptableOrUnknown(data['temp_c']!, _tempCMeta),
      );
    } else if (isInserting) {
      context.missing(_tempCMeta);
    }
    if (data.containsKey('ph')) {
      context.handle(_phMeta, ph.isAcceptableOrUnknown(data['ph']!, _phMeta));
    } else if (isInserting) {
      context.missing(_phMeta);
    }
    if (data.containsKey('nh3_mg_l')) {
      context.handle(
        _nh3MgLMeta,
        nh3MgL.isAcceptableOrUnknown(data['nh3_mg_l']!, _nh3MgLMeta),
      );
    } else if (isInserting) {
      context.missing(_nh3MgLMeta);
    }
    if (data.containsKey('no2_mg_l')) {
      context.handle(
        _no2MgLMeta,
        no2MgL.isAcceptableOrUnknown(data['no2_mg_l']!, _no2MgLMeta),
      );
    } else if (isInserting) {
      context.missing(_no2MgLMeta);
    }
    if (data.containsKey('no3_mg_l')) {
      context.handle(
        _no3MgLMeta,
        no3MgL.isAcceptableOrUnknown(data['no3_mg_l']!, _no3MgLMeta),
      );
    } else if (isInserting) {
      context.missing(_no3MgLMeta);
    }
    if (data.containsKey('gh_dgh')) {
      context.handle(
        _ghDghMeta,
        ghDgh.isAcceptableOrUnknown(data['gh_dgh']!, _ghDghMeta),
      );
    } else if (isInserting) {
      context.missing(_ghDghMeta);
    }
    if (data.containsKey('kh_dkh')) {
      context.handle(
        _khDkhMeta,
        khDkh.isAcceptableOrUnknown(data['kh_dkh']!, _khDkhMeta),
      );
    } else if (isInserting) {
      context.missing(_khDkhMeta);
    }
    if (data.containsKey('tds_ppm')) {
      context.handle(
        _tdsPpmMeta,
        tdsPpm.isAcceptableOrUnknown(data['tds_ppm']!, _tdsPpmMeta),
      );
    } else if (isInserting) {
      context.missing(_tdsPpmMeta);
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
    } else if (isInserting) {
      context.missing(_dissolvedO2MgLMeta);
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
  WaterReadingsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaterReadingsTableData(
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
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      tempC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temp_c'],
      )!,
      ph: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ph'],
      )!,
      nh3MgL: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nh3_mg_l'],
      )!,
      no2MgL: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}no2_mg_l'],
      )!,
      no3MgL: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}no3_mg_l'],
      )!,
      ghDgh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gh_dgh'],
      )!,
      khDkh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kh_dkh'],
      )!,
      tdsPpm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tds_ppm'],
      )!,
      salinityPpt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}salinity_ppt'],
      )!,
      dissolvedO2MgL: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dissolved_o2_mg_l'],
      )!,
      co2Ppm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}co2_ppm'],
      )!,
    );
  }

  @override
  $WaterReadingsTableTable createAlias(String alias) {
    return $WaterReadingsTableTable(attachedDatabase, alias);
  }
}

class WaterReadingsTableData extends DataClass
    implements Insertable<WaterReadingsTableData> {
  final String id;
  final String aquariumId;
  final DateTime recordedAt;
  final String source;
  final double tempC;
  final double ph;
  final double nh3MgL;
  final double no2MgL;
  final double no3MgL;
  final double ghDgh;
  final double khDkh;
  final double tdsPpm;
  final double salinityPpt;
  final double dissolvedO2MgL;
  final double co2Ppm;
  const WaterReadingsTableData({
    required this.id,
    required this.aquariumId,
    required this.recordedAt,
    required this.source,
    required this.tempC,
    required this.ph,
    required this.nh3MgL,
    required this.no2MgL,
    required this.no3MgL,
    required this.ghDgh,
    required this.khDkh,
    required this.tdsPpm,
    required this.salinityPpt,
    required this.dissolvedO2MgL,
    required this.co2Ppm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['aquarium_id'] = Variable<String>(aquariumId);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['source'] = Variable<String>(source);
    map['temp_c'] = Variable<double>(tempC);
    map['ph'] = Variable<double>(ph);
    map['nh3_mg_l'] = Variable<double>(nh3MgL);
    map['no2_mg_l'] = Variable<double>(no2MgL);
    map['no3_mg_l'] = Variable<double>(no3MgL);
    map['gh_dgh'] = Variable<double>(ghDgh);
    map['kh_dkh'] = Variable<double>(khDkh);
    map['tds_ppm'] = Variable<double>(tdsPpm);
    map['salinity_ppt'] = Variable<double>(salinityPpt);
    map['dissolved_o2_mg_l'] = Variable<double>(dissolvedO2MgL);
    map['co2_ppm'] = Variable<double>(co2Ppm);
    return map;
  }

  WaterReadingsTableCompanion toCompanion(bool nullToAbsent) {
    return WaterReadingsTableCompanion(
      id: Value(id),
      aquariumId: Value(aquariumId),
      recordedAt: Value(recordedAt),
      source: Value(source),
      tempC: Value(tempC),
      ph: Value(ph),
      nh3MgL: Value(nh3MgL),
      no2MgL: Value(no2MgL),
      no3MgL: Value(no3MgL),
      ghDgh: Value(ghDgh),
      khDkh: Value(khDkh),
      tdsPpm: Value(tdsPpm),
      salinityPpt: Value(salinityPpt),
      dissolvedO2MgL: Value(dissolvedO2MgL),
      co2Ppm: Value(co2Ppm),
    );
  }

  factory WaterReadingsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WaterReadingsTableData(
      id: serializer.fromJson<String>(json['id']),
      aquariumId: serializer.fromJson<String>(json['aquariumId']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      source: serializer.fromJson<String>(json['source']),
      tempC: serializer.fromJson<double>(json['tempC']),
      ph: serializer.fromJson<double>(json['ph']),
      nh3MgL: serializer.fromJson<double>(json['nh3MgL']),
      no2MgL: serializer.fromJson<double>(json['no2MgL']),
      no3MgL: serializer.fromJson<double>(json['no3MgL']),
      ghDgh: serializer.fromJson<double>(json['ghDgh']),
      khDkh: serializer.fromJson<double>(json['khDkh']),
      tdsPpm: serializer.fromJson<double>(json['tdsPpm']),
      salinityPpt: serializer.fromJson<double>(json['salinityPpt']),
      dissolvedO2MgL: serializer.fromJson<double>(json['dissolvedO2MgL']),
      co2Ppm: serializer.fromJson<double>(json['co2Ppm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'aquariumId': serializer.toJson<String>(aquariumId),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'source': serializer.toJson<String>(source),
      'tempC': serializer.toJson<double>(tempC),
      'ph': serializer.toJson<double>(ph),
      'nh3MgL': serializer.toJson<double>(nh3MgL),
      'no2MgL': serializer.toJson<double>(no2MgL),
      'no3MgL': serializer.toJson<double>(no3MgL),
      'ghDgh': serializer.toJson<double>(ghDgh),
      'khDkh': serializer.toJson<double>(khDkh),
      'tdsPpm': serializer.toJson<double>(tdsPpm),
      'salinityPpt': serializer.toJson<double>(salinityPpt),
      'dissolvedO2MgL': serializer.toJson<double>(dissolvedO2MgL),
      'co2Ppm': serializer.toJson<double>(co2Ppm),
    };
  }

  WaterReadingsTableData copyWith({
    String? id,
    String? aquariumId,
    DateTime? recordedAt,
    String? source,
    double? tempC,
    double? ph,
    double? nh3MgL,
    double? no2MgL,
    double? no3MgL,
    double? ghDgh,
    double? khDkh,
    double? tdsPpm,
    double? salinityPpt,
    double? dissolvedO2MgL,
    double? co2Ppm,
  }) => WaterReadingsTableData(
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
  );
  WaterReadingsTableData copyWithCompanion(WaterReadingsTableCompanion data) {
    return WaterReadingsTableData(
      id: data.id.present ? data.id.value : this.id,
      aquariumId: data.aquariumId.present
          ? data.aquariumId.value
          : this.aquariumId,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      source: data.source.present ? data.source.value : this.source,
      tempC: data.tempC.present ? data.tempC.value : this.tempC,
      ph: data.ph.present ? data.ph.value : this.ph,
      nh3MgL: data.nh3MgL.present ? data.nh3MgL.value : this.nh3MgL,
      no2MgL: data.no2MgL.present ? data.no2MgL.value : this.no2MgL,
      no3MgL: data.no3MgL.present ? data.no3MgL.value : this.no3MgL,
      ghDgh: data.ghDgh.present ? data.ghDgh.value : this.ghDgh,
      khDkh: data.khDkh.present ? data.khDkh.value : this.khDkh,
      tdsPpm: data.tdsPpm.present ? data.tdsPpm.value : this.tdsPpm,
      salinityPpt: data.salinityPpt.present
          ? data.salinityPpt.value
          : this.salinityPpt,
      dissolvedO2MgL: data.dissolvedO2MgL.present
          ? data.dissolvedO2MgL.value
          : this.dissolvedO2MgL,
      co2Ppm: data.co2Ppm.present ? data.co2Ppm.value : this.co2Ppm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WaterReadingsTableData(')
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
          ..write('co2Ppm: $co2Ppm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaterReadingsTableData &&
          other.id == this.id &&
          other.aquariumId == this.aquariumId &&
          other.recordedAt == this.recordedAt &&
          other.source == this.source &&
          other.tempC == this.tempC &&
          other.ph == this.ph &&
          other.nh3MgL == this.nh3MgL &&
          other.no2MgL == this.no2MgL &&
          other.no3MgL == this.no3MgL &&
          other.ghDgh == this.ghDgh &&
          other.khDkh == this.khDkh &&
          other.tdsPpm == this.tdsPpm &&
          other.salinityPpt == this.salinityPpt &&
          other.dissolvedO2MgL == this.dissolvedO2MgL &&
          other.co2Ppm == this.co2Ppm);
}

class WaterReadingsTableCompanion
    extends UpdateCompanion<WaterReadingsTableData> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<DateTime> recordedAt;
  final Value<String> source;
  final Value<double> tempC;
  final Value<double> ph;
  final Value<double> nh3MgL;
  final Value<double> no2MgL;
  final Value<double> no3MgL;
  final Value<double> ghDgh;
  final Value<double> khDkh;
  final Value<double> tdsPpm;
  final Value<double> salinityPpt;
  final Value<double> dissolvedO2MgL;
  final Value<double> co2Ppm;
  final Value<int> rowid;
  const WaterReadingsTableCompanion({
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
  WaterReadingsTableCompanion.insert({
    required String id,
    required String aquariumId,
    required DateTime recordedAt,
    required String source,
    required double tempC,
    required double ph,
    required double nh3MgL,
    required double no2MgL,
    required double no3MgL,
    required double ghDgh,
    required double khDkh,
    required double tdsPpm,
    this.salinityPpt = const Value.absent(),
    required double dissolvedO2MgL,
    this.co2Ppm = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       recordedAt = Value(recordedAt),
       source = Value(source),
       tempC = Value(tempC),
       ph = Value(ph),
       nh3MgL = Value(nh3MgL),
       no2MgL = Value(no2MgL),
       no3MgL = Value(no3MgL),
       ghDgh = Value(ghDgh),
       khDkh = Value(khDkh),
       tdsPpm = Value(tdsPpm),
       dissolvedO2MgL = Value(dissolvedO2MgL);
  static Insertable<WaterReadingsTableData> custom({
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

  WaterReadingsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<DateTime>? recordedAt,
    Value<String>? source,
    Value<double>? tempC,
    Value<double>? ph,
    Value<double>? nh3MgL,
    Value<double>? no2MgL,
    Value<double>? no3MgL,
    Value<double>? ghDgh,
    Value<double>? khDkh,
    Value<double>? tdsPpm,
    Value<double>? salinityPpt,
    Value<double>? dissolvedO2MgL,
    Value<double>? co2Ppm,
    Value<int>? rowid,
  }) {
    return WaterReadingsTableCompanion(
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
      map['source'] = Variable<String>(source.value);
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
    return (StringBuffer('WaterReadingsTableCompanion(')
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

class $VideoEventLogsTableTable extends VideoEventLogsTable
    with TableInfo<$VideoEventLogsTableTable, VideoEventLogsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VideoEventLogsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
    'severity',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _detectionsJsonMeta = const VerificationMeta(
    'detectionsJson',
  );
  @override
  late final GeneratedColumn<String> detectionsJson = GeneratedColumn<String>(
    'detections_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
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
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_reviewed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'video_event_logs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<VideoEventLogsTableData> instance, {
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
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    } else if (isInserting) {
      context.missing(_severityMeta);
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
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VideoEventLogsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VideoEventLogsTableData(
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
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severity'],
      )!,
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
      )!,
      detectionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detections_json'],
      )!,
      isReviewed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_reviewed'],
      )!,
    );
  }

  @override
  $VideoEventLogsTableTable createAlias(String alias) {
    return $VideoEventLogsTableTable(attachedDatabase, alias);
  }
}

class VideoEventLogsTableData extends DataClass
    implements Insertable<VideoEventLogsTableData> {
  final String id;
  final String aquariumId;
  final DateTime timestamp;
  final String eventType;
  final String severity;
  final String titlePl;
  final String summaryPl;
  final double confidence;
  final String snapshotRef;
  final String detectionsJson;
  final bool isReviewed;
  const VideoEventLogsTableData({
    required this.id,
    required this.aquariumId,
    required this.timestamp,
    required this.eventType,
    required this.severity,
    required this.titlePl,
    required this.summaryPl,
    required this.confidence,
    required this.snapshotRef,
    required this.detectionsJson,
    required this.isReviewed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['aquarium_id'] = Variable<String>(aquariumId);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['event_type'] = Variable<String>(eventType);
    map['severity'] = Variable<String>(severity);
    map['title_pl'] = Variable<String>(titlePl);
    map['summary_pl'] = Variable<String>(summaryPl);
    map['confidence'] = Variable<double>(confidence);
    map['snapshot_ref'] = Variable<String>(snapshotRef);
    map['detections_json'] = Variable<String>(detectionsJson);
    map['is_reviewed'] = Variable<bool>(isReviewed);
    return map;
  }

  VideoEventLogsTableCompanion toCompanion(bool nullToAbsent) {
    return VideoEventLogsTableCompanion(
      id: Value(id),
      aquariumId: Value(aquariumId),
      timestamp: Value(timestamp),
      eventType: Value(eventType),
      severity: Value(severity),
      titlePl: Value(titlePl),
      summaryPl: Value(summaryPl),
      confidence: Value(confidence),
      snapshotRef: Value(snapshotRef),
      detectionsJson: Value(detectionsJson),
      isReviewed: Value(isReviewed),
    );
  }

  factory VideoEventLogsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VideoEventLogsTableData(
      id: serializer.fromJson<String>(json['id']),
      aquariumId: serializer.fromJson<String>(json['aquariumId']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      eventType: serializer.fromJson<String>(json['eventType']),
      severity: serializer.fromJson<String>(json['severity']),
      titlePl: serializer.fromJson<String>(json['titlePl']),
      summaryPl: serializer.fromJson<String>(json['summaryPl']),
      confidence: serializer.fromJson<double>(json['confidence']),
      snapshotRef: serializer.fromJson<String>(json['snapshotRef']),
      detectionsJson: serializer.fromJson<String>(json['detectionsJson']),
      isReviewed: serializer.fromJson<bool>(json['isReviewed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'aquariumId': serializer.toJson<String>(aquariumId),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'eventType': serializer.toJson<String>(eventType),
      'severity': serializer.toJson<String>(severity),
      'titlePl': serializer.toJson<String>(titlePl),
      'summaryPl': serializer.toJson<String>(summaryPl),
      'confidence': serializer.toJson<double>(confidence),
      'snapshotRef': serializer.toJson<String>(snapshotRef),
      'detectionsJson': serializer.toJson<String>(detectionsJson),
      'isReviewed': serializer.toJson<bool>(isReviewed),
    };
  }

  VideoEventLogsTableData copyWith({
    String? id,
    String? aquariumId,
    DateTime? timestamp,
    String? eventType,
    String? severity,
    String? titlePl,
    String? summaryPl,
    double? confidence,
    String? snapshotRef,
    String? detectionsJson,
    bool? isReviewed,
  }) => VideoEventLogsTableData(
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
  );
  VideoEventLogsTableData copyWithCompanion(VideoEventLogsTableCompanion data) {
    return VideoEventLogsTableData(
      id: data.id.present ? data.id.value : this.id,
      aquariumId: data.aquariumId.present
          ? data.aquariumId.value
          : this.aquariumId,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      severity: data.severity.present ? data.severity.value : this.severity,
      titlePl: data.titlePl.present ? data.titlePl.value : this.titlePl,
      summaryPl: data.summaryPl.present ? data.summaryPl.value : this.summaryPl,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      snapshotRef: data.snapshotRef.present
          ? data.snapshotRef.value
          : this.snapshotRef,
      detectionsJson: data.detectionsJson.present
          ? data.detectionsJson.value
          : this.detectionsJson,
      isReviewed: data.isReviewed.present
          ? data.isReviewed.value
          : this.isReviewed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VideoEventLogsTableData(')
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
          ..write('isReviewed: $isReviewed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VideoEventLogsTableData &&
          other.id == this.id &&
          other.aquariumId == this.aquariumId &&
          other.timestamp == this.timestamp &&
          other.eventType == this.eventType &&
          other.severity == this.severity &&
          other.titlePl == this.titlePl &&
          other.summaryPl == this.summaryPl &&
          other.confidence == this.confidence &&
          other.snapshotRef == this.snapshotRef &&
          other.detectionsJson == this.detectionsJson &&
          other.isReviewed == this.isReviewed);
}

class VideoEventLogsTableCompanion
    extends UpdateCompanion<VideoEventLogsTableData> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<DateTime> timestamp;
  final Value<String> eventType;
  final Value<String> severity;
  final Value<String> titlePl;
  final Value<String> summaryPl;
  final Value<double> confidence;
  final Value<String> snapshotRef;
  final Value<String> detectionsJson;
  final Value<bool> isReviewed;
  final Value<int> rowid;
  const VideoEventLogsTableCompanion({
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
    this.rowid = const Value.absent(),
  });
  VideoEventLogsTableCompanion.insert({
    required String id,
    required String aquariumId,
    required DateTime timestamp,
    required String eventType,
    required String severity,
    required String titlePl,
    required String summaryPl,
    required double confidence,
    this.snapshotRef = const Value.absent(),
    this.detectionsJson = const Value.absent(),
    this.isReviewed = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       timestamp = Value(timestamp),
       eventType = Value(eventType),
       severity = Value(severity),
       titlePl = Value(titlePl),
       summaryPl = Value(summaryPl),
       confidence = Value(confidence);
  static Insertable<VideoEventLogsTableData> custom({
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
      if (rowid != null) 'rowid': rowid,
    });
  }

  VideoEventLogsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<DateTime>? timestamp,
    Value<String>? eventType,
    Value<String>? severity,
    Value<String>? titlePl,
    Value<String>? summaryPl,
    Value<double>? confidence,
    Value<String>? snapshotRef,
    Value<String>? detectionsJson,
    Value<bool>? isReviewed,
    Value<int>? rowid,
  }) {
    return VideoEventLogsTableCompanion(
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
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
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
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VideoEventLogsTableCompanion(')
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
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BehaviorSnapshotsTableTable extends BehaviorSnapshotsTable
    with TableInfo<$BehaviorSnapshotsTableTable, BehaviorSnapshotsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BehaviorSnapshotsTableTable(this.attachedDatabase, [this._alias]);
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
  static const String $name = 'behavior_snapshots_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<BehaviorSnapshotsTableData> instance, {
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
  BehaviorSnapshotsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BehaviorSnapshotsTableData(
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
  $BehaviorSnapshotsTableTable createAlias(String alias) {
    return $BehaviorSnapshotsTableTable(attachedDatabase, alias);
  }
}

class BehaviorSnapshotsTableData extends DataClass
    implements Insertable<BehaviorSnapshotsTableData> {
  final String id;
  final String aquariumId;
  final DateTime timestamp;
  final double activityIndex;
  final double baselineActivityIndex;
  final double surfaceTimePct;
  final double hidingTimePct;
  final int aggressionEventsCount;
  final int flashingEventsCount;
  final double schoolingCohesion;
  final double anomalyScore;
  const BehaviorSnapshotsTableData({
    required this.id,
    required this.aquariumId,
    required this.timestamp,
    required this.activityIndex,
    required this.baselineActivityIndex,
    required this.surfaceTimePct,
    required this.hidingTimePct,
    required this.aggressionEventsCount,
    required this.flashingEventsCount,
    required this.schoolingCohesion,
    required this.anomalyScore,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['aquarium_id'] = Variable<String>(aquariumId);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['activity_index'] = Variable<double>(activityIndex);
    map['baseline_activity_index'] = Variable<double>(baselineActivityIndex);
    map['surface_time_pct'] = Variable<double>(surfaceTimePct);
    map['hiding_time_pct'] = Variable<double>(hidingTimePct);
    map['aggression_events_count'] = Variable<int>(aggressionEventsCount);
    map['flashing_events_count'] = Variable<int>(flashingEventsCount);
    map['schooling_cohesion'] = Variable<double>(schoolingCohesion);
    map['anomaly_score'] = Variable<double>(anomalyScore);
    return map;
  }

  BehaviorSnapshotsTableCompanion toCompanion(bool nullToAbsent) {
    return BehaviorSnapshotsTableCompanion(
      id: Value(id),
      aquariumId: Value(aquariumId),
      timestamp: Value(timestamp),
      activityIndex: Value(activityIndex),
      baselineActivityIndex: Value(baselineActivityIndex),
      surfaceTimePct: Value(surfaceTimePct),
      hidingTimePct: Value(hidingTimePct),
      aggressionEventsCount: Value(aggressionEventsCount),
      flashingEventsCount: Value(flashingEventsCount),
      schoolingCohesion: Value(schoolingCohesion),
      anomalyScore: Value(anomalyScore),
    );
  }

  factory BehaviorSnapshotsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BehaviorSnapshotsTableData(
      id: serializer.fromJson<String>(json['id']),
      aquariumId: serializer.fromJson<String>(json['aquariumId']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      activityIndex: serializer.fromJson<double>(json['activityIndex']),
      baselineActivityIndex: serializer.fromJson<double>(
        json['baselineActivityIndex'],
      ),
      surfaceTimePct: serializer.fromJson<double>(json['surfaceTimePct']),
      hidingTimePct: serializer.fromJson<double>(json['hidingTimePct']),
      aggressionEventsCount: serializer.fromJson<int>(
        json['aggressionEventsCount'],
      ),
      flashingEventsCount: serializer.fromJson<int>(
        json['flashingEventsCount'],
      ),
      schoolingCohesion: serializer.fromJson<double>(json['schoolingCohesion']),
      anomalyScore: serializer.fromJson<double>(json['anomalyScore']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'aquariumId': serializer.toJson<String>(aquariumId),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'activityIndex': serializer.toJson<double>(activityIndex),
      'baselineActivityIndex': serializer.toJson<double>(baselineActivityIndex),
      'surfaceTimePct': serializer.toJson<double>(surfaceTimePct),
      'hidingTimePct': serializer.toJson<double>(hidingTimePct),
      'aggressionEventsCount': serializer.toJson<int>(aggressionEventsCount),
      'flashingEventsCount': serializer.toJson<int>(flashingEventsCount),
      'schoolingCohesion': serializer.toJson<double>(schoolingCohesion),
      'anomalyScore': serializer.toJson<double>(anomalyScore),
    };
  }

  BehaviorSnapshotsTableData copyWith({
    String? id,
    String? aquariumId,
    DateTime? timestamp,
    double? activityIndex,
    double? baselineActivityIndex,
    double? surfaceTimePct,
    double? hidingTimePct,
    int? aggressionEventsCount,
    int? flashingEventsCount,
    double? schoolingCohesion,
    double? anomalyScore,
  }) => BehaviorSnapshotsTableData(
    id: id ?? this.id,
    aquariumId: aquariumId ?? this.aquariumId,
    timestamp: timestamp ?? this.timestamp,
    activityIndex: activityIndex ?? this.activityIndex,
    baselineActivityIndex: baselineActivityIndex ?? this.baselineActivityIndex,
    surfaceTimePct: surfaceTimePct ?? this.surfaceTimePct,
    hidingTimePct: hidingTimePct ?? this.hidingTimePct,
    aggressionEventsCount: aggressionEventsCount ?? this.aggressionEventsCount,
    flashingEventsCount: flashingEventsCount ?? this.flashingEventsCount,
    schoolingCohesion: schoolingCohesion ?? this.schoolingCohesion,
    anomalyScore: anomalyScore ?? this.anomalyScore,
  );
  BehaviorSnapshotsTableData copyWithCompanion(
    BehaviorSnapshotsTableCompanion data,
  ) {
    return BehaviorSnapshotsTableData(
      id: data.id.present ? data.id.value : this.id,
      aquariumId: data.aquariumId.present
          ? data.aquariumId.value
          : this.aquariumId,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      activityIndex: data.activityIndex.present
          ? data.activityIndex.value
          : this.activityIndex,
      baselineActivityIndex: data.baselineActivityIndex.present
          ? data.baselineActivityIndex.value
          : this.baselineActivityIndex,
      surfaceTimePct: data.surfaceTimePct.present
          ? data.surfaceTimePct.value
          : this.surfaceTimePct,
      hidingTimePct: data.hidingTimePct.present
          ? data.hidingTimePct.value
          : this.hidingTimePct,
      aggressionEventsCount: data.aggressionEventsCount.present
          ? data.aggressionEventsCount.value
          : this.aggressionEventsCount,
      flashingEventsCount: data.flashingEventsCount.present
          ? data.flashingEventsCount.value
          : this.flashingEventsCount,
      schoolingCohesion: data.schoolingCohesion.present
          ? data.schoolingCohesion.value
          : this.schoolingCohesion,
      anomalyScore: data.anomalyScore.present
          ? data.anomalyScore.value
          : this.anomalyScore,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BehaviorSnapshotsTableData(')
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
          ..write('anomalyScore: $anomalyScore')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BehaviorSnapshotsTableData &&
          other.id == this.id &&
          other.aquariumId == this.aquariumId &&
          other.timestamp == this.timestamp &&
          other.activityIndex == this.activityIndex &&
          other.baselineActivityIndex == this.baselineActivityIndex &&
          other.surfaceTimePct == this.surfaceTimePct &&
          other.hidingTimePct == this.hidingTimePct &&
          other.aggressionEventsCount == this.aggressionEventsCount &&
          other.flashingEventsCount == this.flashingEventsCount &&
          other.schoolingCohesion == this.schoolingCohesion &&
          other.anomalyScore == this.anomalyScore);
}

class BehaviorSnapshotsTableCompanion
    extends UpdateCompanion<BehaviorSnapshotsTableData> {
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
  const BehaviorSnapshotsTableCompanion({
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
  BehaviorSnapshotsTableCompanion.insert({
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
  static Insertable<BehaviorSnapshotsTableData> custom({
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

  BehaviorSnapshotsTableCompanion copyWith({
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
    return BehaviorSnapshotsTableCompanion(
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
    return (StringBuffer('BehaviorSnapshotsTableCompanion(')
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

class $AdvisorRecommendationsTableTable extends AdvisorRecommendationsTable
    with
        TableInfo<
          $AdvisorRecommendationsTableTable,
          AdvisorRecommendationsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AdvisorRecommendationsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correlatedTriggersJsonMeta =
      const VerificationMeta('correlatedTriggersJson');
  @override
  late final GeneratedColumn<String> correlatedTriggersJson =
      GeneratedColumn<String>(
        'correlated_triggers_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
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
  static const VerificationMeta _stepsJsonMeta = const VerificationMeta(
    'stepsJson',
  );
  @override
  late final GeneratedColumn<String> stepsJson = GeneratedColumn<String>(
    'steps_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _safetyWarningsJsonMeta =
      const VerificationMeta('safetyWarningsJson');
  @override
  late final GeneratedColumn<String> safetyWarningsJson =
      GeneratedColumn<String>(
        'safety_warnings_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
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
  static const VerificationMeta _followUpQuestionsJsonMeta =
      const VerificationMeta('followUpQuestionsJson');
  @override
  late final GeneratedColumn<String> followUpQuestionsJson =
      GeneratedColumn<String>(
        'follow_up_questions_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    aquariumId,
    createdAt,
    titlePl,
    severity,
    correlatedTriggersJson,
    rootCauseExplanationPl,
    stepsJson,
    safetyWarningsJson,
    suggestedWaterChangePct,
    suggestedWaterChangeLiters,
    followUpQuestionsJson,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'advisor_recommendations_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AdvisorRecommendationsTableData> instance, {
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
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    } else if (isInserting) {
      context.missing(_severityMeta);
    }
    if (data.containsKey('correlated_triggers_json')) {
      context.handle(
        _correlatedTriggersJsonMeta,
        correlatedTriggersJson.isAcceptableOrUnknown(
          data['correlated_triggers_json']!,
          _correlatedTriggersJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_correlatedTriggersJsonMeta);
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
    if (data.containsKey('steps_json')) {
      context.handle(
        _stepsJsonMeta,
        stepsJson.isAcceptableOrUnknown(data['steps_json']!, _stepsJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_stepsJsonMeta);
    }
    if (data.containsKey('safety_warnings_json')) {
      context.handle(
        _safetyWarningsJsonMeta,
        safetyWarningsJson.isAcceptableOrUnknown(
          data['safety_warnings_json']!,
          _safetyWarningsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_safetyWarningsJsonMeta);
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
    if (data.containsKey('follow_up_questions_json')) {
      context.handle(
        _followUpQuestionsJsonMeta,
        followUpQuestionsJson.isAcceptableOrUnknown(
          data['follow_up_questions_json']!,
          _followUpQuestionsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_followUpQuestionsJsonMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AdvisorRecommendationsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AdvisorRecommendationsTableData(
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
      titlePl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_pl'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severity'],
      )!,
      correlatedTriggersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}correlated_triggers_json'],
      )!,
      rootCauseExplanationPl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}root_cause_explanation_pl'],
      )!,
      stepsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}steps_json'],
      )!,
      safetyWarningsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}safety_warnings_json'],
      )!,
      suggestedWaterChangePct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}suggested_water_change_pct'],
      ),
      suggestedWaterChangeLiters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}suggested_water_change_liters'],
      ),
      followUpQuestionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}follow_up_questions_json'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $AdvisorRecommendationsTableTable createAlias(String alias) {
    return $AdvisorRecommendationsTableTable(attachedDatabase, alias);
  }
}

class AdvisorRecommendationsTableData extends DataClass
    implements Insertable<AdvisorRecommendationsTableData> {
  final String id;
  final String aquariumId;
  final DateTime createdAt;
  final String titlePl;
  final String severity;
  final String correlatedTriggersJson;
  final String rootCauseExplanationPl;
  final String stepsJson;
  final String safetyWarningsJson;
  final double? suggestedWaterChangePct;
  final double? suggestedWaterChangeLiters;
  final String followUpQuestionsJson;
  final String status;
  const AdvisorRecommendationsTableData({
    required this.id,
    required this.aquariumId,
    required this.createdAt,
    required this.titlePl,
    required this.severity,
    required this.correlatedTriggersJson,
    required this.rootCauseExplanationPl,
    required this.stepsJson,
    required this.safetyWarningsJson,
    this.suggestedWaterChangePct,
    this.suggestedWaterChangeLiters,
    required this.followUpQuestionsJson,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['aquarium_id'] = Variable<String>(aquariumId);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['title_pl'] = Variable<String>(titlePl);
    map['severity'] = Variable<String>(severity);
    map['correlated_triggers_json'] = Variable<String>(correlatedTriggersJson);
    map['root_cause_explanation_pl'] = Variable<String>(rootCauseExplanationPl);
    map['steps_json'] = Variable<String>(stepsJson);
    map['safety_warnings_json'] = Variable<String>(safetyWarningsJson);
    if (!nullToAbsent || suggestedWaterChangePct != null) {
      map['suggested_water_change_pct'] = Variable<double>(
        suggestedWaterChangePct,
      );
    }
    if (!nullToAbsent || suggestedWaterChangeLiters != null) {
      map['suggested_water_change_liters'] = Variable<double>(
        suggestedWaterChangeLiters,
      );
    }
    map['follow_up_questions_json'] = Variable<String>(followUpQuestionsJson);
    map['status'] = Variable<String>(status);
    return map;
  }

  AdvisorRecommendationsTableCompanion toCompanion(bool nullToAbsent) {
    return AdvisorRecommendationsTableCompanion(
      id: Value(id),
      aquariumId: Value(aquariumId),
      createdAt: Value(createdAt),
      titlePl: Value(titlePl),
      severity: Value(severity),
      correlatedTriggersJson: Value(correlatedTriggersJson),
      rootCauseExplanationPl: Value(rootCauseExplanationPl),
      stepsJson: Value(stepsJson),
      safetyWarningsJson: Value(safetyWarningsJson),
      suggestedWaterChangePct: suggestedWaterChangePct == null && nullToAbsent
          ? const Value.absent()
          : Value(suggestedWaterChangePct),
      suggestedWaterChangeLiters:
          suggestedWaterChangeLiters == null && nullToAbsent
          ? const Value.absent()
          : Value(suggestedWaterChangeLiters),
      followUpQuestionsJson: Value(followUpQuestionsJson),
      status: Value(status),
    );
  }

  factory AdvisorRecommendationsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AdvisorRecommendationsTableData(
      id: serializer.fromJson<String>(json['id']),
      aquariumId: serializer.fromJson<String>(json['aquariumId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      titlePl: serializer.fromJson<String>(json['titlePl']),
      severity: serializer.fromJson<String>(json['severity']),
      correlatedTriggersJson: serializer.fromJson<String>(
        json['correlatedTriggersJson'],
      ),
      rootCauseExplanationPl: serializer.fromJson<String>(
        json['rootCauseExplanationPl'],
      ),
      stepsJson: serializer.fromJson<String>(json['stepsJson']),
      safetyWarningsJson: serializer.fromJson<String>(
        json['safetyWarningsJson'],
      ),
      suggestedWaterChangePct: serializer.fromJson<double?>(
        json['suggestedWaterChangePct'],
      ),
      suggestedWaterChangeLiters: serializer.fromJson<double?>(
        json['suggestedWaterChangeLiters'],
      ),
      followUpQuestionsJson: serializer.fromJson<String>(
        json['followUpQuestionsJson'],
      ),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'aquariumId': serializer.toJson<String>(aquariumId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'titlePl': serializer.toJson<String>(titlePl),
      'severity': serializer.toJson<String>(severity),
      'correlatedTriggersJson': serializer.toJson<String>(
        correlatedTriggersJson,
      ),
      'rootCauseExplanationPl': serializer.toJson<String>(
        rootCauseExplanationPl,
      ),
      'stepsJson': serializer.toJson<String>(stepsJson),
      'safetyWarningsJson': serializer.toJson<String>(safetyWarningsJson),
      'suggestedWaterChangePct': serializer.toJson<double?>(
        suggestedWaterChangePct,
      ),
      'suggestedWaterChangeLiters': serializer.toJson<double?>(
        suggestedWaterChangeLiters,
      ),
      'followUpQuestionsJson': serializer.toJson<String>(followUpQuestionsJson),
      'status': serializer.toJson<String>(status),
    };
  }

  AdvisorRecommendationsTableData copyWith({
    String? id,
    String? aquariumId,
    DateTime? createdAt,
    String? titlePl,
    String? severity,
    String? correlatedTriggersJson,
    String? rootCauseExplanationPl,
    String? stepsJson,
    String? safetyWarningsJson,
    Value<double?> suggestedWaterChangePct = const Value.absent(),
    Value<double?> suggestedWaterChangeLiters = const Value.absent(),
    String? followUpQuestionsJson,
    String? status,
  }) => AdvisorRecommendationsTableData(
    id: id ?? this.id,
    aquariumId: aquariumId ?? this.aquariumId,
    createdAt: createdAt ?? this.createdAt,
    titlePl: titlePl ?? this.titlePl,
    severity: severity ?? this.severity,
    correlatedTriggersJson:
        correlatedTriggersJson ?? this.correlatedTriggersJson,
    rootCauseExplanationPl:
        rootCauseExplanationPl ?? this.rootCauseExplanationPl,
    stepsJson: stepsJson ?? this.stepsJson,
    safetyWarningsJson: safetyWarningsJson ?? this.safetyWarningsJson,
    suggestedWaterChangePct: suggestedWaterChangePct.present
        ? suggestedWaterChangePct.value
        : this.suggestedWaterChangePct,
    suggestedWaterChangeLiters: suggestedWaterChangeLiters.present
        ? suggestedWaterChangeLiters.value
        : this.suggestedWaterChangeLiters,
    followUpQuestionsJson: followUpQuestionsJson ?? this.followUpQuestionsJson,
    status: status ?? this.status,
  );
  AdvisorRecommendationsTableData copyWithCompanion(
    AdvisorRecommendationsTableCompanion data,
  ) {
    return AdvisorRecommendationsTableData(
      id: data.id.present ? data.id.value : this.id,
      aquariumId: data.aquariumId.present
          ? data.aquariumId.value
          : this.aquariumId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      titlePl: data.titlePl.present ? data.titlePl.value : this.titlePl,
      severity: data.severity.present ? data.severity.value : this.severity,
      correlatedTriggersJson: data.correlatedTriggersJson.present
          ? data.correlatedTriggersJson.value
          : this.correlatedTriggersJson,
      rootCauseExplanationPl: data.rootCauseExplanationPl.present
          ? data.rootCauseExplanationPl.value
          : this.rootCauseExplanationPl,
      stepsJson: data.stepsJson.present ? data.stepsJson.value : this.stepsJson,
      safetyWarningsJson: data.safetyWarningsJson.present
          ? data.safetyWarningsJson.value
          : this.safetyWarningsJson,
      suggestedWaterChangePct: data.suggestedWaterChangePct.present
          ? data.suggestedWaterChangePct.value
          : this.suggestedWaterChangePct,
      suggestedWaterChangeLiters: data.suggestedWaterChangeLiters.present
          ? data.suggestedWaterChangeLiters.value
          : this.suggestedWaterChangeLiters,
      followUpQuestionsJson: data.followUpQuestionsJson.present
          ? data.followUpQuestionsJson.value
          : this.followUpQuestionsJson,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AdvisorRecommendationsTableData(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('createdAt: $createdAt, ')
          ..write('titlePl: $titlePl, ')
          ..write('severity: $severity, ')
          ..write('correlatedTriggersJson: $correlatedTriggersJson, ')
          ..write('rootCauseExplanationPl: $rootCauseExplanationPl, ')
          ..write('stepsJson: $stepsJson, ')
          ..write('safetyWarningsJson: $safetyWarningsJson, ')
          ..write('suggestedWaterChangePct: $suggestedWaterChangePct, ')
          ..write('suggestedWaterChangeLiters: $suggestedWaterChangeLiters, ')
          ..write('followUpQuestionsJson: $followUpQuestionsJson, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    aquariumId,
    createdAt,
    titlePl,
    severity,
    correlatedTriggersJson,
    rootCauseExplanationPl,
    stepsJson,
    safetyWarningsJson,
    suggestedWaterChangePct,
    suggestedWaterChangeLiters,
    followUpQuestionsJson,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AdvisorRecommendationsTableData &&
          other.id == this.id &&
          other.aquariumId == this.aquariumId &&
          other.createdAt == this.createdAt &&
          other.titlePl == this.titlePl &&
          other.severity == this.severity &&
          other.correlatedTriggersJson == this.correlatedTriggersJson &&
          other.rootCauseExplanationPl == this.rootCauseExplanationPl &&
          other.stepsJson == this.stepsJson &&
          other.safetyWarningsJson == this.safetyWarningsJson &&
          other.suggestedWaterChangePct == this.suggestedWaterChangePct &&
          other.suggestedWaterChangeLiters == this.suggestedWaterChangeLiters &&
          other.followUpQuestionsJson == this.followUpQuestionsJson &&
          other.status == this.status);
}

class AdvisorRecommendationsTableCompanion
    extends UpdateCompanion<AdvisorRecommendationsTableData> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<DateTime> createdAt;
  final Value<String> titlePl;
  final Value<String> severity;
  final Value<String> correlatedTriggersJson;
  final Value<String> rootCauseExplanationPl;
  final Value<String> stepsJson;
  final Value<String> safetyWarningsJson;
  final Value<double?> suggestedWaterChangePct;
  final Value<double?> suggestedWaterChangeLiters;
  final Value<String> followUpQuestionsJson;
  final Value<String> status;
  final Value<int> rowid;
  const AdvisorRecommendationsTableCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.titlePl = const Value.absent(),
    this.severity = const Value.absent(),
    this.correlatedTriggersJson = const Value.absent(),
    this.rootCauseExplanationPl = const Value.absent(),
    this.stepsJson = const Value.absent(),
    this.safetyWarningsJson = const Value.absent(),
    this.suggestedWaterChangePct = const Value.absent(),
    this.suggestedWaterChangeLiters = const Value.absent(),
    this.followUpQuestionsJson = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AdvisorRecommendationsTableCompanion.insert({
    required String id,
    required String aquariumId,
    required DateTime createdAt,
    required String titlePl,
    required String severity,
    required String correlatedTriggersJson,
    required String rootCauseExplanationPl,
    required String stepsJson,
    required String safetyWarningsJson,
    this.suggestedWaterChangePct = const Value.absent(),
    this.suggestedWaterChangeLiters = const Value.absent(),
    required String followUpQuestionsJson,
    required String status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       createdAt = Value(createdAt),
       titlePl = Value(titlePl),
       severity = Value(severity),
       correlatedTriggersJson = Value(correlatedTriggersJson),
       rootCauseExplanationPl = Value(rootCauseExplanationPl),
       stepsJson = Value(stepsJson),
       safetyWarningsJson = Value(safetyWarningsJson),
       followUpQuestionsJson = Value(followUpQuestionsJson),
       status = Value(status);
  static Insertable<AdvisorRecommendationsTableData> custom({
    Expression<String>? id,
    Expression<String>? aquariumId,
    Expression<DateTime>? createdAt,
    Expression<String>? titlePl,
    Expression<String>? severity,
    Expression<String>? correlatedTriggersJson,
    Expression<String>? rootCauseExplanationPl,
    Expression<String>? stepsJson,
    Expression<String>? safetyWarningsJson,
    Expression<double>? suggestedWaterChangePct,
    Expression<double>? suggestedWaterChangeLiters,
    Expression<String>? followUpQuestionsJson,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (aquariumId != null) 'aquarium_id': aquariumId,
      if (createdAt != null) 'created_at': createdAt,
      if (titlePl != null) 'title_pl': titlePl,
      if (severity != null) 'severity': severity,
      if (correlatedTriggersJson != null)
        'correlated_triggers_json': correlatedTriggersJson,
      if (rootCauseExplanationPl != null)
        'root_cause_explanation_pl': rootCauseExplanationPl,
      if (stepsJson != null) 'steps_json': stepsJson,
      if (safetyWarningsJson != null)
        'safety_warnings_json': safetyWarningsJson,
      if (suggestedWaterChangePct != null)
        'suggested_water_change_pct': suggestedWaterChangePct,
      if (suggestedWaterChangeLiters != null)
        'suggested_water_change_liters': suggestedWaterChangeLiters,
      if (followUpQuestionsJson != null)
        'follow_up_questions_json': followUpQuestionsJson,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AdvisorRecommendationsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<DateTime>? createdAt,
    Value<String>? titlePl,
    Value<String>? severity,
    Value<String>? correlatedTriggersJson,
    Value<String>? rootCauseExplanationPl,
    Value<String>? stepsJson,
    Value<String>? safetyWarningsJson,
    Value<double?>? suggestedWaterChangePct,
    Value<double?>? suggestedWaterChangeLiters,
    Value<String>? followUpQuestionsJson,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return AdvisorRecommendationsTableCompanion(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      createdAt: createdAt ?? this.createdAt,
      titlePl: titlePl ?? this.titlePl,
      severity: severity ?? this.severity,
      correlatedTriggersJson:
          correlatedTriggersJson ?? this.correlatedTriggersJson,
      rootCauseExplanationPl:
          rootCauseExplanationPl ?? this.rootCauseExplanationPl,
      stepsJson: stepsJson ?? this.stepsJson,
      safetyWarningsJson: safetyWarningsJson ?? this.safetyWarningsJson,
      suggestedWaterChangePct:
          suggestedWaterChangePct ?? this.suggestedWaterChangePct,
      suggestedWaterChangeLiters:
          suggestedWaterChangeLiters ?? this.suggestedWaterChangeLiters,
      followUpQuestionsJson:
          followUpQuestionsJson ?? this.followUpQuestionsJson,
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
    if (titlePl.present) {
      map['title_pl'] = Variable<String>(titlePl.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (correlatedTriggersJson.present) {
      map['correlated_triggers_json'] = Variable<String>(
        correlatedTriggersJson.value,
      );
    }
    if (rootCauseExplanationPl.present) {
      map['root_cause_explanation_pl'] = Variable<String>(
        rootCauseExplanationPl.value,
      );
    }
    if (stepsJson.present) {
      map['steps_json'] = Variable<String>(stepsJson.value);
    }
    if (safetyWarningsJson.present) {
      map['safety_warnings_json'] = Variable<String>(safetyWarningsJson.value);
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
    if (followUpQuestionsJson.present) {
      map['follow_up_questions_json'] = Variable<String>(
        followUpQuestionsJson.value,
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AdvisorRecommendationsTableCompanion(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('createdAt: $createdAt, ')
          ..write('titlePl: $titlePl, ')
          ..write('severity: $severity, ')
          ..write('correlatedTriggersJson: $correlatedTriggersJson, ')
          ..write('rootCauseExplanationPl: $rootCauseExplanationPl, ')
          ..write('stepsJson: $stepsJson, ')
          ..write('safetyWarningsJson: $safetyWarningsJson, ')
          ..write('suggestedWaterChangePct: $suggestedWaterChangePct, ')
          ..write('suggestedWaterChangeLiters: $suggestedWaterChangeLiters, ')
          ..write('followUpQuestionsJson: $followUpQuestionsJson, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SensorDevicesTableTable extends SensorDevicesTable
    with TableInfo<$SensorDevicesTableTable, SensorDevicesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SensorDevicesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sensorTypeMeta = const VerificationMeta(
    'sensorType',
  );
  @override
  late final GeneratedColumn<String> sensorType = GeneratedColumn<String>(
    'sensor_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _connectionModeMeta = const VerificationMeta(
    'connectionMode',
  );
  @override
  late final GeneratedColumn<String> connectionMode = GeneratedColumn<String>(
    'connection_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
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
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sensor_devices_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SensorDevicesTableData> instance, {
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
    if (data.containsKey('sensor_type')) {
      context.handle(
        _sensorTypeMeta,
        sensorType.isAcceptableOrUnknown(data['sensor_type']!, _sensorTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sensorTypeMeta);
    }
    if (data.containsKey('connection_mode')) {
      context.handle(
        _connectionModeMeta,
        connectionMode.isAcceptableOrUnknown(
          data['connection_mode']!,
          _connectionModeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_connectionModeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SensorDevicesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SensorDevicesTableData(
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
      sensorType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sensor_type'],
      )!,
      connectionMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}connection_mode'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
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
      )!,
    );
  }

  @override
  $SensorDevicesTableTable createAlias(String alias) {
    return $SensorDevicesTableTable(attachedDatabase, alias);
  }
}

class SensorDevicesTableData extends DataClass
    implements Insertable<SensorDevicesTableData> {
  final String id;
  final String aquariumId;
  final String namePl;
  final String sensorType;
  final String connectionMode;
  final String status;
  final double? currentValue;
  final String unit;
  final int? batteryPct;
  final DateTime lastUpdatedAt;
  final DateTime? lastCalibratedAt;
  final DateTime? nextCalibrationDue;
  final String mqttTopicPlaceholder;
  const SensorDevicesTableData({
    required this.id,
    required this.aquariumId,
    required this.namePl,
    required this.sensorType,
    required this.connectionMode,
    required this.status,
    this.currentValue,
    required this.unit,
    this.batteryPct,
    required this.lastUpdatedAt,
    this.lastCalibratedAt,
    this.nextCalibrationDue,
    required this.mqttTopicPlaceholder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['aquarium_id'] = Variable<String>(aquariumId);
    map['name_pl'] = Variable<String>(namePl);
    map['sensor_type'] = Variable<String>(sensorType);
    map['connection_mode'] = Variable<String>(connectionMode);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || currentValue != null) {
      map['current_value'] = Variable<double>(currentValue);
    }
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || batteryPct != null) {
      map['battery_pct'] = Variable<int>(batteryPct);
    }
    map['last_updated_at'] = Variable<DateTime>(lastUpdatedAt);
    if (!nullToAbsent || lastCalibratedAt != null) {
      map['last_calibrated_at'] = Variable<DateTime>(lastCalibratedAt);
    }
    if (!nullToAbsent || nextCalibrationDue != null) {
      map['next_calibration_due'] = Variable<DateTime>(nextCalibrationDue);
    }
    map['mqtt_topic_placeholder'] = Variable<String>(mqttTopicPlaceholder);
    return map;
  }

  SensorDevicesTableCompanion toCompanion(bool nullToAbsent) {
    return SensorDevicesTableCompanion(
      id: Value(id),
      aquariumId: Value(aquariumId),
      namePl: Value(namePl),
      sensorType: Value(sensorType),
      connectionMode: Value(connectionMode),
      status: Value(status),
      currentValue: currentValue == null && nullToAbsent
          ? const Value.absent()
          : Value(currentValue),
      unit: Value(unit),
      batteryPct: batteryPct == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryPct),
      lastUpdatedAt: Value(lastUpdatedAt),
      lastCalibratedAt: lastCalibratedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCalibratedAt),
      nextCalibrationDue: nextCalibrationDue == null && nullToAbsent
          ? const Value.absent()
          : Value(nextCalibrationDue),
      mqttTopicPlaceholder: Value(mqttTopicPlaceholder),
    );
  }

  factory SensorDevicesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SensorDevicesTableData(
      id: serializer.fromJson<String>(json['id']),
      aquariumId: serializer.fromJson<String>(json['aquariumId']),
      namePl: serializer.fromJson<String>(json['namePl']),
      sensorType: serializer.fromJson<String>(json['sensorType']),
      connectionMode: serializer.fromJson<String>(json['connectionMode']),
      status: serializer.fromJson<String>(json['status']),
      currentValue: serializer.fromJson<double?>(json['currentValue']),
      unit: serializer.fromJson<String>(json['unit']),
      batteryPct: serializer.fromJson<int?>(json['batteryPct']),
      lastUpdatedAt: serializer.fromJson<DateTime>(json['lastUpdatedAt']),
      lastCalibratedAt: serializer.fromJson<DateTime?>(
        json['lastCalibratedAt'],
      ),
      nextCalibrationDue: serializer.fromJson<DateTime?>(
        json['nextCalibrationDue'],
      ),
      mqttTopicPlaceholder: serializer.fromJson<String>(
        json['mqttTopicPlaceholder'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'aquariumId': serializer.toJson<String>(aquariumId),
      'namePl': serializer.toJson<String>(namePl),
      'sensorType': serializer.toJson<String>(sensorType),
      'connectionMode': serializer.toJson<String>(connectionMode),
      'status': serializer.toJson<String>(status),
      'currentValue': serializer.toJson<double?>(currentValue),
      'unit': serializer.toJson<String>(unit),
      'batteryPct': serializer.toJson<int?>(batteryPct),
      'lastUpdatedAt': serializer.toJson<DateTime>(lastUpdatedAt),
      'lastCalibratedAt': serializer.toJson<DateTime?>(lastCalibratedAt),
      'nextCalibrationDue': serializer.toJson<DateTime?>(nextCalibrationDue),
      'mqttTopicPlaceholder': serializer.toJson<String>(mqttTopicPlaceholder),
    };
  }

  SensorDevicesTableData copyWith({
    String? id,
    String? aquariumId,
    String? namePl,
    String? sensorType,
    String? connectionMode,
    String? status,
    Value<double?> currentValue = const Value.absent(),
    String? unit,
    Value<int?> batteryPct = const Value.absent(),
    DateTime? lastUpdatedAt,
    Value<DateTime?> lastCalibratedAt = const Value.absent(),
    Value<DateTime?> nextCalibrationDue = const Value.absent(),
    String? mqttTopicPlaceholder,
  }) => SensorDevicesTableData(
    id: id ?? this.id,
    aquariumId: aquariumId ?? this.aquariumId,
    namePl: namePl ?? this.namePl,
    sensorType: sensorType ?? this.sensorType,
    connectionMode: connectionMode ?? this.connectionMode,
    status: status ?? this.status,
    currentValue: currentValue.present ? currentValue.value : this.currentValue,
    unit: unit ?? this.unit,
    batteryPct: batteryPct.present ? batteryPct.value : this.batteryPct,
    lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
    lastCalibratedAt: lastCalibratedAt.present
        ? lastCalibratedAt.value
        : this.lastCalibratedAt,
    nextCalibrationDue: nextCalibrationDue.present
        ? nextCalibrationDue.value
        : this.nextCalibrationDue,
    mqttTopicPlaceholder: mqttTopicPlaceholder ?? this.mqttTopicPlaceholder,
  );
  SensorDevicesTableData copyWithCompanion(SensorDevicesTableCompanion data) {
    return SensorDevicesTableData(
      id: data.id.present ? data.id.value : this.id,
      aquariumId: data.aquariumId.present
          ? data.aquariumId.value
          : this.aquariumId,
      namePl: data.namePl.present ? data.namePl.value : this.namePl,
      sensorType: data.sensorType.present
          ? data.sensorType.value
          : this.sensorType,
      connectionMode: data.connectionMode.present
          ? data.connectionMode.value
          : this.connectionMode,
      status: data.status.present ? data.status.value : this.status,
      currentValue: data.currentValue.present
          ? data.currentValue.value
          : this.currentValue,
      unit: data.unit.present ? data.unit.value : this.unit,
      batteryPct: data.batteryPct.present
          ? data.batteryPct.value
          : this.batteryPct,
      lastUpdatedAt: data.lastUpdatedAt.present
          ? data.lastUpdatedAt.value
          : this.lastUpdatedAt,
      lastCalibratedAt: data.lastCalibratedAt.present
          ? data.lastCalibratedAt.value
          : this.lastCalibratedAt,
      nextCalibrationDue: data.nextCalibrationDue.present
          ? data.nextCalibrationDue.value
          : this.nextCalibrationDue,
      mqttTopicPlaceholder: data.mqttTopicPlaceholder.present
          ? data.mqttTopicPlaceholder.value
          : this.mqttTopicPlaceholder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SensorDevicesTableData(')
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
          ..write('mqttTopicPlaceholder: $mqttTopicPlaceholder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SensorDevicesTableData &&
          other.id == this.id &&
          other.aquariumId == this.aquariumId &&
          other.namePl == this.namePl &&
          other.sensorType == this.sensorType &&
          other.connectionMode == this.connectionMode &&
          other.status == this.status &&
          other.currentValue == this.currentValue &&
          other.unit == this.unit &&
          other.batteryPct == this.batteryPct &&
          other.lastUpdatedAt == this.lastUpdatedAt &&
          other.lastCalibratedAt == this.lastCalibratedAt &&
          other.nextCalibrationDue == this.nextCalibrationDue &&
          other.mqttTopicPlaceholder == this.mqttTopicPlaceholder);
}

class SensorDevicesTableCompanion
    extends UpdateCompanion<SensorDevicesTableData> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<String> namePl;
  final Value<String> sensorType;
  final Value<String> connectionMode;
  final Value<String> status;
  final Value<double?> currentValue;
  final Value<String> unit;
  final Value<int?> batteryPct;
  final Value<DateTime> lastUpdatedAt;
  final Value<DateTime?> lastCalibratedAt;
  final Value<DateTime?> nextCalibrationDue;
  final Value<String> mqttTopicPlaceholder;
  final Value<int> rowid;
  const SensorDevicesTableCompanion({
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
    this.rowid = const Value.absent(),
  });
  SensorDevicesTableCompanion.insert({
    required String id,
    required String aquariumId,
    required String namePl,
    required String sensorType,
    required String connectionMode,
    required String status,
    this.currentValue = const Value.absent(),
    required String unit,
    this.batteryPct = const Value.absent(),
    required DateTime lastUpdatedAt,
    this.lastCalibratedAt = const Value.absent(),
    this.nextCalibrationDue = const Value.absent(),
    this.mqttTopicPlaceholder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       namePl = Value(namePl),
       sensorType = Value(sensorType),
       connectionMode = Value(connectionMode),
       status = Value(status),
       unit = Value(unit),
       lastUpdatedAt = Value(lastUpdatedAt);
  static Insertable<SensorDevicesTableData> custom({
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
      if (rowid != null) 'rowid': rowid,
    });
  }

  SensorDevicesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<String>? namePl,
    Value<String>? sensorType,
    Value<String>? connectionMode,
    Value<String>? status,
    Value<double?>? currentValue,
    Value<String>? unit,
    Value<int?>? batteryPct,
    Value<DateTime>? lastUpdatedAt,
    Value<DateTime?>? lastCalibratedAt,
    Value<DateTime?>? nextCalibrationDue,
    Value<String>? mqttTopicPlaceholder,
    Value<int>? rowid,
  }) {
    return SensorDevicesTableCompanion(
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
      map['sensor_type'] = Variable<String>(sensorType.value);
    }
    if (connectionMode.present) {
      map['connection_mode'] = Variable<String>(connectionMode.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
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
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SensorDevicesTableCompanion(')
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
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SensorTodoItemsTableTable extends SensorTodoItemsTable
    with TableInfo<$SensorTodoItemsTableTable, SensorTodoItemsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SensorTodoItemsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const String $name = 'sensor_todo_items_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SensorTodoItemsTableData> instance, {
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
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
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
  SensorTodoItemsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SensorTodoItemsTableData(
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
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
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
  $SensorTodoItemsTableTable createAlias(String alias) {
    return $SensorTodoItemsTableTable(attachedDatabase, alias);
  }
}

class SensorTodoItemsTableData extends DataClass
    implements Insertable<SensorTodoItemsTableData> {
  final String id;
  final String aquariumId;
  final String titlePl;
  final String descriptionPl;
  final String category;
  final String priority;
  final bool isCompleted;
  final DateTime? dueDate;
  final String? linkedSensorId;
  final String? estimatedCostPln;
  final String? diyEsp32TipPl;
  const SensorTodoItemsTableData({
    required this.id,
    required this.aquariumId,
    required this.titlePl,
    required this.descriptionPl,
    required this.category,
    required this.priority,
    required this.isCompleted,
    this.dueDate,
    this.linkedSensorId,
    this.estimatedCostPln,
    this.diyEsp32TipPl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['aquarium_id'] = Variable<String>(aquariumId);
    map['title_pl'] = Variable<String>(titlePl);
    map['description_pl'] = Variable<String>(descriptionPl);
    map['category'] = Variable<String>(category);
    map['priority'] = Variable<String>(priority);
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<DateTime>(dueDate);
    }
    if (!nullToAbsent || linkedSensorId != null) {
      map['linked_sensor_id'] = Variable<String>(linkedSensorId);
    }
    if (!nullToAbsent || estimatedCostPln != null) {
      map['estimated_cost_pln'] = Variable<String>(estimatedCostPln);
    }
    if (!nullToAbsent || diyEsp32TipPl != null) {
      map['diy_esp32_tip_pl'] = Variable<String>(diyEsp32TipPl);
    }
    return map;
  }

  SensorTodoItemsTableCompanion toCompanion(bool nullToAbsent) {
    return SensorTodoItemsTableCompanion(
      id: Value(id),
      aquariumId: Value(aquariumId),
      titlePl: Value(titlePl),
      descriptionPl: Value(descriptionPl),
      category: Value(category),
      priority: Value(priority),
      isCompleted: Value(isCompleted),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      linkedSensorId: linkedSensorId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedSensorId),
      estimatedCostPln: estimatedCostPln == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedCostPln),
      diyEsp32TipPl: diyEsp32TipPl == null && nullToAbsent
          ? const Value.absent()
          : Value(diyEsp32TipPl),
    );
  }

  factory SensorTodoItemsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SensorTodoItemsTableData(
      id: serializer.fromJson<String>(json['id']),
      aquariumId: serializer.fromJson<String>(json['aquariumId']),
      titlePl: serializer.fromJson<String>(json['titlePl']),
      descriptionPl: serializer.fromJson<String>(json['descriptionPl']),
      category: serializer.fromJson<String>(json['category']),
      priority: serializer.fromJson<String>(json['priority']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      dueDate: serializer.fromJson<DateTime?>(json['dueDate']),
      linkedSensorId: serializer.fromJson<String?>(json['linkedSensorId']),
      estimatedCostPln: serializer.fromJson<String?>(json['estimatedCostPln']),
      diyEsp32TipPl: serializer.fromJson<String?>(json['diyEsp32TipPl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'aquariumId': serializer.toJson<String>(aquariumId),
      'titlePl': serializer.toJson<String>(titlePl),
      'descriptionPl': serializer.toJson<String>(descriptionPl),
      'category': serializer.toJson<String>(category),
      'priority': serializer.toJson<String>(priority),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'dueDate': serializer.toJson<DateTime?>(dueDate),
      'linkedSensorId': serializer.toJson<String?>(linkedSensorId),
      'estimatedCostPln': serializer.toJson<String?>(estimatedCostPln),
      'diyEsp32TipPl': serializer.toJson<String?>(diyEsp32TipPl),
    };
  }

  SensorTodoItemsTableData copyWith({
    String? id,
    String? aquariumId,
    String? titlePl,
    String? descriptionPl,
    String? category,
    String? priority,
    bool? isCompleted,
    Value<DateTime?> dueDate = const Value.absent(),
    Value<String?> linkedSensorId = const Value.absent(),
    Value<String?> estimatedCostPln = const Value.absent(),
    Value<String?> diyEsp32TipPl = const Value.absent(),
  }) => SensorTodoItemsTableData(
    id: id ?? this.id,
    aquariumId: aquariumId ?? this.aquariumId,
    titlePl: titlePl ?? this.titlePl,
    descriptionPl: descriptionPl ?? this.descriptionPl,
    category: category ?? this.category,
    priority: priority ?? this.priority,
    isCompleted: isCompleted ?? this.isCompleted,
    dueDate: dueDate.present ? dueDate.value : this.dueDate,
    linkedSensorId: linkedSensorId.present
        ? linkedSensorId.value
        : this.linkedSensorId,
    estimatedCostPln: estimatedCostPln.present
        ? estimatedCostPln.value
        : this.estimatedCostPln,
    diyEsp32TipPl: diyEsp32TipPl.present
        ? diyEsp32TipPl.value
        : this.diyEsp32TipPl,
  );
  SensorTodoItemsTableData copyWithCompanion(
    SensorTodoItemsTableCompanion data,
  ) {
    return SensorTodoItemsTableData(
      id: data.id.present ? data.id.value : this.id,
      aquariumId: data.aquariumId.present
          ? data.aquariumId.value
          : this.aquariumId,
      titlePl: data.titlePl.present ? data.titlePl.value : this.titlePl,
      descriptionPl: data.descriptionPl.present
          ? data.descriptionPl.value
          : this.descriptionPl,
      category: data.category.present ? data.category.value : this.category,
      priority: data.priority.present ? data.priority.value : this.priority,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      linkedSensorId: data.linkedSensorId.present
          ? data.linkedSensorId.value
          : this.linkedSensorId,
      estimatedCostPln: data.estimatedCostPln.present
          ? data.estimatedCostPln.value
          : this.estimatedCostPln,
      diyEsp32TipPl: data.diyEsp32TipPl.present
          ? data.diyEsp32TipPl.value
          : this.diyEsp32TipPl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SensorTodoItemsTableData(')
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
          ..write('diyEsp32TipPl: $diyEsp32TipPl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SensorTodoItemsTableData &&
          other.id == this.id &&
          other.aquariumId == this.aquariumId &&
          other.titlePl == this.titlePl &&
          other.descriptionPl == this.descriptionPl &&
          other.category == this.category &&
          other.priority == this.priority &&
          other.isCompleted == this.isCompleted &&
          other.dueDate == this.dueDate &&
          other.linkedSensorId == this.linkedSensorId &&
          other.estimatedCostPln == this.estimatedCostPln &&
          other.diyEsp32TipPl == this.diyEsp32TipPl);
}

class SensorTodoItemsTableCompanion
    extends UpdateCompanion<SensorTodoItemsTableData> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<String> titlePl;
  final Value<String> descriptionPl;
  final Value<String> category;
  final Value<String> priority;
  final Value<bool> isCompleted;
  final Value<DateTime?> dueDate;
  final Value<String?> linkedSensorId;
  final Value<String?> estimatedCostPln;
  final Value<String?> diyEsp32TipPl;
  final Value<int> rowid;
  const SensorTodoItemsTableCompanion({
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
  SensorTodoItemsTableCompanion.insert({
    required String id,
    required String aquariumId,
    required String titlePl,
    required String descriptionPl,
    required String category,
    required String priority,
    this.isCompleted = const Value.absent(),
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
       priority = Value(priority);
  static Insertable<SensorTodoItemsTableData> custom({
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

  SensorTodoItemsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<String>? titlePl,
    Value<String>? descriptionPl,
    Value<String>? category,
    Value<String>? priority,
    Value<bool>? isCompleted,
    Value<DateTime?>? dueDate,
    Value<String?>? linkedSensorId,
    Value<String?>? estimatedCostPln,
    Value<String?>? diyEsp32TipPl,
    Value<int>? rowid,
  }) {
    return SensorTodoItemsTableCompanion(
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
      map['category'] = Variable<String>(category.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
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
    return (StringBuffer('SensorTodoItemsTableCompanion(')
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

class $UserContextLogsTableTable extends UserContextLogsTable
    with TableInfo<$UserContextLogsTableTable, UserContextLogsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserContextLogsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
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
  static const String $name = 'user_context_logs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserContextLogsTableData> instance, {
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
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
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
  UserContextLogsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserContextLogsTableData(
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
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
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
      )!,
    );
  }

  @override
  $UserContextLogsTableTable createAlias(String alias) {
    return $UserContextLogsTableTable(attachedDatabase, alias);
  }
}

class UserContextLogsTableData extends DataClass
    implements Insertable<UserContextLogsTableData> {
  final String id;
  final String aquariumId;
  final DateTime timestamp;
  final String category;
  final String titlePl;
  final String detailsPl;
  final String metadataJson;
  const UserContextLogsTableData({
    required this.id,
    required this.aquariumId,
    required this.timestamp,
    required this.category,
    required this.titlePl,
    required this.detailsPl,
    required this.metadataJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['aquarium_id'] = Variable<String>(aquariumId);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['category'] = Variable<String>(category);
    map['title_pl'] = Variable<String>(titlePl);
    map['details_pl'] = Variable<String>(detailsPl);
    map['metadata_json'] = Variable<String>(metadataJson);
    return map;
  }

  UserContextLogsTableCompanion toCompanion(bool nullToAbsent) {
    return UserContextLogsTableCompanion(
      id: Value(id),
      aquariumId: Value(aquariumId),
      timestamp: Value(timestamp),
      category: Value(category),
      titlePl: Value(titlePl),
      detailsPl: Value(detailsPl),
      metadataJson: Value(metadataJson),
    );
  }

  factory UserContextLogsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserContextLogsTableData(
      id: serializer.fromJson<String>(json['id']),
      aquariumId: serializer.fromJson<String>(json['aquariumId']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      category: serializer.fromJson<String>(json['category']),
      titlePl: serializer.fromJson<String>(json['titlePl']),
      detailsPl: serializer.fromJson<String>(json['detailsPl']),
      metadataJson: serializer.fromJson<String>(json['metadataJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'aquariumId': serializer.toJson<String>(aquariumId),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'category': serializer.toJson<String>(category),
      'titlePl': serializer.toJson<String>(titlePl),
      'detailsPl': serializer.toJson<String>(detailsPl),
      'metadataJson': serializer.toJson<String>(metadataJson),
    };
  }

  UserContextLogsTableData copyWith({
    String? id,
    String? aquariumId,
    DateTime? timestamp,
    String? category,
    String? titlePl,
    String? detailsPl,
    String? metadataJson,
  }) => UserContextLogsTableData(
    id: id ?? this.id,
    aquariumId: aquariumId ?? this.aquariumId,
    timestamp: timestamp ?? this.timestamp,
    category: category ?? this.category,
    titlePl: titlePl ?? this.titlePl,
    detailsPl: detailsPl ?? this.detailsPl,
    metadataJson: metadataJson ?? this.metadataJson,
  );
  UserContextLogsTableData copyWithCompanion(
    UserContextLogsTableCompanion data,
  ) {
    return UserContextLogsTableData(
      id: data.id.present ? data.id.value : this.id,
      aquariumId: data.aquariumId.present
          ? data.aquariumId.value
          : this.aquariumId,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      category: data.category.present ? data.category.value : this.category,
      titlePl: data.titlePl.present ? data.titlePl.value : this.titlePl,
      detailsPl: data.detailsPl.present ? data.detailsPl.value : this.detailsPl,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserContextLogsTableData(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('timestamp: $timestamp, ')
          ..write('category: $category, ')
          ..write('titlePl: $titlePl, ')
          ..write('detailsPl: $detailsPl, ')
          ..write('metadataJson: $metadataJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    aquariumId,
    timestamp,
    category,
    titlePl,
    detailsPl,
    metadataJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserContextLogsTableData &&
          other.id == this.id &&
          other.aquariumId == this.aquariumId &&
          other.timestamp == this.timestamp &&
          other.category == this.category &&
          other.titlePl == this.titlePl &&
          other.detailsPl == this.detailsPl &&
          other.metadataJson == this.metadataJson);
}

class UserContextLogsTableCompanion
    extends UpdateCompanion<UserContextLogsTableData> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<DateTime> timestamp;
  final Value<String> category;
  final Value<String> titlePl;
  final Value<String> detailsPl;
  final Value<String> metadataJson;
  final Value<int> rowid;
  const UserContextLogsTableCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.category = const Value.absent(),
    this.titlePl = const Value.absent(),
    this.detailsPl = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserContextLogsTableCompanion.insert({
    required String id,
    required String aquariumId,
    required DateTime timestamp,
    required String category,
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
  static Insertable<UserContextLogsTableData> custom({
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

  UserContextLogsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<DateTime>? timestamp,
    Value<String>? category,
    Value<String>? titlePl,
    Value<String>? detailsPl,
    Value<String>? metadataJson,
    Value<int>? rowid,
  }) {
    return UserContextLogsTableCompanion(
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
      map['category'] = Variable<String>(category.value);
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
    return (StringBuffer('UserContextLogsTableCompanion(')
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

class $AlertNotificationsTableTable extends AlertNotificationsTable
    with TableInfo<$AlertNotificationsTableTable, AlertNotificationsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlertNotificationsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tierMeta = const VerificationMeta('tier');
  @override
  late final GeneratedColumn<String> tier = GeneratedColumn<String>(
    'tier',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceModuleMeta = const VerificationMeta(
    'sourceModule',
  );
  @override
  late final GeneratedColumn<String> sourceModule = GeneratedColumn<String>(
    'source_module',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  @override
  late final GeneratedColumn<bool> isRead = GeneratedColumn<bool>(
    'is_read',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_read" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_acknowledged" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alert_notifications_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlertNotificationsTableData> instance, {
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
    if (data.containsKey('tier')) {
      context.handle(
        _tierMeta,
        tier.isAcceptableOrUnknown(data['tier']!, _tierMeta),
      );
    } else if (isInserting) {
      context.missing(_tierMeta);
    }
    if (data.containsKey('source_module')) {
      context.handle(
        _sourceModuleMeta,
        sourceModule.isAcceptableOrUnknown(
          data['source_module']!,
          _sourceModuleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceModuleMeta);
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
    } else if (isInserting) {
      context.missing(_deepLinkRouteMeta);
    }
    if (data.containsKey('is_read')) {
      context.handle(
        _isReadMeta,
        isRead.isAcceptableOrUnknown(data['is_read']!, _isReadMeta),
      );
    }
    if (data.containsKey('is_acknowledged')) {
      context.handle(
        _isAcknowledgedMeta,
        isAcknowledged.isAcceptableOrUnknown(
          data['is_acknowledged']!,
          _isAcknowledgedMeta,
        ),
      );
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AlertNotificationsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlertNotificationsTableData(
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
      tier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tier'],
      )!,
      sourceModule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_module'],
      )!,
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
      )!,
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
    );
  }

  @override
  $AlertNotificationsTableTable createAlias(String alias) {
    return $AlertNotificationsTableTable(attachedDatabase, alias);
  }
}

class AlertNotificationsTableData extends DataClass
    implements Insertable<AlertNotificationsTableData> {
  final String id;
  final String aquariumId;
  final DateTime createdAt;
  final String tier;
  final String sourceModule;
  final String titlePl;
  final String messagePl;
  final String deepLinkRoute;
  final bool isRead;
  final bool isAcknowledged;
  final DateTime? snoozedUntil;
  const AlertNotificationsTableData({
    required this.id,
    required this.aquariumId,
    required this.createdAt,
    required this.tier,
    required this.sourceModule,
    required this.titlePl,
    required this.messagePl,
    required this.deepLinkRoute,
    required this.isRead,
    required this.isAcknowledged,
    this.snoozedUntil,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['aquarium_id'] = Variable<String>(aquariumId);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['tier'] = Variable<String>(tier);
    map['source_module'] = Variable<String>(sourceModule);
    map['title_pl'] = Variable<String>(titlePl);
    map['message_pl'] = Variable<String>(messagePl);
    map['deep_link_route'] = Variable<String>(deepLinkRoute);
    map['is_read'] = Variable<bool>(isRead);
    map['is_acknowledged'] = Variable<bool>(isAcknowledged);
    if (!nullToAbsent || snoozedUntil != null) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil);
    }
    return map;
  }

  AlertNotificationsTableCompanion toCompanion(bool nullToAbsent) {
    return AlertNotificationsTableCompanion(
      id: Value(id),
      aquariumId: Value(aquariumId),
      createdAt: Value(createdAt),
      tier: Value(tier),
      sourceModule: Value(sourceModule),
      titlePl: Value(titlePl),
      messagePl: Value(messagePl),
      deepLinkRoute: Value(deepLinkRoute),
      isRead: Value(isRead),
      isAcknowledged: Value(isAcknowledged),
      snoozedUntil: snoozedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(snoozedUntil),
    );
  }

  factory AlertNotificationsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AlertNotificationsTableData(
      id: serializer.fromJson<String>(json['id']),
      aquariumId: serializer.fromJson<String>(json['aquariumId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      tier: serializer.fromJson<String>(json['tier']),
      sourceModule: serializer.fromJson<String>(json['sourceModule']),
      titlePl: serializer.fromJson<String>(json['titlePl']),
      messagePl: serializer.fromJson<String>(json['messagePl']),
      deepLinkRoute: serializer.fromJson<String>(json['deepLinkRoute']),
      isRead: serializer.fromJson<bool>(json['isRead']),
      isAcknowledged: serializer.fromJson<bool>(json['isAcknowledged']),
      snoozedUntil: serializer.fromJson<DateTime?>(json['snoozedUntil']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'aquariumId': serializer.toJson<String>(aquariumId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'tier': serializer.toJson<String>(tier),
      'sourceModule': serializer.toJson<String>(sourceModule),
      'titlePl': serializer.toJson<String>(titlePl),
      'messagePl': serializer.toJson<String>(messagePl),
      'deepLinkRoute': serializer.toJson<String>(deepLinkRoute),
      'isRead': serializer.toJson<bool>(isRead),
      'isAcknowledged': serializer.toJson<bool>(isAcknowledged),
      'snoozedUntil': serializer.toJson<DateTime?>(snoozedUntil),
    };
  }

  AlertNotificationsTableData copyWith({
    String? id,
    String? aquariumId,
    DateTime? createdAt,
    String? tier,
    String? sourceModule,
    String? titlePl,
    String? messagePl,
    String? deepLinkRoute,
    bool? isRead,
    bool? isAcknowledged,
    Value<DateTime?> snoozedUntil = const Value.absent(),
  }) => AlertNotificationsTableData(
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
    snoozedUntil: snoozedUntil.present ? snoozedUntil.value : this.snoozedUntil,
  );
  AlertNotificationsTableData copyWithCompanion(
    AlertNotificationsTableCompanion data,
  ) {
    return AlertNotificationsTableData(
      id: data.id.present ? data.id.value : this.id,
      aquariumId: data.aquariumId.present
          ? data.aquariumId.value
          : this.aquariumId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      tier: data.tier.present ? data.tier.value : this.tier,
      sourceModule: data.sourceModule.present
          ? data.sourceModule.value
          : this.sourceModule,
      titlePl: data.titlePl.present ? data.titlePl.value : this.titlePl,
      messagePl: data.messagePl.present ? data.messagePl.value : this.messagePl,
      deepLinkRoute: data.deepLinkRoute.present
          ? data.deepLinkRoute.value
          : this.deepLinkRoute,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
      isAcknowledged: data.isAcknowledged.present
          ? data.isAcknowledged.value
          : this.isAcknowledged,
      snoozedUntil: data.snoozedUntil.present
          ? data.snoozedUntil.value
          : this.snoozedUntil,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AlertNotificationsTableData(')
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
          ..write('snoozedUntil: $snoozedUntil')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AlertNotificationsTableData &&
          other.id == this.id &&
          other.aquariumId == this.aquariumId &&
          other.createdAt == this.createdAt &&
          other.tier == this.tier &&
          other.sourceModule == this.sourceModule &&
          other.titlePl == this.titlePl &&
          other.messagePl == this.messagePl &&
          other.deepLinkRoute == this.deepLinkRoute &&
          other.isRead == this.isRead &&
          other.isAcknowledged == this.isAcknowledged &&
          other.snoozedUntil == this.snoozedUntil);
}

class AlertNotificationsTableCompanion
    extends UpdateCompanion<AlertNotificationsTableData> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<DateTime> createdAt;
  final Value<String> tier;
  final Value<String> sourceModule;
  final Value<String> titlePl;
  final Value<String> messagePl;
  final Value<String> deepLinkRoute;
  final Value<bool> isRead;
  final Value<bool> isAcknowledged;
  final Value<DateTime?> snoozedUntil;
  final Value<int> rowid;
  const AlertNotificationsTableCompanion({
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
    this.rowid = const Value.absent(),
  });
  AlertNotificationsTableCompanion.insert({
    required String id,
    required String aquariumId,
    required DateTime createdAt,
    required String tier,
    required String sourceModule,
    required String titlePl,
    required String messagePl,
    required String deepLinkRoute,
    this.isRead = const Value.absent(),
    this.isAcknowledged = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       createdAt = Value(createdAt),
       tier = Value(tier),
       sourceModule = Value(sourceModule),
       titlePl = Value(titlePl),
       messagePl = Value(messagePl),
       deepLinkRoute = Value(deepLinkRoute);
  static Insertable<AlertNotificationsTableData> custom({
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
      if (rowid != null) 'rowid': rowid,
    });
  }

  AlertNotificationsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<DateTime>? createdAt,
    Value<String>? tier,
    Value<String>? sourceModule,
    Value<String>? titlePl,
    Value<String>? messagePl,
    Value<String>? deepLinkRoute,
    Value<bool>? isRead,
    Value<bool>? isAcknowledged,
    Value<DateTime?>? snoozedUntil,
    Value<int>? rowid,
  }) {
    return AlertNotificationsTableCompanion(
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
      map['tier'] = Variable<String>(tier.value);
    }
    if (sourceModule.present) {
      map['source_module'] = Variable<String>(sourceModule.value);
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
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlertNotificationsTableCompanion(')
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
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CareRemindersTableTable extends CareRemindersTable
    with TableInfo<$CareRemindersTableTable, CareRemindersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CareRemindersTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _notesPlMeta = const VerificationMeta(
    'notesPl',
  );
  @override
  late final GeneratedColumn<String> notesPl = GeneratedColumn<String>(
    'notes_pl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextDueAtMeta = const VerificationMeta(
    'nextDueAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextDueAt = GeneratedColumn<DateTime>(
    'next_due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastCompletedAtMeta = const VerificationMeta(
    'lastCompletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastCompletedAt =
      GeneratedColumn<DateTime>(
        'last_completed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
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
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _contextCheckHintPlMeta =
      const VerificationMeta('contextCheckHintPl');
  @override
  late final GeneratedColumn<String> contextCheckHintPl =
      GeneratedColumn<String>(
        'context_check_hint_pl',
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
    titlePl,
    notesPl,
    category,
    intervalDays,
    nextDueAt,
    lastCompletedAt,
    snoozedUntil,
    isEnabled,
    contextCheckHintPl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'care_reminders_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CareRemindersTableData> instance, {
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
    if (data.containsKey('notes_pl')) {
      context.handle(
        _notesPlMeta,
        notesPl.isAcceptableOrUnknown(data['notes_pl']!, _notesPlMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_intervalDaysMeta);
    }
    if (data.containsKey('next_due_at')) {
      context.handle(
        _nextDueAtMeta,
        nextDueAt.isAcceptableOrUnknown(data['next_due_at']!, _nextDueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_nextDueAtMeta);
    }
    if (data.containsKey('last_completed_at')) {
      context.handle(
        _lastCompletedAtMeta,
        lastCompletedAt.isAcceptableOrUnknown(
          data['last_completed_at']!,
          _lastCompletedAtMeta,
        ),
      );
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
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    if (data.containsKey('context_check_hint_pl')) {
      context.handle(
        _contextCheckHintPlMeta,
        contextCheckHintPl.isAcceptableOrUnknown(
          data['context_check_hint_pl']!,
          _contextCheckHintPlMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CareRemindersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CareRemindersTableData(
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
      notesPl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes_pl'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      nextDueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_due_at'],
      )!,
      lastCompletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_completed_at'],
      ),
      snoozedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}snoozed_until'],
      ),
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      contextCheckHintPl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}context_check_hint_pl'],
      )!,
    );
  }

  @override
  $CareRemindersTableTable createAlias(String alias) {
    return $CareRemindersTableTable(attachedDatabase, alias);
  }
}

class CareRemindersTableData extends DataClass
    implements Insertable<CareRemindersTableData> {
  final String id;
  final String aquariumId;
  final String titlePl;
  final String notesPl;
  final String category;
  final int intervalDays;
  final DateTime nextDueAt;
  final DateTime? lastCompletedAt;
  final DateTime? snoozedUntil;
  final bool isEnabled;
  final String contextCheckHintPl;
  const CareRemindersTableData({
    required this.id,
    required this.aquariumId,
    required this.titlePl,
    required this.notesPl,
    required this.category,
    required this.intervalDays,
    required this.nextDueAt,
    this.lastCompletedAt,
    this.snoozedUntil,
    required this.isEnabled,
    required this.contextCheckHintPl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['aquarium_id'] = Variable<String>(aquariumId);
    map['title_pl'] = Variable<String>(titlePl);
    map['notes_pl'] = Variable<String>(notesPl);
    map['category'] = Variable<String>(category);
    map['interval_days'] = Variable<int>(intervalDays);
    map['next_due_at'] = Variable<DateTime>(nextDueAt);
    if (!nullToAbsent || lastCompletedAt != null) {
      map['last_completed_at'] = Variable<DateTime>(lastCompletedAt);
    }
    if (!nullToAbsent || snoozedUntil != null) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil);
    }
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['context_check_hint_pl'] = Variable<String>(contextCheckHintPl);
    return map;
  }

  CareRemindersTableCompanion toCompanion(bool nullToAbsent) {
    return CareRemindersTableCompanion(
      id: Value(id),
      aquariumId: Value(aquariumId),
      titlePl: Value(titlePl),
      notesPl: Value(notesPl),
      category: Value(category),
      intervalDays: Value(intervalDays),
      nextDueAt: Value(nextDueAt),
      lastCompletedAt: lastCompletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCompletedAt),
      snoozedUntil: snoozedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(snoozedUntil),
      isEnabled: Value(isEnabled),
      contextCheckHintPl: Value(contextCheckHintPl),
    );
  }

  factory CareRemindersTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CareRemindersTableData(
      id: serializer.fromJson<String>(json['id']),
      aquariumId: serializer.fromJson<String>(json['aquariumId']),
      titlePl: serializer.fromJson<String>(json['titlePl']),
      notesPl: serializer.fromJson<String>(json['notesPl']),
      category: serializer.fromJson<String>(json['category']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      nextDueAt: serializer.fromJson<DateTime>(json['nextDueAt']),
      lastCompletedAt: serializer.fromJson<DateTime?>(json['lastCompletedAt']),
      snoozedUntil: serializer.fromJson<DateTime?>(json['snoozedUntil']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      contextCheckHintPl: serializer.fromJson<String>(
        json['contextCheckHintPl'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'aquariumId': serializer.toJson<String>(aquariumId),
      'titlePl': serializer.toJson<String>(titlePl),
      'notesPl': serializer.toJson<String>(notesPl),
      'category': serializer.toJson<String>(category),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'nextDueAt': serializer.toJson<DateTime>(nextDueAt),
      'lastCompletedAt': serializer.toJson<DateTime?>(lastCompletedAt),
      'snoozedUntil': serializer.toJson<DateTime?>(snoozedUntil),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'contextCheckHintPl': serializer.toJson<String>(contextCheckHintPl),
    };
  }

  CareRemindersTableData copyWith({
    String? id,
    String? aquariumId,
    String? titlePl,
    String? notesPl,
    String? category,
    int? intervalDays,
    DateTime? nextDueAt,
    Value<DateTime?> lastCompletedAt = const Value.absent(),
    Value<DateTime?> snoozedUntil = const Value.absent(),
    bool? isEnabled,
    String? contextCheckHintPl,
  }) => CareRemindersTableData(
    id: id ?? this.id,
    aquariumId: aquariumId ?? this.aquariumId,
    titlePl: titlePl ?? this.titlePl,
    notesPl: notesPl ?? this.notesPl,
    category: category ?? this.category,
    intervalDays: intervalDays ?? this.intervalDays,
    nextDueAt: nextDueAt ?? this.nextDueAt,
    lastCompletedAt: lastCompletedAt.present
        ? lastCompletedAt.value
        : this.lastCompletedAt,
    snoozedUntil: snoozedUntil.present ? snoozedUntil.value : this.snoozedUntil,
    isEnabled: isEnabled ?? this.isEnabled,
    contextCheckHintPl: contextCheckHintPl ?? this.contextCheckHintPl,
  );
  CareRemindersTableData copyWithCompanion(CareRemindersTableCompanion data) {
    return CareRemindersTableData(
      id: data.id.present ? data.id.value : this.id,
      aquariumId: data.aquariumId.present
          ? data.aquariumId.value
          : this.aquariumId,
      titlePl: data.titlePl.present ? data.titlePl.value : this.titlePl,
      notesPl: data.notesPl.present ? data.notesPl.value : this.notesPl,
      category: data.category.present ? data.category.value : this.category,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      nextDueAt: data.nextDueAt.present ? data.nextDueAt.value : this.nextDueAt,
      lastCompletedAt: data.lastCompletedAt.present
          ? data.lastCompletedAt.value
          : this.lastCompletedAt,
      snoozedUntil: data.snoozedUntil.present
          ? data.snoozedUntil.value
          : this.snoozedUntil,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      contextCheckHintPl: data.contextCheckHintPl.present
          ? data.contextCheckHintPl.value
          : this.contextCheckHintPl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CareRemindersTableData(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('titlePl: $titlePl, ')
          ..write('notesPl: $notesPl, ')
          ..write('category: $category, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('lastCompletedAt: $lastCompletedAt, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('contextCheckHintPl: $contextCheckHintPl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    aquariumId,
    titlePl,
    notesPl,
    category,
    intervalDays,
    nextDueAt,
    lastCompletedAt,
    snoozedUntil,
    isEnabled,
    contextCheckHintPl,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CareRemindersTableData &&
          other.id == this.id &&
          other.aquariumId == this.aquariumId &&
          other.titlePl == this.titlePl &&
          other.notesPl == this.notesPl &&
          other.category == this.category &&
          other.intervalDays == this.intervalDays &&
          other.nextDueAt == this.nextDueAt &&
          other.lastCompletedAt == this.lastCompletedAt &&
          other.snoozedUntil == this.snoozedUntil &&
          other.isEnabled == this.isEnabled &&
          other.contextCheckHintPl == this.contextCheckHintPl);
}

class CareRemindersTableCompanion
    extends UpdateCompanion<CareRemindersTableData> {
  final Value<String> id;
  final Value<String> aquariumId;
  final Value<String> titlePl;
  final Value<String> notesPl;
  final Value<String> category;
  final Value<int> intervalDays;
  final Value<DateTime> nextDueAt;
  final Value<DateTime?> lastCompletedAt;
  final Value<DateTime?> snoozedUntil;
  final Value<bool> isEnabled;
  final Value<String> contextCheckHintPl;
  final Value<int> rowid;
  const CareRemindersTableCompanion({
    this.id = const Value.absent(),
    this.aquariumId = const Value.absent(),
    this.titlePl = const Value.absent(),
    this.notesPl = const Value.absent(),
    this.category = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.nextDueAt = const Value.absent(),
    this.lastCompletedAt = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.contextCheckHintPl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CareRemindersTableCompanion.insert({
    required String id,
    required String aquariumId,
    required String titlePl,
    this.notesPl = const Value.absent(),
    required String category,
    required int intervalDays,
    required DateTime nextDueAt,
    this.lastCompletedAt = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.contextCheckHintPl = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       aquariumId = Value(aquariumId),
       titlePl = Value(titlePl),
       category = Value(category),
       intervalDays = Value(intervalDays),
       nextDueAt = Value(nextDueAt);
  static Insertable<CareRemindersTableData> custom({
    Expression<String>? id,
    Expression<String>? aquariumId,
    Expression<String>? titlePl,
    Expression<String>? notesPl,
    Expression<String>? category,
    Expression<int>? intervalDays,
    Expression<DateTime>? nextDueAt,
    Expression<DateTime>? lastCompletedAt,
    Expression<DateTime>? snoozedUntil,
    Expression<bool>? isEnabled,
    Expression<String>? contextCheckHintPl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (aquariumId != null) 'aquarium_id': aquariumId,
      if (titlePl != null) 'title_pl': titlePl,
      if (notesPl != null) 'notes_pl': notesPl,
      if (category != null) 'category': category,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (nextDueAt != null) 'next_due_at': nextDueAt,
      if (lastCompletedAt != null) 'last_completed_at': lastCompletedAt,
      if (snoozedUntil != null) 'snoozed_until': snoozedUntil,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (contextCheckHintPl != null)
        'context_check_hint_pl': contextCheckHintPl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CareRemindersTableCompanion copyWith({
    Value<String>? id,
    Value<String>? aquariumId,
    Value<String>? titlePl,
    Value<String>? notesPl,
    Value<String>? category,
    Value<int>? intervalDays,
    Value<DateTime>? nextDueAt,
    Value<DateTime?>? lastCompletedAt,
    Value<DateTime?>? snoozedUntil,
    Value<bool>? isEnabled,
    Value<String>? contextCheckHintPl,
    Value<int>? rowid,
  }) {
    return CareRemindersTableCompanion(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      titlePl: titlePl ?? this.titlePl,
      notesPl: notesPl ?? this.notesPl,
      category: category ?? this.category,
      intervalDays: intervalDays ?? this.intervalDays,
      nextDueAt: nextDueAt ?? this.nextDueAt,
      lastCompletedAt: lastCompletedAt ?? this.lastCompletedAt,
      snoozedUntil: snoozedUntil ?? this.snoozedUntil,
      isEnabled: isEnabled ?? this.isEnabled,
      contextCheckHintPl: contextCheckHintPl ?? this.contextCheckHintPl,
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
    if (notesPl.present) {
      map['notes_pl'] = Variable<String>(notesPl.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (nextDueAt.present) {
      map['next_due_at'] = Variable<DateTime>(nextDueAt.value);
    }
    if (lastCompletedAt.present) {
      map['last_completed_at'] = Variable<DateTime>(lastCompletedAt.value);
    }
    if (snoozedUntil.present) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (contextCheckHintPl.present) {
      map['context_check_hint_pl'] = Variable<String>(contextCheckHintPl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CareRemindersTableCompanion(')
          ..write('id: $id, ')
          ..write('aquariumId: $aquariumId, ')
          ..write('titlePl: $titlePl, ')
          ..write('notesPl: $notesPl, ')
          ..write('category: $category, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('lastCompletedAt: $lastCompletedAt, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('contextCheckHintPl: $contextCheckHintPl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AquariumsTableTable aquariumsTable = $AquariumsTableTable(this);
  late final $FishSpeciesTableTable fishSpeciesTable = $FishSpeciesTableTable(
    this,
  );
  late final $TankInhabitantsTableTable tankInhabitantsTable =
      $TankInhabitantsTableTable(this);
  late final $WaterReadingsTableTable waterReadingsTable =
      $WaterReadingsTableTable(this);
  late final $VideoEventLogsTableTable videoEventLogsTable =
      $VideoEventLogsTableTable(this);
  late final $BehaviorSnapshotsTableTable behaviorSnapshotsTable =
      $BehaviorSnapshotsTableTable(this);
  late final $AdvisorRecommendationsTableTable advisorRecommendationsTable =
      $AdvisorRecommendationsTableTable(this);
  late final $SensorDevicesTableTable sensorDevicesTable =
      $SensorDevicesTableTable(this);
  late final $SensorTodoItemsTableTable sensorTodoItemsTable =
      $SensorTodoItemsTableTable(this);
  late final $UserContextLogsTableTable userContextLogsTable =
      $UserContextLogsTableTable(this);
  late final $AlertNotificationsTableTable alertNotificationsTable =
      $AlertNotificationsTableTable(this);
  late final $CareRemindersTableTable careRemindersTable =
      $CareRemindersTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    aquariumsTable,
    fishSpeciesTable,
    tankInhabitantsTable,
    waterReadingsTable,
    videoEventLogsTable,
    behaviorSnapshotsTable,
    advisorRecommendationsTable,
    sensorDevicesTable,
    sensorTodoItemsTable,
    userContextLogsTable,
    alertNotificationsTable,
    careRemindersTable,
  ];
}

typedef $$AquariumsTableTableCreateCompanionBuilder =
    AquariumsTableCompanion Function({
      required String id,
      required String name,
      required String tankType,
      required double volumeLiters,
      required double lengthCm,
      required double widthCm,
      required double heightCm,
      required DateTime setupDate,
      required String cyclingStatus,
      required String filterDescription,
      required int heaterWattage,
      required bool co2Enabled,
      required double lightingHoursPerDay,
      required String substrateType,
      required String plantDensity,
      required String waterSource,
      required String feedingSchedule,
      required String cameraSourceMode,
      Value<String?> rtspUrl,
      required bool is24x7MonitoringEnabled,
      Value<bool> closerMonitoringEnabled,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$AquariumsTableTableUpdateCompanionBuilder =
    AquariumsTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> tankType,
      Value<double> volumeLiters,
      Value<double> lengthCm,
      Value<double> widthCm,
      Value<double> heightCm,
      Value<DateTime> setupDate,
      Value<String> cyclingStatus,
      Value<String> filterDescription,
      Value<int> heaterWattage,
      Value<bool> co2Enabled,
      Value<double> lightingHoursPerDay,
      Value<String> substrateType,
      Value<String> plantDensity,
      Value<String> waterSource,
      Value<String> feedingSchedule,
      Value<String> cameraSourceMode,
      Value<String?> rtspUrl,
      Value<bool> is24x7MonitoringEnabled,
      Value<bool> closerMonitoringEnabled,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$AquariumsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AquariumsTableTable> {
  $$AquariumsTableTableFilterComposer({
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

  ColumnFilters<String> get tankType => $composableBuilder(
    column: $table.tankType,
    builder: (column) => ColumnFilters(column),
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

  ColumnFilters<String> get cyclingStatus => $composableBuilder(
    column: $table.cyclingStatus,
    builder: (column) => ColumnFilters(column),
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

  ColumnFilters<String> get plantDensity => $composableBuilder(
    column: $table.plantDensity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get waterSource => $composableBuilder(
    column: $table.waterSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feedingSchedule => $composableBuilder(
    column: $table.feedingSchedule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cameraSourceMode => $composableBuilder(
    column: $table.cameraSourceMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rtspUrl => $composableBuilder(
    column: $table.rtspUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get is24x7MonitoringEnabled => $composableBuilder(
    column: $table.is24x7MonitoringEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get closerMonitoringEnabled => $composableBuilder(
    column: $table.closerMonitoringEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AquariumsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AquariumsTableTable> {
  $$AquariumsTableTableOrderingComposer({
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

  ColumnOrderings<bool> get closerMonitoringEnabled => $composableBuilder(
    column: $table.closerMonitoringEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AquariumsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AquariumsTableTable> {
  $$AquariumsTableTableAnnotationComposer({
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

  GeneratedColumn<String> get tankType =>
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

  GeneratedColumn<String> get cyclingStatus => $composableBuilder(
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

  GeneratedColumn<String> get plantDensity => $composableBuilder(
    column: $table.plantDensity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get waterSource => $composableBuilder(
    column: $table.waterSource,
    builder: (column) => column,
  );

  GeneratedColumn<String> get feedingSchedule => $composableBuilder(
    column: $table.feedingSchedule,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cameraSourceMode => $composableBuilder(
    column: $table.cameraSourceMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rtspUrl =>
      $composableBuilder(column: $table.rtspUrl, builder: (column) => column);

  GeneratedColumn<bool> get is24x7MonitoringEnabled => $composableBuilder(
    column: $table.is24x7MonitoringEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get closerMonitoringEnabled => $composableBuilder(
    column: $table.closerMonitoringEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AquariumsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AquariumsTableTable,
          AquariumsTableData,
          $$AquariumsTableTableFilterComposer,
          $$AquariumsTableTableOrderingComposer,
          $$AquariumsTableTableAnnotationComposer,
          $$AquariumsTableTableCreateCompanionBuilder,
          $$AquariumsTableTableUpdateCompanionBuilder,
          (
            AquariumsTableData,
            BaseReferences<
              _$AppDatabase,
              $AquariumsTableTable,
              AquariumsTableData
            >,
          ),
          AquariumsTableData,
          PrefetchHooks Function()
        > {
  $$AquariumsTableTableTableManager(
    _$AppDatabase db,
    $AquariumsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AquariumsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AquariumsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AquariumsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> tankType = const Value.absent(),
                Value<double> volumeLiters = const Value.absent(),
                Value<double> lengthCm = const Value.absent(),
                Value<double> widthCm = const Value.absent(),
                Value<double> heightCm = const Value.absent(),
                Value<DateTime> setupDate = const Value.absent(),
                Value<String> cyclingStatus = const Value.absent(),
                Value<String> filterDescription = const Value.absent(),
                Value<int> heaterWattage = const Value.absent(),
                Value<bool> co2Enabled = const Value.absent(),
                Value<double> lightingHoursPerDay = const Value.absent(),
                Value<String> substrateType = const Value.absent(),
                Value<String> plantDensity = const Value.absent(),
                Value<String> waterSource = const Value.absent(),
                Value<String> feedingSchedule = const Value.absent(),
                Value<String> cameraSourceMode = const Value.absent(),
                Value<String?> rtspUrl = const Value.absent(),
                Value<bool> is24x7MonitoringEnabled = const Value.absent(),
                Value<bool> closerMonitoringEnabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AquariumsTableCompanion(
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
                closerMonitoringEnabled: closerMonitoringEnabled,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String tankType,
                required double volumeLiters,
                required double lengthCm,
                required double widthCm,
                required double heightCm,
                required DateTime setupDate,
                required String cyclingStatus,
                required String filterDescription,
                required int heaterWattage,
                required bool co2Enabled,
                required double lightingHoursPerDay,
                required String substrateType,
                required String plantDensity,
                required String waterSource,
                required String feedingSchedule,
                required String cameraSourceMode,
                Value<String?> rtspUrl = const Value.absent(),
                required bool is24x7MonitoringEnabled,
                Value<bool> closerMonitoringEnabled = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => AquariumsTableCompanion.insert(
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
                closerMonitoringEnabled: closerMonitoringEnabled,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AquariumsTableTable, AquariumsTableData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AquariumsTableTable,
                    AquariumsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AquariumsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AquariumsTableTable,
      AquariumsTableData,
      $$AquariumsTableTableFilterComposer,
      $$AquariumsTableTableOrderingComposer,
      $$AquariumsTableTableAnnotationComposer,
      $$AquariumsTableTableCreateCompanionBuilder,
      $$AquariumsTableTableUpdateCompanionBuilder,
      (
        AquariumsTableData,
        BaseReferences<_$AppDatabase, $AquariumsTableTable, AquariumsTableData>,
      ),
      AquariumsTableData,
      PrefetchHooks Function()
    >;
typedef $$FishSpeciesTableTableCreateCompanionBuilder =
    FishSpeciesTableCompanion Function({
      required String id,
      required String polishName,
      required String scientificName,
      required String category,
      required String waterType,
      required double minTankLiters,
      required double tempMinC,
      required double tempMaxC,
      required double phMin,
      required double phMax,
      required double ghMin,
      required double ghMax,
      required String temperament,
      required String swimmingZone,
      required int minSchoolSize,
      required double maxLengthCm,
      required double bioloadScore,
      required String careDifficulty,
      required String diet,
      required bool invertebrateSafe,
      required bool plantSafe,
      required String compatibilityNotesPl,
      Value<int> rowid,
    });
typedef $$FishSpeciesTableTableUpdateCompanionBuilder =
    FishSpeciesTableCompanion Function({
      Value<String> id,
      Value<String> polishName,
      Value<String> scientificName,
      Value<String> category,
      Value<String> waterType,
      Value<double> minTankLiters,
      Value<double> tempMinC,
      Value<double> tempMaxC,
      Value<double> phMin,
      Value<double> phMax,
      Value<double> ghMin,
      Value<double> ghMax,
      Value<String> temperament,
      Value<String> swimmingZone,
      Value<int> minSchoolSize,
      Value<double> maxLengthCm,
      Value<double> bioloadScore,
      Value<String> careDifficulty,
      Value<String> diet,
      Value<bool> invertebrateSafe,
      Value<bool> plantSafe,
      Value<String> compatibilityNotesPl,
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

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get waterType => $composableBuilder(
    column: $table.waterType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minTankLiters => $composableBuilder(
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

  ColumnFilters<String> get temperament => $composableBuilder(
    column: $table.temperament,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get swimmingZone => $composableBuilder(
    column: $table.swimmingZone,
    builder: (column) => ColumnFilters(column),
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

  ColumnFilters<String> get careDifficulty => $composableBuilder(
    column: $table.careDifficulty,
    builder: (column) => ColumnFilters(column),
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

  ColumnOrderings<double> get minTankLiters => $composableBuilder(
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

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get waterType =>
      $composableBuilder(column: $table.waterType, builder: (column) => column);

  GeneratedColumn<double> get minTankLiters => $composableBuilder(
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

  GeneratedColumn<String> get temperament => $composableBuilder(
    column: $table.temperament,
    builder: (column) => column,
  );

  GeneratedColumn<String> get swimmingZone => $composableBuilder(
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

  GeneratedColumn<String> get careDifficulty => $composableBuilder(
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
}

class $$FishSpeciesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FishSpeciesTableTable,
          FishSpeciesTableData,
          $$FishSpeciesTableTableFilterComposer,
          $$FishSpeciesTableTableOrderingComposer,
          $$FishSpeciesTableTableAnnotationComposer,
          $$FishSpeciesTableTableCreateCompanionBuilder,
          $$FishSpeciesTableTableUpdateCompanionBuilder,
          (
            FishSpeciesTableData,
            BaseReferences<
              _$AppDatabase,
              $FishSpeciesTableTable,
              FishSpeciesTableData
            >,
          ),
          FishSpeciesTableData,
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
                Value<String> category = const Value.absent(),
                Value<String> waterType = const Value.absent(),
                Value<double> minTankLiters = const Value.absent(),
                Value<double> tempMinC = const Value.absent(),
                Value<double> tempMaxC = const Value.absent(),
                Value<double> phMin = const Value.absent(),
                Value<double> phMax = const Value.absent(),
                Value<double> ghMin = const Value.absent(),
                Value<double> ghMax = const Value.absent(),
                Value<String> temperament = const Value.absent(),
                Value<String> swimmingZone = const Value.absent(),
                Value<int> minSchoolSize = const Value.absent(),
                Value<double> maxLengthCm = const Value.absent(),
                Value<double> bioloadScore = const Value.absent(),
                Value<String> careDifficulty = const Value.absent(),
                Value<String> diet = const Value.absent(),
                Value<bool> invertebrateSafe = const Value.absent(),
                Value<bool> plantSafe = const Value.absent(),
                Value<String> compatibilityNotesPl = const Value.absent(),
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
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String polishName,
                required String scientificName,
                required String category,
                required String waterType,
                required double minTankLiters,
                required double tempMinC,
                required double tempMaxC,
                required double phMin,
                required double phMax,
                required double ghMin,
                required double ghMax,
                required String temperament,
                required String swimmingZone,
                required int minSchoolSize,
                required double maxLengthCm,
                required double bioloadScore,
                required String careDifficulty,
                required String diet,
                required bool invertebrateSafe,
                required bool plantSafe,
                required String compatibilityNotesPl,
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
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FishSpeciesTableTable, FishSpeciesTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $FishSpeciesTableTable,
                    FishSpeciesTableData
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
      FishSpeciesTableData,
      $$FishSpeciesTableTableFilterComposer,
      $$FishSpeciesTableTableOrderingComposer,
      $$FishSpeciesTableTableAnnotationComposer,
      $$FishSpeciesTableTableCreateCompanionBuilder,
      $$FishSpeciesTableTableUpdateCompanionBuilder,
      (
        FishSpeciesTableData,
        BaseReferences<
          _$AppDatabase,
          $FishSpeciesTableTable,
          FishSpeciesTableData
        >,
      ),
      FishSpeciesTableData,
      PrefetchHooks Function()
    >;
typedef $$TankInhabitantsTableTableCreateCompanionBuilder =
    TankInhabitantsTableCompanion Function({
      required String id,
      required String aquariumId,
      required String speciesId,
      required int quantity,
      required DateTime addedAt,
      required String discoverySource,
      Value<double?> detectionConfidence,
      required String healthState,
      Value<String> notes,
      Value<String> fishNamesJson,
      Value<int> rowid,
    });
typedef $$TankInhabitantsTableTableUpdateCompanionBuilder =
    TankInhabitantsTableCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<String> speciesId,
      Value<int> quantity,
      Value<DateTime> addedAt,
      Value<String> discoverySource,
      Value<double?> detectionConfidence,
      Value<String> healthState,
      Value<String> notes,
      Value<String> fishNamesJson,
      Value<int> rowid,
    });

class $$TankInhabitantsTableTableFilterComposer
    extends Composer<_$AppDatabase, $TankInhabitantsTableTable> {
  $$TankInhabitantsTableTableFilterComposer({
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

  ColumnFilters<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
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

  ColumnFilters<String> get discoverySource => $composableBuilder(
    column: $table.discoverySource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get detectionConfidence => $composableBuilder(
    column: $table.detectionConfidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthState => $composableBuilder(
    column: $table.healthState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fishNamesJson => $composableBuilder(
    column: $table.fishNamesJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TankInhabitantsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TankInhabitantsTableTable> {
  $$TankInhabitantsTableTableOrderingComposer({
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

  ColumnOrderings<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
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

  ColumnOrderings<String> get fishNamesJson => $composableBuilder(
    column: $table.fishNamesJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TankInhabitantsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TankInhabitantsTableTable> {
  $$TankInhabitantsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get speciesId =>
      $composableBuilder(column: $table.speciesId, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<String> get discoverySource => $composableBuilder(
    column: $table.discoverySource,
    builder: (column) => column,
  );

  GeneratedColumn<double> get detectionConfidence => $composableBuilder(
    column: $table.detectionConfidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get healthState => $composableBuilder(
    column: $table.healthState,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get fishNamesJson => $composableBuilder(
    column: $table.fishNamesJson,
    builder: (column) => column,
  );
}

class $$TankInhabitantsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TankInhabitantsTableTable,
          TankInhabitantsTableData,
          $$TankInhabitantsTableTableFilterComposer,
          $$TankInhabitantsTableTableOrderingComposer,
          $$TankInhabitantsTableTableAnnotationComposer,
          $$TankInhabitantsTableTableCreateCompanionBuilder,
          $$TankInhabitantsTableTableUpdateCompanionBuilder,
          (
            TankInhabitantsTableData,
            BaseReferences<
              _$AppDatabase,
              $TankInhabitantsTableTable,
              TankInhabitantsTableData
            >,
          ),
          TankInhabitantsTableData,
          PrefetchHooks Function()
        > {
  $$TankInhabitantsTableTableTableManager(
    _$AppDatabase db,
    $TankInhabitantsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TankInhabitantsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TankInhabitantsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TankInhabitantsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<String> speciesId = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<String> discoverySource = const Value.absent(),
                Value<double?> detectionConfidence = const Value.absent(),
                Value<String> healthState = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> fishNamesJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TankInhabitantsTableCompanion(
                id: id,
                aquariumId: aquariumId,
                speciesId: speciesId,
                quantity: quantity,
                addedAt: addedAt,
                discoverySource: discoverySource,
                detectionConfidence: detectionConfidence,
                healthState: healthState,
                notes: notes,
                fishNamesJson: fishNamesJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required String speciesId,
                required int quantity,
                required DateTime addedAt,
                required String discoverySource,
                Value<double?> detectionConfidence = const Value.absent(),
                required String healthState,
                Value<String> notes = const Value.absent(),
                Value<String> fishNamesJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TankInhabitantsTableCompanion.insert(
                id: id,
                aquariumId: aquariumId,
                speciesId: speciesId,
                quantity: quantity,
                addedAt: addedAt,
                discoverySource: discoverySource,
                detectionConfidence: detectionConfidence,
                healthState: healthState,
                notes: notes,
                fishNamesJson: fishNamesJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TankInhabitantsTableTable,
                    TankInhabitantsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TankInhabitantsTableTable,
                    TankInhabitantsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TankInhabitantsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TankInhabitantsTableTable,
      TankInhabitantsTableData,
      $$TankInhabitantsTableTableFilterComposer,
      $$TankInhabitantsTableTableOrderingComposer,
      $$TankInhabitantsTableTableAnnotationComposer,
      $$TankInhabitantsTableTableCreateCompanionBuilder,
      $$TankInhabitantsTableTableUpdateCompanionBuilder,
      (
        TankInhabitantsTableData,
        BaseReferences<
          _$AppDatabase,
          $TankInhabitantsTableTable,
          TankInhabitantsTableData
        >,
      ),
      TankInhabitantsTableData,
      PrefetchHooks Function()
    >;
typedef $$WaterReadingsTableTableCreateCompanionBuilder =
    WaterReadingsTableCompanion Function({
      required String id,
      required String aquariumId,
      required DateTime recordedAt,
      required String source,
      required double tempC,
      required double ph,
      required double nh3MgL,
      required double no2MgL,
      required double no3MgL,
      required double ghDgh,
      required double khDkh,
      required double tdsPpm,
      Value<double> salinityPpt,
      required double dissolvedO2MgL,
      Value<double> co2Ppm,
      Value<int> rowid,
    });
typedef $$WaterReadingsTableTableUpdateCompanionBuilder =
    WaterReadingsTableCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<DateTime> recordedAt,
      Value<String> source,
      Value<double> tempC,
      Value<double> ph,
      Value<double> nh3MgL,
      Value<double> no2MgL,
      Value<double> no3MgL,
      Value<double> ghDgh,
      Value<double> khDkh,
      Value<double> tdsPpm,
      Value<double> salinityPpt,
      Value<double> dissolvedO2MgL,
      Value<double> co2Ppm,
      Value<int> rowid,
    });

class $$WaterReadingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $WaterReadingsTableTable> {
  $$WaterReadingsTableTableFilterComposer({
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

  ColumnFilters<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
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
}

class $$WaterReadingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $WaterReadingsTableTable> {
  $$WaterReadingsTableTableOrderingComposer({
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

  ColumnOrderings<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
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
}

class $$WaterReadingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $WaterReadingsTableTable> {
  $$WaterReadingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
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
}

class $$WaterReadingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WaterReadingsTableTable,
          WaterReadingsTableData,
          $$WaterReadingsTableTableFilterComposer,
          $$WaterReadingsTableTableOrderingComposer,
          $$WaterReadingsTableTableAnnotationComposer,
          $$WaterReadingsTableTableCreateCompanionBuilder,
          $$WaterReadingsTableTableUpdateCompanionBuilder,
          (
            WaterReadingsTableData,
            BaseReferences<
              _$AppDatabase,
              $WaterReadingsTableTable,
              WaterReadingsTableData
            >,
          ),
          WaterReadingsTableData,
          PrefetchHooks Function()
        > {
  $$WaterReadingsTableTableTableManager(
    _$AppDatabase db,
    $WaterReadingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WaterReadingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WaterReadingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WaterReadingsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<double> tempC = const Value.absent(),
                Value<double> ph = const Value.absent(),
                Value<double> nh3MgL = const Value.absent(),
                Value<double> no2MgL = const Value.absent(),
                Value<double> no3MgL = const Value.absent(),
                Value<double> ghDgh = const Value.absent(),
                Value<double> khDkh = const Value.absent(),
                Value<double> tdsPpm = const Value.absent(),
                Value<double> salinityPpt = const Value.absent(),
                Value<double> dissolvedO2MgL = const Value.absent(),
                Value<double> co2Ppm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterReadingsTableCompanion(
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
                required String source,
                required double tempC,
                required double ph,
                required double nh3MgL,
                required double no2MgL,
                required double no3MgL,
                required double ghDgh,
                required double khDkh,
                required double tdsPpm,
                Value<double> salinityPpt = const Value.absent(),
                required double dissolvedO2MgL,
                Value<double> co2Ppm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterReadingsTableCompanion.insert(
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
                  e.readTable<$WaterReadingsTableTable, WaterReadingsTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $WaterReadingsTableTable,
                    WaterReadingsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WaterReadingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WaterReadingsTableTable,
      WaterReadingsTableData,
      $$WaterReadingsTableTableFilterComposer,
      $$WaterReadingsTableTableOrderingComposer,
      $$WaterReadingsTableTableAnnotationComposer,
      $$WaterReadingsTableTableCreateCompanionBuilder,
      $$WaterReadingsTableTableUpdateCompanionBuilder,
      (
        WaterReadingsTableData,
        BaseReferences<
          _$AppDatabase,
          $WaterReadingsTableTable,
          WaterReadingsTableData
        >,
      ),
      WaterReadingsTableData,
      PrefetchHooks Function()
    >;
typedef $$VideoEventLogsTableTableCreateCompanionBuilder =
    VideoEventLogsTableCompanion Function({
      required String id,
      required String aquariumId,
      required DateTime timestamp,
      required String eventType,
      required String severity,
      required String titlePl,
      required String summaryPl,
      required double confidence,
      Value<String> snapshotRef,
      Value<String> detectionsJson,
      Value<bool> isReviewed,
      Value<int> rowid,
    });
typedef $$VideoEventLogsTableTableUpdateCompanionBuilder =
    VideoEventLogsTableCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<DateTime> timestamp,
      Value<String> eventType,
      Value<String> severity,
      Value<String> titlePl,
      Value<String> summaryPl,
      Value<double> confidence,
      Value<String> snapshotRef,
      Value<String> detectionsJson,
      Value<bool> isReviewed,
      Value<int> rowid,
    });

class $$VideoEventLogsTableTableFilterComposer
    extends Composer<_$AppDatabase, $VideoEventLogsTableTable> {
  $$VideoEventLogsTableTableFilterComposer({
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

  ColumnFilters<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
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
}

class $$VideoEventLogsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $VideoEventLogsTableTable> {
  $$VideoEventLogsTableTableOrderingComposer({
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

  ColumnOrderings<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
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
}

class $$VideoEventLogsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $VideoEventLogsTableTable> {
  $$VideoEventLogsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<String> get severity =>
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
}

class $$VideoEventLogsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VideoEventLogsTableTable,
          VideoEventLogsTableData,
          $$VideoEventLogsTableTableFilterComposer,
          $$VideoEventLogsTableTableOrderingComposer,
          $$VideoEventLogsTableTableAnnotationComposer,
          $$VideoEventLogsTableTableCreateCompanionBuilder,
          $$VideoEventLogsTableTableUpdateCompanionBuilder,
          (
            VideoEventLogsTableData,
            BaseReferences<
              _$AppDatabase,
              $VideoEventLogsTableTable,
              VideoEventLogsTableData
            >,
          ),
          VideoEventLogsTableData,
          PrefetchHooks Function()
        > {
  $$VideoEventLogsTableTableTableManager(
    _$AppDatabase db,
    $VideoEventLogsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VideoEventLogsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VideoEventLogsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$VideoEventLogsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<String> titlePl = const Value.absent(),
                Value<String> summaryPl = const Value.absent(),
                Value<double> confidence = const Value.absent(),
                Value<String> snapshotRef = const Value.absent(),
                Value<String> detectionsJson = const Value.absent(),
                Value<bool> isReviewed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VideoEventLogsTableCompanion(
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
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required DateTime timestamp,
                required String eventType,
                required String severity,
                required String titlePl,
                required String summaryPl,
                required double confidence,
                Value<String> snapshotRef = const Value.absent(),
                Value<String> detectionsJson = const Value.absent(),
                Value<bool> isReviewed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VideoEventLogsTableCompanion.insert(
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
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $VideoEventLogsTableTable,
                    VideoEventLogsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $VideoEventLogsTableTable,
                    VideoEventLogsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VideoEventLogsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VideoEventLogsTableTable,
      VideoEventLogsTableData,
      $$VideoEventLogsTableTableFilterComposer,
      $$VideoEventLogsTableTableOrderingComposer,
      $$VideoEventLogsTableTableAnnotationComposer,
      $$VideoEventLogsTableTableCreateCompanionBuilder,
      $$VideoEventLogsTableTableUpdateCompanionBuilder,
      (
        VideoEventLogsTableData,
        BaseReferences<
          _$AppDatabase,
          $VideoEventLogsTableTable,
          VideoEventLogsTableData
        >,
      ),
      VideoEventLogsTableData,
      PrefetchHooks Function()
    >;
typedef $$BehaviorSnapshotsTableTableCreateCompanionBuilder =
    BehaviorSnapshotsTableCompanion Function({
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
typedef $$BehaviorSnapshotsTableTableUpdateCompanionBuilder =
    BehaviorSnapshotsTableCompanion Function({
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

class $$BehaviorSnapshotsTableTableFilterComposer
    extends Composer<_$AppDatabase, $BehaviorSnapshotsTableTable> {
  $$BehaviorSnapshotsTableTableFilterComposer({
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

  ColumnFilters<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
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
}

class $$BehaviorSnapshotsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $BehaviorSnapshotsTableTable> {
  $$BehaviorSnapshotsTableTableOrderingComposer({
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

  ColumnOrderings<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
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
}

class $$BehaviorSnapshotsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $BehaviorSnapshotsTableTable> {
  $$BehaviorSnapshotsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => column,
  );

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
}

class $$BehaviorSnapshotsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BehaviorSnapshotsTableTable,
          BehaviorSnapshotsTableData,
          $$BehaviorSnapshotsTableTableFilterComposer,
          $$BehaviorSnapshotsTableTableOrderingComposer,
          $$BehaviorSnapshotsTableTableAnnotationComposer,
          $$BehaviorSnapshotsTableTableCreateCompanionBuilder,
          $$BehaviorSnapshotsTableTableUpdateCompanionBuilder,
          (
            BehaviorSnapshotsTableData,
            BaseReferences<
              _$AppDatabase,
              $BehaviorSnapshotsTableTable,
              BehaviorSnapshotsTableData
            >,
          ),
          BehaviorSnapshotsTableData,
          PrefetchHooks Function()
        > {
  $$BehaviorSnapshotsTableTableTableManager(
    _$AppDatabase db,
    $BehaviorSnapshotsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BehaviorSnapshotsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$BehaviorSnapshotsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$BehaviorSnapshotsTableTableAnnotationComposer(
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
              }) => BehaviorSnapshotsTableCompanion(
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
              }) => BehaviorSnapshotsTableCompanion.insert(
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
                  e.readTable<
                    $BehaviorSnapshotsTableTable,
                    BehaviorSnapshotsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $BehaviorSnapshotsTableTable,
                    BehaviorSnapshotsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BehaviorSnapshotsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BehaviorSnapshotsTableTable,
      BehaviorSnapshotsTableData,
      $$BehaviorSnapshotsTableTableFilterComposer,
      $$BehaviorSnapshotsTableTableOrderingComposer,
      $$BehaviorSnapshotsTableTableAnnotationComposer,
      $$BehaviorSnapshotsTableTableCreateCompanionBuilder,
      $$BehaviorSnapshotsTableTableUpdateCompanionBuilder,
      (
        BehaviorSnapshotsTableData,
        BaseReferences<
          _$AppDatabase,
          $BehaviorSnapshotsTableTable,
          BehaviorSnapshotsTableData
        >,
      ),
      BehaviorSnapshotsTableData,
      PrefetchHooks Function()
    >;
typedef $$AdvisorRecommendationsTableTableCreateCompanionBuilder =
    AdvisorRecommendationsTableCompanion Function({
      required String id,
      required String aquariumId,
      required DateTime createdAt,
      required String titlePl,
      required String severity,
      required String correlatedTriggersJson,
      required String rootCauseExplanationPl,
      required String stepsJson,
      required String safetyWarningsJson,
      Value<double?> suggestedWaterChangePct,
      Value<double?> suggestedWaterChangeLiters,
      required String followUpQuestionsJson,
      required String status,
      Value<int> rowid,
    });
typedef $$AdvisorRecommendationsTableTableUpdateCompanionBuilder =
    AdvisorRecommendationsTableCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<DateTime> createdAt,
      Value<String> titlePl,
      Value<String> severity,
      Value<String> correlatedTriggersJson,
      Value<String> rootCauseExplanationPl,
      Value<String> stepsJson,
      Value<String> safetyWarningsJson,
      Value<double?> suggestedWaterChangePct,
      Value<double?> suggestedWaterChangeLiters,
      Value<String> followUpQuestionsJson,
      Value<String> status,
      Value<int> rowid,
    });

class $$AdvisorRecommendationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AdvisorRecommendationsTableTable> {
  $$AdvisorRecommendationsTableTableFilterComposer({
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

  ColumnFilters<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get correlatedTriggersJson => $composableBuilder(
    column: $table.correlatedTriggersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rootCauseExplanationPl => $composableBuilder(
    column: $table.rootCauseExplanationPl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stepsJson => $composableBuilder(
    column: $table.stepsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get safetyWarningsJson => $composableBuilder(
    column: $table.safetyWarningsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get suggestedWaterChangePct => $composableBuilder(
    column: $table.suggestedWaterChangePct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get suggestedWaterChangeLiters => $composableBuilder(
    column: $table.suggestedWaterChangeLiters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get followUpQuestionsJson => $composableBuilder(
    column: $table.followUpQuestionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AdvisorRecommendationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AdvisorRecommendationsTableTable> {
  $$AdvisorRecommendationsTableTableOrderingComposer({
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

  ColumnOrderings<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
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

  ColumnOrderings<String> get correlatedTriggersJson => $composableBuilder(
    column: $table.correlatedTriggersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rootCauseExplanationPl => $composableBuilder(
    column: $table.rootCauseExplanationPl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stepsJson => $composableBuilder(
    column: $table.stepsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get safetyWarningsJson => $composableBuilder(
    column: $table.safetyWarningsJson,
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

  ColumnOrderings<String> get followUpQuestionsJson => $composableBuilder(
    column: $table.followUpQuestionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AdvisorRecommendationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AdvisorRecommendationsTableTable> {
  $$AdvisorRecommendationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get titlePl =>
      $composableBuilder(column: $table.titlePl, builder: (column) => column);

  GeneratedColumn<String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<String> get correlatedTriggersJson => $composableBuilder(
    column: $table.correlatedTriggersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rootCauseExplanationPl => $composableBuilder(
    column: $table.rootCauseExplanationPl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stepsJson =>
      $composableBuilder(column: $table.stepsJson, builder: (column) => column);

  GeneratedColumn<String> get safetyWarningsJson => $composableBuilder(
    column: $table.safetyWarningsJson,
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

  GeneratedColumn<String> get followUpQuestionsJson => $composableBuilder(
    column: $table.followUpQuestionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$AdvisorRecommendationsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AdvisorRecommendationsTableTable,
          AdvisorRecommendationsTableData,
          $$AdvisorRecommendationsTableTableFilterComposer,
          $$AdvisorRecommendationsTableTableOrderingComposer,
          $$AdvisorRecommendationsTableTableAnnotationComposer,
          $$AdvisorRecommendationsTableTableCreateCompanionBuilder,
          $$AdvisorRecommendationsTableTableUpdateCompanionBuilder,
          (
            AdvisorRecommendationsTableData,
            BaseReferences<
              _$AppDatabase,
              $AdvisorRecommendationsTableTable,
              AdvisorRecommendationsTableData
            >,
          ),
          AdvisorRecommendationsTableData,
          PrefetchHooks Function()
        > {
  $$AdvisorRecommendationsTableTableTableManager(
    _$AppDatabase db,
    $AdvisorRecommendationsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AdvisorRecommendationsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AdvisorRecommendationsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AdvisorRecommendationsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> titlePl = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<String> correlatedTriggersJson = const Value.absent(),
                Value<String> rootCauseExplanationPl = const Value.absent(),
                Value<String> stepsJson = const Value.absent(),
                Value<String> safetyWarningsJson = const Value.absent(),
                Value<double?> suggestedWaterChangePct = const Value.absent(),
                Value<double?> suggestedWaterChangeLiters =
                    const Value.absent(),
                Value<String> followUpQuestionsJson = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AdvisorRecommendationsTableCompanion(
                id: id,
                aquariumId: aquariumId,
                createdAt: createdAt,
                titlePl: titlePl,
                severity: severity,
                correlatedTriggersJson: correlatedTriggersJson,
                rootCauseExplanationPl: rootCauseExplanationPl,
                stepsJson: stepsJson,
                safetyWarningsJson: safetyWarningsJson,
                suggestedWaterChangePct: suggestedWaterChangePct,
                suggestedWaterChangeLiters: suggestedWaterChangeLiters,
                followUpQuestionsJson: followUpQuestionsJson,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required DateTime createdAt,
                required String titlePl,
                required String severity,
                required String correlatedTriggersJson,
                required String rootCauseExplanationPl,
                required String stepsJson,
                required String safetyWarningsJson,
                Value<double?> suggestedWaterChangePct = const Value.absent(),
                Value<double?> suggestedWaterChangeLiters =
                    const Value.absent(),
                required String followUpQuestionsJson,
                required String status,
                Value<int> rowid = const Value.absent(),
              }) => AdvisorRecommendationsTableCompanion.insert(
                id: id,
                aquariumId: aquariumId,
                createdAt: createdAt,
                titlePl: titlePl,
                severity: severity,
                correlatedTriggersJson: correlatedTriggersJson,
                rootCauseExplanationPl: rootCauseExplanationPl,
                stepsJson: stepsJson,
                safetyWarningsJson: safetyWarningsJson,
                suggestedWaterChangePct: suggestedWaterChangePct,
                suggestedWaterChangeLiters: suggestedWaterChangeLiters,
                followUpQuestionsJson: followUpQuestionsJson,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AdvisorRecommendationsTableTable,
                    AdvisorRecommendationsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AdvisorRecommendationsTableTable,
                    AdvisorRecommendationsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AdvisorRecommendationsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AdvisorRecommendationsTableTable,
      AdvisorRecommendationsTableData,
      $$AdvisorRecommendationsTableTableFilterComposer,
      $$AdvisorRecommendationsTableTableOrderingComposer,
      $$AdvisorRecommendationsTableTableAnnotationComposer,
      $$AdvisorRecommendationsTableTableCreateCompanionBuilder,
      $$AdvisorRecommendationsTableTableUpdateCompanionBuilder,
      (
        AdvisorRecommendationsTableData,
        BaseReferences<
          _$AppDatabase,
          $AdvisorRecommendationsTableTable,
          AdvisorRecommendationsTableData
        >,
      ),
      AdvisorRecommendationsTableData,
      PrefetchHooks Function()
    >;
typedef $$SensorDevicesTableTableCreateCompanionBuilder =
    SensorDevicesTableCompanion Function({
      required String id,
      required String aquariumId,
      required String namePl,
      required String sensorType,
      required String connectionMode,
      required String status,
      Value<double?> currentValue,
      required String unit,
      Value<int?> batteryPct,
      required DateTime lastUpdatedAt,
      Value<DateTime?> lastCalibratedAt,
      Value<DateTime?> nextCalibrationDue,
      Value<String> mqttTopicPlaceholder,
      Value<int> rowid,
    });
typedef $$SensorDevicesTableTableUpdateCompanionBuilder =
    SensorDevicesTableCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<String> namePl,
      Value<String> sensorType,
      Value<String> connectionMode,
      Value<String> status,
      Value<double?> currentValue,
      Value<String> unit,
      Value<int?> batteryPct,
      Value<DateTime> lastUpdatedAt,
      Value<DateTime?> lastCalibratedAt,
      Value<DateTime?> nextCalibrationDue,
      Value<String> mqttTopicPlaceholder,
      Value<int> rowid,
    });

class $$SensorDevicesTableTableFilterComposer
    extends Composer<_$AppDatabase, $SensorDevicesTableTable> {
  $$SensorDevicesTableTableFilterComposer({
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

  ColumnFilters<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namePl => $composableBuilder(
    column: $table.namePl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sensorType => $composableBuilder(
    column: $table.sensorType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get connectionMode => $composableBuilder(
    column: $table.connectionMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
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
}

class $$SensorDevicesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SensorDevicesTableTable> {
  $$SensorDevicesTableTableOrderingComposer({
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

  ColumnOrderings<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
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
}

class $$SensorDevicesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SensorDevicesTableTable> {
  $$SensorDevicesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get namePl =>
      $composableBuilder(column: $table.namePl, builder: (column) => column);

  GeneratedColumn<String> get sensorType => $composableBuilder(
    column: $table.sensorType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get connectionMode => $composableBuilder(
    column: $table.connectionMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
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
}

class $$SensorDevicesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SensorDevicesTableTable,
          SensorDevicesTableData,
          $$SensorDevicesTableTableFilterComposer,
          $$SensorDevicesTableTableOrderingComposer,
          $$SensorDevicesTableTableAnnotationComposer,
          $$SensorDevicesTableTableCreateCompanionBuilder,
          $$SensorDevicesTableTableUpdateCompanionBuilder,
          (
            SensorDevicesTableData,
            BaseReferences<
              _$AppDatabase,
              $SensorDevicesTableTable,
              SensorDevicesTableData
            >,
          ),
          SensorDevicesTableData,
          PrefetchHooks Function()
        > {
  $$SensorDevicesTableTableTableManager(
    _$AppDatabase db,
    $SensorDevicesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SensorDevicesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SensorDevicesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SensorDevicesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<String> namePl = const Value.absent(),
                Value<String> sensorType = const Value.absent(),
                Value<String> connectionMode = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<double?> currentValue = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<int?> batteryPct = const Value.absent(),
                Value<DateTime> lastUpdatedAt = const Value.absent(),
                Value<DateTime?> lastCalibratedAt = const Value.absent(),
                Value<DateTime?> nextCalibrationDue = const Value.absent(),
                Value<String> mqttTopicPlaceholder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SensorDevicesTableCompanion(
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
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required String namePl,
                required String sensorType,
                required String connectionMode,
                required String status,
                Value<double?> currentValue = const Value.absent(),
                required String unit,
                Value<int?> batteryPct = const Value.absent(),
                required DateTime lastUpdatedAt,
                Value<DateTime?> lastCalibratedAt = const Value.absent(),
                Value<DateTime?> nextCalibrationDue = const Value.absent(),
                Value<String> mqttTopicPlaceholder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SensorDevicesTableCompanion.insert(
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
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SensorDevicesTableTable, SensorDevicesTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $SensorDevicesTableTable,
                    SensorDevicesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SensorDevicesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SensorDevicesTableTable,
      SensorDevicesTableData,
      $$SensorDevicesTableTableFilterComposer,
      $$SensorDevicesTableTableOrderingComposer,
      $$SensorDevicesTableTableAnnotationComposer,
      $$SensorDevicesTableTableCreateCompanionBuilder,
      $$SensorDevicesTableTableUpdateCompanionBuilder,
      (
        SensorDevicesTableData,
        BaseReferences<
          _$AppDatabase,
          $SensorDevicesTableTable,
          SensorDevicesTableData
        >,
      ),
      SensorDevicesTableData,
      PrefetchHooks Function()
    >;
typedef $$SensorTodoItemsTableTableCreateCompanionBuilder =
    SensorTodoItemsTableCompanion Function({
      required String id,
      required String aquariumId,
      required String titlePl,
      required String descriptionPl,
      required String category,
      required String priority,
      Value<bool> isCompleted,
      Value<DateTime?> dueDate,
      Value<String?> linkedSensorId,
      Value<String?> estimatedCostPln,
      Value<String?> diyEsp32TipPl,
      Value<int> rowid,
    });
typedef $$SensorTodoItemsTableTableUpdateCompanionBuilder =
    SensorTodoItemsTableCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<String> titlePl,
      Value<String> descriptionPl,
      Value<String> category,
      Value<String> priority,
      Value<bool> isCompleted,
      Value<DateTime?> dueDate,
      Value<String?> linkedSensorId,
      Value<String?> estimatedCostPln,
      Value<String?> diyEsp32TipPl,
      Value<int> rowid,
    });

class $$SensorTodoItemsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SensorTodoItemsTableTable> {
  $$SensorTodoItemsTableTableFilterComposer({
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

  ColumnFilters<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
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

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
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
}

class $$SensorTodoItemsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SensorTodoItemsTableTable> {
  $$SensorTodoItemsTableTableOrderingComposer({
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

  ColumnOrderings<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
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
}

class $$SensorTodoItemsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SensorTodoItemsTableTable> {
  $$SensorTodoItemsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get titlePl =>
      $composableBuilder(column: $table.titlePl, builder: (column) => column);

  GeneratedColumn<String> get descriptionPl => $composableBuilder(
    column: $table.descriptionPl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get priority =>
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
}

class $$SensorTodoItemsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SensorTodoItemsTableTable,
          SensorTodoItemsTableData,
          $$SensorTodoItemsTableTableFilterComposer,
          $$SensorTodoItemsTableTableOrderingComposer,
          $$SensorTodoItemsTableTableAnnotationComposer,
          $$SensorTodoItemsTableTableCreateCompanionBuilder,
          $$SensorTodoItemsTableTableUpdateCompanionBuilder,
          (
            SensorTodoItemsTableData,
            BaseReferences<
              _$AppDatabase,
              $SensorTodoItemsTableTable,
              SensorTodoItemsTableData
            >,
          ),
          SensorTodoItemsTableData,
          PrefetchHooks Function()
        > {
  $$SensorTodoItemsTableTableTableManager(
    _$AppDatabase db,
    $SensorTodoItemsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SensorTodoItemsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SensorTodoItemsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SensorTodoItemsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<String> titlePl = const Value.absent(),
                Value<String> descriptionPl = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> dueDate = const Value.absent(),
                Value<String?> linkedSensorId = const Value.absent(),
                Value<String?> estimatedCostPln = const Value.absent(),
                Value<String?> diyEsp32TipPl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SensorTodoItemsTableCompanion(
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
                required String category,
                required String priority,
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> dueDate = const Value.absent(),
                Value<String?> linkedSensorId = const Value.absent(),
                Value<String?> estimatedCostPln = const Value.absent(),
                Value<String?> diyEsp32TipPl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SensorTodoItemsTableCompanion.insert(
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
                  e.readTable<
                    $SensorTodoItemsTableTable,
                    SensorTodoItemsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SensorTodoItemsTableTable,
                    SensorTodoItemsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SensorTodoItemsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SensorTodoItemsTableTable,
      SensorTodoItemsTableData,
      $$SensorTodoItemsTableTableFilterComposer,
      $$SensorTodoItemsTableTableOrderingComposer,
      $$SensorTodoItemsTableTableAnnotationComposer,
      $$SensorTodoItemsTableTableCreateCompanionBuilder,
      $$SensorTodoItemsTableTableUpdateCompanionBuilder,
      (
        SensorTodoItemsTableData,
        BaseReferences<
          _$AppDatabase,
          $SensorTodoItemsTableTable,
          SensorTodoItemsTableData
        >,
      ),
      SensorTodoItemsTableData,
      PrefetchHooks Function()
    >;
typedef $$UserContextLogsTableTableCreateCompanionBuilder =
    UserContextLogsTableCompanion Function({
      required String id,
      required String aquariumId,
      required DateTime timestamp,
      required String category,
      required String titlePl,
      required String detailsPl,
      Value<String> metadataJson,
      Value<int> rowid,
    });
typedef $$UserContextLogsTableTableUpdateCompanionBuilder =
    UserContextLogsTableCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<DateTime> timestamp,
      Value<String> category,
      Value<String> titlePl,
      Value<String> detailsPl,
      Value<String> metadataJson,
      Value<int> rowid,
    });

class $$UserContextLogsTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserContextLogsTableTable> {
  $$UserContextLogsTableTableFilterComposer({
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

  ColumnFilters<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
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
}

class $$UserContextLogsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserContextLogsTableTable> {
  $$UserContextLogsTableTableOrderingComposer({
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

  ColumnOrderings<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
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
}

class $$UserContextLogsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserContextLogsTableTable> {
  $$UserContextLogsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get titlePl =>
      $composableBuilder(column: $table.titlePl, builder: (column) => column);

  GeneratedColumn<String> get detailsPl =>
      $composableBuilder(column: $table.detailsPl, builder: (column) => column);

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );
}

class $$UserContextLogsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserContextLogsTableTable,
          UserContextLogsTableData,
          $$UserContextLogsTableTableFilterComposer,
          $$UserContextLogsTableTableOrderingComposer,
          $$UserContextLogsTableTableAnnotationComposer,
          $$UserContextLogsTableTableCreateCompanionBuilder,
          $$UserContextLogsTableTableUpdateCompanionBuilder,
          (
            UserContextLogsTableData,
            BaseReferences<
              _$AppDatabase,
              $UserContextLogsTableTable,
              UserContextLogsTableData
            >,
          ),
          UserContextLogsTableData,
          PrefetchHooks Function()
        > {
  $$UserContextLogsTableTableTableManager(
    _$AppDatabase db,
    $UserContextLogsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserContextLogsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserContextLogsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$UserContextLogsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> titlePl = const Value.absent(),
                Value<String> detailsPl = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserContextLogsTableCompanion(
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
                required String category,
                required String titlePl,
                required String detailsPl,
                Value<String> metadataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserContextLogsTableCompanion.insert(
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
                  e.readTable<
                    $UserContextLogsTableTable,
                    UserContextLogsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserContextLogsTableTable,
                    UserContextLogsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserContextLogsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserContextLogsTableTable,
      UserContextLogsTableData,
      $$UserContextLogsTableTableFilterComposer,
      $$UserContextLogsTableTableOrderingComposer,
      $$UserContextLogsTableTableAnnotationComposer,
      $$UserContextLogsTableTableCreateCompanionBuilder,
      $$UserContextLogsTableTableUpdateCompanionBuilder,
      (
        UserContextLogsTableData,
        BaseReferences<
          _$AppDatabase,
          $UserContextLogsTableTable,
          UserContextLogsTableData
        >,
      ),
      UserContextLogsTableData,
      PrefetchHooks Function()
    >;
typedef $$AlertNotificationsTableTableCreateCompanionBuilder =
    AlertNotificationsTableCompanion Function({
      required String id,
      required String aquariumId,
      required DateTime createdAt,
      required String tier,
      required String sourceModule,
      required String titlePl,
      required String messagePl,
      required String deepLinkRoute,
      Value<bool> isRead,
      Value<bool> isAcknowledged,
      Value<DateTime?> snoozedUntil,
      Value<int> rowid,
    });
typedef $$AlertNotificationsTableTableUpdateCompanionBuilder =
    AlertNotificationsTableCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<DateTime> createdAt,
      Value<String> tier,
      Value<String> sourceModule,
      Value<String> titlePl,
      Value<String> messagePl,
      Value<String> deepLinkRoute,
      Value<bool> isRead,
      Value<bool> isAcknowledged,
      Value<DateTime?> snoozedUntil,
      Value<int> rowid,
    });

class $$AlertNotificationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AlertNotificationsTableTable> {
  $$AlertNotificationsTableTableFilterComposer({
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

  ColumnFilters<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tier => $composableBuilder(
    column: $table.tier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceModule => $composableBuilder(
    column: $table.sourceModule,
    builder: (column) => ColumnFilters(column),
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
}

class $$AlertNotificationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AlertNotificationsTableTable> {
  $$AlertNotificationsTableTableOrderingComposer({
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

  ColumnOrderings<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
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
}

class $$AlertNotificationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlertNotificationsTableTable> {
  $$AlertNotificationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get tier =>
      $composableBuilder(column: $table.tier, builder: (column) => column);

  GeneratedColumn<String> get sourceModule => $composableBuilder(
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
}

class $$AlertNotificationsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlertNotificationsTableTable,
          AlertNotificationsTableData,
          $$AlertNotificationsTableTableFilterComposer,
          $$AlertNotificationsTableTableOrderingComposer,
          $$AlertNotificationsTableTableAnnotationComposer,
          $$AlertNotificationsTableTableCreateCompanionBuilder,
          $$AlertNotificationsTableTableUpdateCompanionBuilder,
          (
            AlertNotificationsTableData,
            BaseReferences<
              _$AppDatabase,
              $AlertNotificationsTableTable,
              AlertNotificationsTableData
            >,
          ),
          AlertNotificationsTableData,
          PrefetchHooks Function()
        > {
  $$AlertNotificationsTableTableTableManager(
    _$AppDatabase db,
    $AlertNotificationsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlertNotificationsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AlertNotificationsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AlertNotificationsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> tier = const Value.absent(),
                Value<String> sourceModule = const Value.absent(),
                Value<String> titlePl = const Value.absent(),
                Value<String> messagePl = const Value.absent(),
                Value<String> deepLinkRoute = const Value.absent(),
                Value<bool> isRead = const Value.absent(),
                Value<bool> isAcknowledged = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlertNotificationsTableCompanion(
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
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required DateTime createdAt,
                required String tier,
                required String sourceModule,
                required String titlePl,
                required String messagePl,
                required String deepLinkRoute,
                Value<bool> isRead = const Value.absent(),
                Value<bool> isAcknowledged = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlertNotificationsTableCompanion.insert(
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
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AlertNotificationsTableTable,
                    AlertNotificationsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AlertNotificationsTableTable,
                    AlertNotificationsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AlertNotificationsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlertNotificationsTableTable,
      AlertNotificationsTableData,
      $$AlertNotificationsTableTableFilterComposer,
      $$AlertNotificationsTableTableOrderingComposer,
      $$AlertNotificationsTableTableAnnotationComposer,
      $$AlertNotificationsTableTableCreateCompanionBuilder,
      $$AlertNotificationsTableTableUpdateCompanionBuilder,
      (
        AlertNotificationsTableData,
        BaseReferences<
          _$AppDatabase,
          $AlertNotificationsTableTable,
          AlertNotificationsTableData
        >,
      ),
      AlertNotificationsTableData,
      PrefetchHooks Function()
    >;
typedef $$CareRemindersTableTableCreateCompanionBuilder =
    CareRemindersTableCompanion Function({
      required String id,
      required String aquariumId,
      required String titlePl,
      Value<String> notesPl,
      required String category,
      required int intervalDays,
      required DateTime nextDueAt,
      Value<DateTime?> lastCompletedAt,
      Value<DateTime?> snoozedUntil,
      Value<bool> isEnabled,
      Value<String> contextCheckHintPl,
      Value<int> rowid,
    });
typedef $$CareRemindersTableTableUpdateCompanionBuilder =
    CareRemindersTableCompanion Function({
      Value<String> id,
      Value<String> aquariumId,
      Value<String> titlePl,
      Value<String> notesPl,
      Value<String> category,
      Value<int> intervalDays,
      Value<DateTime> nextDueAt,
      Value<DateTime?> lastCompletedAt,
      Value<DateTime?> snoozedUntil,
      Value<bool> isEnabled,
      Value<String> contextCheckHintPl,
      Value<int> rowid,
    });

class $$CareRemindersTableTableFilterComposer
    extends Composer<_$AppDatabase, $CareRemindersTableTable> {
  $$CareRemindersTableTableFilterComposer({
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

  ColumnFilters<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notesPl => $composableBuilder(
    column: $table.notesPl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCompletedAt => $composableBuilder(
    column: $table.lastCompletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contextCheckHintPl => $composableBuilder(
    column: $table.contextCheckHintPl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CareRemindersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CareRemindersTableTable> {
  $$CareRemindersTableTableOrderingComposer({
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

  ColumnOrderings<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titlePl => $composableBuilder(
    column: $table.titlePl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notesPl => $composableBuilder(
    column: $table.notesPl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCompletedAt => $composableBuilder(
    column: $table.lastCompletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contextCheckHintPl => $composableBuilder(
    column: $table.contextCheckHintPl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CareRemindersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CareRemindersTableTable> {
  $$CareRemindersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get aquariumId => $composableBuilder(
    column: $table.aquariumId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get titlePl =>
      $composableBuilder(column: $table.titlePl, builder: (column) => column);

  GeneratedColumn<String> get notesPl =>
      $composableBuilder(column: $table.notesPl, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextDueAt =>
      $composableBuilder(column: $table.nextDueAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastCompletedAt => $composableBuilder(
    column: $table.lastCompletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<String> get contextCheckHintPl => $composableBuilder(
    column: $table.contextCheckHintPl,
    builder: (column) => column,
  );
}

class $$CareRemindersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CareRemindersTableTable,
          CareRemindersTableData,
          $$CareRemindersTableTableFilterComposer,
          $$CareRemindersTableTableOrderingComposer,
          $$CareRemindersTableTableAnnotationComposer,
          $$CareRemindersTableTableCreateCompanionBuilder,
          $$CareRemindersTableTableUpdateCompanionBuilder,
          (
            CareRemindersTableData,
            BaseReferences<
              _$AppDatabase,
              $CareRemindersTableTable,
              CareRemindersTableData
            >,
          ),
          CareRemindersTableData,
          PrefetchHooks Function()
        > {
  $$CareRemindersTableTableTableManager(
    _$AppDatabase db,
    $CareRemindersTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CareRemindersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CareRemindersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CareRemindersTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> aquariumId = const Value.absent(),
                Value<String> titlePl = const Value.absent(),
                Value<String> notesPl = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<DateTime> nextDueAt = const Value.absent(),
                Value<DateTime?> lastCompletedAt = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<String> contextCheckHintPl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CareRemindersTableCompanion(
                id: id,
                aquariumId: aquariumId,
                titlePl: titlePl,
                notesPl: notesPl,
                category: category,
                intervalDays: intervalDays,
                nextDueAt: nextDueAt,
                lastCompletedAt: lastCompletedAt,
                snoozedUntil: snoozedUntil,
                isEnabled: isEnabled,
                contextCheckHintPl: contextCheckHintPl,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String aquariumId,
                required String titlePl,
                Value<String> notesPl = const Value.absent(),
                required String category,
                required int intervalDays,
                required DateTime nextDueAt,
                Value<DateTime?> lastCompletedAt = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<String> contextCheckHintPl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CareRemindersTableCompanion.insert(
                id: id,
                aquariumId: aquariumId,
                titlePl: titlePl,
                notesPl: notesPl,
                category: category,
                intervalDays: intervalDays,
                nextDueAt: nextDueAt,
                lastCompletedAt: lastCompletedAt,
                snoozedUntil: snoozedUntil,
                isEnabled: isEnabled,
                contextCheckHintPl: contextCheckHintPl,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CareRemindersTableTable, CareRemindersTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $CareRemindersTableTable,
                    CareRemindersTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CareRemindersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CareRemindersTableTable,
      CareRemindersTableData,
      $$CareRemindersTableTableFilterComposer,
      $$CareRemindersTableTableOrderingComposer,
      $$CareRemindersTableTableAnnotationComposer,
      $$CareRemindersTableTableCreateCompanionBuilder,
      $$CareRemindersTableTableUpdateCompanionBuilder,
      (
        CareRemindersTableData,
        BaseReferences<
          _$AppDatabase,
          $CareRemindersTableTable,
          CareRemindersTableData
        >,
      ),
      CareRemindersTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AquariumsTableTableTableManager get aquariumsTable =>
      $$AquariumsTableTableTableManager(_db, _db.aquariumsTable);
  $$FishSpeciesTableTableTableManager get fishSpeciesTable =>
      $$FishSpeciesTableTableTableManager(_db, _db.fishSpeciesTable);
  $$TankInhabitantsTableTableTableManager get tankInhabitantsTable =>
      $$TankInhabitantsTableTableTableManager(_db, _db.tankInhabitantsTable);
  $$WaterReadingsTableTableTableManager get waterReadingsTable =>
      $$WaterReadingsTableTableTableManager(_db, _db.waterReadingsTable);
  $$VideoEventLogsTableTableTableManager get videoEventLogsTable =>
      $$VideoEventLogsTableTableTableManager(_db, _db.videoEventLogsTable);
  $$BehaviorSnapshotsTableTableTableManager get behaviorSnapshotsTable =>
      $$BehaviorSnapshotsTableTableTableManager(
        _db,
        _db.behaviorSnapshotsTable,
      );
  $$AdvisorRecommendationsTableTableTableManager
  get advisorRecommendationsTable =>
      $$AdvisorRecommendationsTableTableTableManager(
        _db,
        _db.advisorRecommendationsTable,
      );
  $$SensorDevicesTableTableTableManager get sensorDevicesTable =>
      $$SensorDevicesTableTableTableManager(_db, _db.sensorDevicesTable);
  $$SensorTodoItemsTableTableTableManager get sensorTodoItemsTable =>
      $$SensorTodoItemsTableTableTableManager(_db, _db.sensorTodoItemsTable);
  $$UserContextLogsTableTableTableManager get userContextLogsTable =>
      $$UserContextLogsTableTableTableManager(_db, _db.userContextLogsTable);
  $$AlertNotificationsTableTableTableManager get alertNotificationsTable =>
      $$AlertNotificationsTableTableTableManager(
        _db,
        _db.alertNotificationsTable,
      );
  $$CareRemindersTableTableTableManager get careRemindersTable =>
      $$CareRemindersTableTableTableManager(_db, _db.careRemindersTable);
}

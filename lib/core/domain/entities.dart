/// Immutable domain entities. Drift maps rows directly onto these classes
/// via `@UseRowClass`, so constructor parameter names must match columns.
library;

import 'dart:convert';

import 'enums.dart';

class Aquarium {
  const Aquarium({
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
    required this.createdAt,
  });

  final String id;
  final String name;
  final TankType tankType;
  final double volumeLiters;
  final double lengthCm;
  final double widthCm;
  final double heightCm;
  final DateTime setupDate;
  final CyclingStatus cyclingStatus;
  final String filterDescription;
  final int heaterWattage;
  final bool co2Enabled;
  final double lightingHoursPerDay;
  final String substrateType;
  final PlantDensity plantDensity;
  final WaterSource waterSource;
  final String feedingSchedule;
  final CameraSourceMode cameraSourceMode;
  final String? rtspUrl;
  final bool is24x7MonitoringEnabled;
  final DateTime createdAt;

  bool get isMarine => tankType == TankType.marine;

  /// Gross volume from dimensions in liters.
  static double volumeFromDimensions(double l, double w, double h) => (l * w * h) / 1000.0;

  Aquarium copyWith({
    String? name,
    TankType? tankType,
    double? volumeLiters,
    double? lengthCm,
    double? widthCm,
    double? heightCm,
    DateTime? setupDate,
    CyclingStatus? cyclingStatus,
    String? filterDescription,
    int? heaterWattage,
    bool? co2Enabled,
    double? lightingHoursPerDay,
    String? substrateType,
    PlantDensity? plantDensity,
    WaterSource? waterSource,
    String? feedingSchedule,
    CameraSourceMode? cameraSourceMode,
    String? rtspUrl,
    bool? is24x7MonitoringEnabled,
  }) =>
      Aquarium(
        id: id,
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
        is24x7MonitoringEnabled: is24x7MonitoringEnabled ?? this.is24x7MonitoringEnabled,
        createdAt: createdAt,
      );
}

class FishSpecies {
  const FishSpecies({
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
    this.finNipper = false,
    this.longFinned = false,
    this.medicationSensitive = false,
  });

  final String id;
  final String polishName;
  final String scientificName;
  final SpeciesCategory category;
  final WaterType waterType;
  final int minTankLiters;
  final double tempMinC;
  final double tempMaxC;
  final double phMin;
  final double phMax;
  final double ghMin;
  final double ghMax;
  final Temperament temperament;
  final SwimmingZone swimmingZone;

  /// 1 for solitary species; schooling species need at least this many.
  final int minSchoolSize;
  final double maxLengthCm;

  /// Bioload units per individual (neon tetra ≈ 1.0).
  final double bioloadScore;
  final CareDifficulty careDifficulty;
  final String diet;

  /// False when the species eats shrimp/snails.
  final bool invertebrateSafe;
  final bool plantSafe;
  final String compatibilityNotesPl;

  /// Nips the fins of slow, long-finned tankmates.
  final bool finNipper;
  final bool longFinned;

  /// Scaleless or medication-sensitive (catfish, loaches) — half doses only.
  final bool medicationSensitive;

  bool get isInvertebrate => category == SpeciesCategory.shrimp || category == SpeciesCategory.snail;
  bool get isSchooling => minSchoolSize >= 5;
}

class TankInhabitant {
  const TankInhabitant({
    required this.id,
    required this.aquariumId,
    required this.speciesId,
    required this.quantity,
    required this.addedAt,
    required this.discoverySource,
    this.detectionConfidence,
    required this.healthState,
    this.notes = '',
  });

  final String id;
  final String aquariumId;
  final String speciesId;
  final int quantity;
  final DateTime addedAt;
  final DiscoverySource discoverySource;
  final double? detectionConfidence;
  final HealthState healthState;
  final String notes;

  TankInhabitant copyWith({int? quantity, HealthState? healthState, String? notes}) => TankInhabitant(
        id: id,
        aquariumId: aquariumId,
        speciesId: speciesId,
        quantity: quantity ?? this.quantity,
        addedAt: addedAt,
        discoverySource: discoverySource,
        detectionConfidence: detectionConfidence,
        healthState: healthState ?? this.healthState,
        notes: notes ?? this.notes,
      );
}

class WaterReading {
  const WaterReading({
    required this.id,
    required this.aquariumId,
    required this.recordedAt,
    required this.source,
    this.tempC,
    this.ph,
    this.nh3MgL,
    this.no2MgL,
    this.no3MgL,
    this.ghDgh,
    this.khDkh,
    this.tdsPpm,
    this.salinityPpt,
    this.dissolvedO2MgL,
    this.co2Ppm,
  });

  final String id;
  final String aquariumId;
  final DateTime recordedAt;
  final ReadingSource source;
  final double? tempC;
  final double? ph;
  final double? nh3MgL;
  final double? no2MgL;
  final double? no3MgL;
  final double? ghDgh;
  final double? khDkh;
  final double? tdsPpm;
  final double? salinityPpt;
  final double? dissolvedO2MgL;
  final double? co2Ppm;

  double? valueOf(WaterParam p) => switch (p) {
        WaterParam.temp => tempC,
        WaterParam.ph => ph,
        WaterParam.nh3 => nh3MgL,
        WaterParam.no2 => no2MgL,
        WaterParam.no3 => no3MgL,
        WaterParam.gh => ghDgh,
        WaterParam.kh => khDkh,
        WaterParam.tds => tdsPpm,
        WaterParam.salinity => salinityPpt,
        WaterParam.o2 => dissolvedO2MgL,
        WaterParam.co2 => co2Ppm,
      };

  /// Returns a copy with the given parameter values overridden.
  WaterReading withValues({
    required String id,
    required DateTime recordedAt,
    ReadingSource? source,
    Map<WaterParam, double?> values = const {},
  }) {
    double? v(WaterParam p) => values.containsKey(p) ? values[p] : valueOf(p);
    return WaterReading(
      id: id,
      aquariumId: aquariumId,
      recordedAt: recordedAt,
      source: source ?? this.source,
      tempC: v(WaterParam.temp),
      ph: v(WaterParam.ph),
      nh3MgL: v(WaterParam.nh3),
      no2MgL: v(WaterParam.no2),
      no3MgL: v(WaterParam.no3),
      ghDgh: v(WaterParam.gh),
      khDkh: v(WaterParam.kh),
      tdsPpm: v(WaterParam.tds),
      salinityPpt: v(WaterParam.salinity),
      dissolvedO2MgL: v(WaterParam.o2),
      co2Ppm: v(WaterParam.co2),
    );
  }
}

/// Normalized bounding box (0.0..1.0 in both axes).
class NormalizedRect {
  const NormalizedRect(this.left, this.top, this.width, this.height);
  final double left;
  final double top;
  final double width;
  final double height;

  bool contains(double x, double y) => x >= left && x <= left + width && y >= top && y <= top + height;

  Map<String, dynamic> toJson() => {'left': left, 'top': top, 'width': width, 'height': height};
  factory NormalizedRect.fromJson(Map<String, dynamic> j) => NormalizedRect(
        (j['left'] as num).toDouble(),
        (j['top'] as num).toDouble(),
        (j['width'] as num).toDouble(),
        (j['height'] as num).toDouble(),
      );
}

class VideoFrameDetection {
  const VideoFrameDetection({
    required this.trackId,
    required this.normalizedRect,
    required this.speciesId,
    required this.speciesNamePl,
    required this.speciesConfidence,
    required this.behaviorTag,
    required this.behaviorConfidence,
    this.diseaseFlag = DiseaseFlag.none,
    this.diseaseConfidence = 0,
  });

  final int trackId;
  final NormalizedRect normalizedRect;
  final String speciesId;
  final String speciesNamePl;
  final double speciesConfidence;
  final BehaviorTag behaviorTag;
  final double behaviorConfidence;
  final DiseaseFlag diseaseFlag;
  final double diseaseConfidence;

  bool get hasDisease => diseaseFlag != DiseaseFlag.none;

  Map<String, dynamic> toJson() => {
        'trackId': trackId,
        'normalizedRect': normalizedRect.toJson(),
        'speciesId': speciesId,
        'speciesNamePl': speciesNamePl,
        'speciesConfidence': speciesConfidence,
        'behaviorTag': behaviorTag.name,
        'behaviorConfidence': behaviorConfidence,
        'diseaseFlag': diseaseFlag.name,
        'diseaseConfidence': diseaseConfidence,
      };

  factory VideoFrameDetection.fromJson(Map<String, dynamic> j) => VideoFrameDetection(
        trackId: (j['trackId'] as num).toInt(),
        normalizedRect: NormalizedRect.fromJson(Map<String, dynamic>.from(j['normalizedRect'] as Map)),
        speciesId: j['speciesId'] as String,
        speciesNamePl: j['speciesNamePl'] as String,
        speciesConfidence: (j['speciesConfidence'] as num).toDouble(),
        behaviorTag: BehaviorTag.values.byName(j['behaviorTag'] as String),
        behaviorConfidence: (j['behaviorConfidence'] as num).toDouble(),
        diseaseFlag: DiseaseFlag.values.byName((j['diseaseFlag'] as String?) ?? 'none'),
        diseaseConfidence: ((j['diseaseConfidence'] as num?) ?? 0).toDouble(),
      );

  static String encodeList(List<VideoFrameDetection> list) => jsonEncode(list.map((e) => e.toJson()).toList());
  static List<VideoFrameDetection> decodeList(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    return (jsonDecode(raw) as List).map((e) => VideoFrameDetection.fromJson(Map<String, dynamic>.from(e as Map))).toList();
  }
}

class VideoEventLog {
  const VideoEventLog({
    required this.id,
    required this.aquariumId,
    required this.timestamp,
    required this.eventType,
    required this.severity,
    required this.titlePl,
    required this.summaryPl,
    required this.confidence,
    this.snapshotRef,
    this.detectionsJson,
    required this.isReviewed,
    this.diseaseFlag,
    this.diseaseStatus,
    this.speciesId,
  });

  final String id;
  final String aquariumId;
  final DateTime timestamp;
  final VideoEventType eventType;
  final Severity severity;
  final String titlePl;
  final String summaryPl;
  final double confidence;
  final String? snapshotRef;
  final String? detectionsJson;
  final bool isReviewed;
  final DiseaseFlag? diseaseFlag;
  final DiseaseStatus? diseaseStatus;
  final String? speciesId;

  List<VideoFrameDetection> get detections => VideoFrameDetection.decodeList(detectionsJson);

  VideoEventLog copyWith({bool? isReviewed, DiseaseStatus? diseaseStatus}) => VideoEventLog(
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
        isReviewed: isReviewed ?? this.isReviewed,
        diseaseFlag: diseaseFlag,
        diseaseStatus: diseaseStatus ?? this.diseaseStatus,
        speciesId: speciesId,
      );
}

class BehaviorSnapshot {
  const BehaviorSnapshot({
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
}

class ActionStep {
  const ActionStep({required this.id, required this.instructionPl, this.isDone = false});
  final String id;
  final String instructionPl;
  final bool isDone;

  ActionStep copyWith({bool? isDone}) => ActionStep(id: id, instructionPl: instructionPl, isDone: isDone ?? this.isDone);

  Map<String, dynamic> toJson() => {'id': id, 'instructionPl': instructionPl, 'isDone': isDone};
  factory ActionStep.fromJson(Map<String, dynamic> j) =>
      ActionStep(id: j['id'] as String, instructionPl: j['instructionPl'] as String, isDone: j['isDone'] as bool? ?? false);
}

class ContextQuestion {
  const ContextQuestion({required this.id, required this.questionPl, required this.options, this.answer});
  final String id;
  final String questionPl;
  final List<String> options;
  final String? answer;

  ContextQuestion withAnswer(String? a) => ContextQuestion(id: id, questionPl: questionPl, options: options, answer: a);

  Map<String, dynamic> toJson() => {'id': id, 'questionPl': questionPl, 'options': options, 'answer': answer};
  factory ContextQuestion.fromJson(Map<String, dynamic> j) => ContextQuestion(
        id: j['id'] as String,
        questionPl: j['questionPl'] as String,
        options: (j['options'] as List).cast<String>(),
        answer: j['answer'] as String?,
      );
}

class AdvisorRecommendation {
  const AdvisorRecommendation({
    required this.id,
    required this.aquariumId,
    required this.createdAt,
    required this.ruleKey,
    required this.titlePl,
    required this.severity,
    required this.correlatedTriggers,
    required this.rootCauseExplanationPl,
    required this.steps,
    required this.safetyWarningsPl,
    this.suggestedWaterChangePct,
    this.suggestedWaterChangeLiters,
    required this.followUpQuestions,
    required this.status,
  });

  final String id;
  final String aquariumId;
  final DateTime createdAt;

  /// Stable identifier of the advisor rule that produced this plan (dedup key).
  final String ruleKey;
  final String titlePl;
  final Severity severity;

  /// Human-readable correlated signals ("Dlaczego AI to sugeruje?").
  final List<String> correlatedTriggers;
  final String rootCauseExplanationPl;
  final List<ActionStep> steps;
  final List<String> safetyWarningsPl;
  final double? suggestedWaterChangePct;
  final double? suggestedWaterChangeLiters;
  final List<ContextQuestion> followUpQuestions;
  final RecommendationStatus status;

  double get progress => steps.isEmpty ? 0 : steps.where((s) => s.isDone).length / steps.length;

  AdvisorRecommendation copyWith({
    String? id,
    DateTime? createdAt,
    String? titlePl,
    Severity? severity,
    List<String>? correlatedTriggers,
    String? rootCauseExplanationPl,
    List<ActionStep>? steps,
    List<String>? safetyWarningsPl,
    double? suggestedWaterChangePct,
    double? suggestedWaterChangeLiters,
    List<ContextQuestion>? followUpQuestions,
    RecommendationStatus? status,
  }) =>
      AdvisorRecommendation(
        id: id ?? this.id,
        aquariumId: aquariumId,
        createdAt: createdAt ?? this.createdAt,
        ruleKey: ruleKey,
        titlePl: titlePl ?? this.titlePl,
        severity: severity ?? this.severity,
        correlatedTriggers: correlatedTriggers ?? this.correlatedTriggers,
        rootCauseExplanationPl: rootCauseExplanationPl ?? this.rootCauseExplanationPl,
        steps: steps ?? this.steps,
        safetyWarningsPl: safetyWarningsPl ?? this.safetyWarningsPl,
        suggestedWaterChangePct: suggestedWaterChangePct ?? this.suggestedWaterChangePct,
        suggestedWaterChangeLiters: suggestedWaterChangeLiters ?? this.suggestedWaterChangeLiters,
        followUpQuestions: followUpQuestions ?? this.followUpQuestions,
        status: status ?? this.status,
      );
}

class SensorDevice {
  const SensorDevice({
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
    this.mqttTopicPlaceholder,
    this.endpointUrl,
  });

  final String id;
  final String aquariumId;
  final String namePl;
  final SensorType sensorType;
  final ConnectionMode connectionMode;
  final SensorStatus status;
  final double? currentValue;
  final String unit;
  final int? batteryPct;
  final DateTime lastUpdatedAt;
  final DateTime? lastCalibratedAt;
  final DateTime? nextCalibrationDue;
  final String? mqttTopicPlaceholder;

  /// Phase 2 endpoint (RTSP / HTTP URL) for this device.
  final String? endpointUrl;

  bool get needsCalibrationSupport =>
      sensorType == SensorType.phProbe || sensorType == SensorType.tdsEc || sensorType == SensorType.temperature;

  SensorDevice copyWith({
    String? namePl,
    ConnectionMode? connectionMode,
    SensorStatus? status,
    double? currentValue,
    int? batteryPct,
    DateTime? lastUpdatedAt,
    DateTime? lastCalibratedAt,
    DateTime? nextCalibrationDue,
    String? mqttTopicPlaceholder,
    String? endpointUrl,
  }) =>
      SensorDevice(
        id: id,
        aquariumId: aquariumId,
        namePl: namePl ?? this.namePl,
        sensorType: sensorType,
        connectionMode: connectionMode ?? this.connectionMode,
        status: status ?? this.status,
        currentValue: currentValue ?? this.currentValue,
        unit: unit,
        batteryPct: batteryPct ?? this.batteryPct,
        lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
        lastCalibratedAt: lastCalibratedAt ?? this.lastCalibratedAt,
        nextCalibrationDue: nextCalibrationDue ?? this.nextCalibrationDue,
        mqttTopicPlaceholder: mqttTopicPlaceholder ?? this.mqttTopicPlaceholder,
        endpointUrl: endpointUrl ?? this.endpointUrl,
      );
}

class SensorTodoItem {
  const SensorTodoItem({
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

  final String id;
  final String aquariumId;
  final String titlePl;
  final String descriptionPl;
  final TodoCategory category;
  final TodoPriority priority;
  final bool isCompleted;
  final DateTime? dueDate;
  final String? linkedSensorId;
  final String? estimatedCostPln;
  final String? diyEsp32TipPl;

  SensorTodoItem copyWith({
    String? titlePl,
    String? descriptionPl,
    TodoCategory? category,
    TodoPriority? priority,
    bool? isCompleted,
    DateTime? dueDate,
  }) =>
      SensorTodoItem(
        id: id,
        aquariumId: aquariumId,
        titlePl: titlePl ?? this.titlePl,
        descriptionPl: descriptionPl ?? this.descriptionPl,
        category: category ?? this.category,
        priority: priority ?? this.priority,
        isCompleted: isCompleted ?? this.isCompleted,
        dueDate: dueDate ?? this.dueDate,
        linkedSensorId: linkedSensorId,
        estimatedCostPln: estimatedCostPln,
        diyEsp32TipPl: diyEsp32TipPl,
      );
}

class UserContextLog {
  const UserContextLog({
    required this.id,
    required this.aquariumId,
    required this.timestamp,
    required this.category,
    required this.titlePl,
    required this.detailsPl,
    this.metadataJson,
  });

  final String id;
  final String aquariumId;
  final DateTime timestamp;
  final ContextCategory category;
  final String titlePl;
  final String detailsPl;
  final String? metadataJson;

  Map<String, dynamic> get metadata =>
      metadataJson == null || metadataJson!.isEmpty ? const {} : Map<String, dynamic>.from(jsonDecode(metadataJson!) as Map);
}

class AlertNotification {
  const AlertNotification({
    required this.id,
    required this.aquariumId,
    required this.createdAt,
    required this.tier,
    required this.sourceModule,
    required this.titlePl,
    required this.messagePl,
    this.deepLinkRoute,
    required this.isRead,
    required this.isAcknowledged,
    this.snoozedUntil,
    this.dedupKey,
  });

  final String id;
  final String aquariumId;
  final DateTime createdAt;
  final Severity tier;
  final AlertSource sourceModule;
  final String titlePl;
  final String messagePl;
  final String? deepLinkRoute;
  final bool isRead;
  final bool isAcknowledged;
  final DateTime? snoozedUntil;
  final String? dedupKey;

  bool isSnoozed(DateTime now) => snoozedUntil != null && snoozedUntil!.isAfter(now);

  AlertNotification copyWith({bool? isRead, bool? isAcknowledged, DateTime? snoozedUntil}) => AlertNotification(
        id: id,
        aquariumId: aquariumId,
        createdAt: createdAt,
        tier: tier,
        sourceModule: sourceModule,
        titlePl: titlePl,
        messagePl: messagePl,
        deepLinkRoute: deepLinkRoute,
        isRead: isRead ?? this.isRead,
        isAcknowledged: isAcknowledged ?? this.isAcknowledged,
        snoozedUntil: snoozedUntil ?? this.snoozedUntil,
        dedupKey: dedupKey,
      );
  bool isActive(DateTime now) => !isAcknowledged && !isSnoozed(now);
}

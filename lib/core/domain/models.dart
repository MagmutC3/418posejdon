import 'dart:convert';

/// Strongly typed domain models for AquaSense AI.
/// All source identifiers are in English; user-facing labels are centralized in AppStrings (Polish).

enum TankType {
  freshwater,
  planted,
  biotope,
  marine,
  shrimp,
  quarantine,
}

enum CyclingStatus { cycling, mature, unstable }

enum PlantDensity { none, low, medium, heavy }

enum WaterSource { tap, roRemineralized, mixed }

enum CameraSourceMode { simulated, phoneCamera, localVideo, rtsp }

enum SpeciesCategory { fish, shrimp, snail, coral }

enum WaterType { freshwater, marine, brackish }

enum Temperament { peaceful, semiAggressive, aggressive, territorial }

enum SwimmingZone { top, middle, bottom, all }

enum CareDifficulty { easy, medium, hard }

enum DiscoverySource { manual, videoAutoDetected }

enum InhabitantHealthState { healthy, watch, sick, quarantined }

enum ReadingSource { sensor, manual, testStrip }

enum BehaviorTag {
  normalSwimming,
  surfaceGasping,
  flashing,
  lethargy,
  hiding,
  chasingAggression,
  schooling,
  feeding,
}

enum DiseaseFlag {
  none,
  ich,
  finRot,
  fungus,
  dropsy,
  velvet,
  cloudyEye,
  clampedFins,
}

enum VideoEventType {
  speciesDiscovered,
  diseaseSuspected,
  behaviorAnomaly,
  motionSpike,
  monitoringHeartbeat,
}

enum AlertSeverity { info, warning, critical }

enum RecommendationStatus { open, inProgress, resolved }

enum SensorType {
  temperature,
  phProbe,
  tdsEc,
  waterLevel,
  leakDetector,
  ipCamera,
  smartFeeder,
  heaterController,
  filterFlow,
}

enum SensorConnectionMode { simulated, mqtt, ble, wifiHttp, rtsp }

enum SensorStatus { online, offline, needsCalibration, lowBattery }

enum SensorTodoCategory {
  recommendedHardware,
  installation,
  calibration,
  maintenance,
  pairing,
}

enum TodoPriority { high, medium, low }

enum ContextCategory {
  waterChange,
  newInhabitant,
  feedingChange,
  medication,
  fertilization,
  equipmentChange,
  powerOutage,
  manualObservation,
  aiFollowupAnswer,
}

enum AlertTier { critical, warning, info }

enum AlertSourceModule {
  videoDisease,
  videoSpecies,
  behavior,
  water,
  sensor,
  video24x7,
  maintenance,
}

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
    this.closerMonitoringEnabled = false,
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
  final bool closerMonitoringEnabled;
  final DateTime createdAt;

  bool get isMarine => tankType == TankType.marine;

  Aquarium copyWith({
    String? id,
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
    bool? closerMonitoringEnabled,
    DateTime? createdAt,
  }) {
    return Aquarium(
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
    );
  }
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
  });

  final String id;
  final String polishName;
  final String scientificName;
  final SpeciesCategory category;
  final WaterType waterType;
  final double minTankLiters;
  final double tempMinC;
  final double tempMaxC;
  final double phMin;
  final double phMax;
  final double ghMin;
  final double ghMax;
  final Temperament temperament;
  final SwimmingZone swimmingZone;
  final int minSchoolSize;
  final double maxLengthCm;
  final double bioloadScore;
  final CareDifficulty careDifficulty;
  final String diet;
  final bool invertebrateSafe;
  final bool plantSafe;
  final String compatibilityNotesPl;

  bool get isInvertebrate =>
      category == SpeciesCategory.shrimp || category == SpeciesCategory.snail;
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
    this.fishNames = const [],
  });

  final String id;
  final String aquariumId;
  final String speciesId;
  final int quantity;

  /// Owner-given names of individual fish: index i names the i-th fish of
  /// this species in the tank. Empty string = unnamed. May be shorter than
  /// [quantity].
  final List<String> fishNames;

  /// Name of the [index]-th individual, or null if it has none.
  String? nameAt(int index) {
    if (index < 0 || index >= fishNames.length || index >= quantity) return null;
    final n = fishNames[index].trim();
    return n.isEmpty ? null : n;
  }
  final DateTime addedAt;
  final DiscoverySource discoverySource;
  final double? detectionConfidence;
  final InhabitantHealthState healthState;
  final String notes;

  TankInhabitant copyWith({
    String? id,
    String? aquariumId,
    String? speciesId,
    int? quantity,
    DateTime? addedAt,
    DiscoverySource? discoverySource,
    double? detectionConfidence,
    InhabitantHealthState? healthState,
    String? notes,
    List<String>? fishNames,
  }) {
    return TankInhabitant(
      id: id ?? this.id,
      aquariumId: aquariumId ?? this.aquariumId,
      speciesId: speciesId ?? this.speciesId,
      quantity: quantity ?? this.quantity,
      addedAt: addedAt ?? this.addedAt,
      discoverySource: discoverySource ?? this.discoverySource,
      detectionConfidence: detectionConfidence ?? this.detectionConfidence,
      healthState: healthState ?? this.healthState,
      notes: notes ?? this.notes,
      fishNames: fishNames ?? this.fishNames,
    );
  }
}

class WaterReading {
  const WaterReading({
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
    this.salinityPpt = 0.0,
    required this.dissolvedO2MgL,
    this.co2Ppm = 0.0,
  });

  final String id;
  final String aquariumId;
  final DateTime recordedAt;
  final ReadingSource source;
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

  WaterReading copyWith({
    String? id,
    String? aquariumId,
    DateTime? recordedAt,
    ReadingSource? source,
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
  }) {
    return WaterReading(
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
  }
}

class NormalizedRect {
  const NormalizedRect({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
  });

  final double left;
  final double top;
  final double width;
  final double height;

  Map<String, dynamic> toJson() => {
        'left': left,
        'top': top,
        'width': width,
        'height': height,
      };

  factory NormalizedRect.fromJson(Map<String, dynamic> json) => NormalizedRect(
        left: (json['left'] as num).toDouble(),
        top: (json['top'] as num).toDouble(),
        width: (json['width'] as num).toDouble(),
        height: (json['height'] as num).toDouble(),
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
    required this.diseaseFlag,
    required this.diseaseConfidence,
  });

  final String trackId;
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

  factory VideoFrameDetection.fromJson(Map<String, dynamic> json) =>
      VideoFrameDetection(
        trackId: json['trackId'] as String,
        normalizedRect: NormalizedRect.fromJson(
          json['normalizedRect'] as Map<String, dynamic>,
        ),
        speciesId: json['speciesId'] as String,
        speciesNamePl: json['speciesNamePl'] as String,
        speciesConfidence: (json['speciesConfidence'] as num).toDouble(),
        behaviorTag: BehaviorTag.values.byName(json['behaviorTag'] as String),
        behaviorConfidence: (json['behaviorConfidence'] as num).toDouble(),
        diseaseFlag: DiseaseFlag.values.byName(json['diseaseFlag'] as String),
        diseaseConfidence: (json['diseaseConfidence'] as num).toDouble(),
      );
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
    this.snapshotRef = '',
    this.detections = const [],
    this.isReviewed = false,
  });

  final String id;
  final String aquariumId;
  final DateTime timestamp;
  final VideoEventType eventType;
  final AlertSeverity severity;
  final String titlePl;
  final String summaryPl;
  final double confidence;
  final String snapshotRef;
  final List<VideoFrameDetection> detections;
  final bool isReviewed;

  String get detectionsJson =>
      jsonEncode(detections.map((d) => d.toJson()).toList());

  static List<VideoFrameDetection> parseDetections(String raw) {
    if (raw.isEmpty) return const [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => VideoFrameDetection.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return const [];
    }
  }

  VideoEventLog copyWith({
    bool? isReviewed,
    String? summaryPl,
  }) {
    return VideoEventLog(
      id: id,
      aquariumId: aquariumId,
      timestamp: timestamp,
      eventType: eventType,
      severity: severity,
      titlePl: titlePl,
      summaryPl: summaryPl ?? this.summaryPl,
      confidence: confidence,
      snapshotRef: snapshotRef,
      detections: detections,
      isReviewed: isReviewed ?? this.isReviewed,
    );
  }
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
  const ActionStep({
    required this.id,
    required this.instructionPl,
    this.isDone = false,
  });

  final String id;
  final String instructionPl;
  final bool isDone;

  ActionStep copyWith({bool? isDone}) => ActionStep(
        id: id,
        instructionPl: instructionPl,
        isDone: isDone ?? this.isDone,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'instructionPl': instructionPl,
        'isDone': isDone,
      };

  factory ActionStep.fromJson(Map<String, dynamic> json) => ActionStep(
        id: json['id'] as String,
        instructionPl: json['instructionPl'] as String,
        isDone: json['isDone'] as bool? ?? false,
      );
}

class ContextQuestion {
  const ContextQuestion({
    required this.id,
    required this.questionPl,
    required this.optionsPl,
    this.selectedOptionPl,
  });

  final String id;
  final String questionPl;
  final List<String> optionsPl;
  final String? selectedOptionPl;

  ContextQuestion copyWith({String? selectedOptionPl}) => ContextQuestion(
        id: id,
        questionPl: questionPl,
        optionsPl: optionsPl,
        selectedOptionPl: selectedOptionPl ?? this.selectedOptionPl,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'questionPl': questionPl,
        'optionsPl': optionsPl,
        'selectedOptionPl': selectedOptionPl,
      };

  factory ContextQuestion.fromJson(Map<String, dynamic> json) =>
      ContextQuestion(
        id: json['id'] as String,
        questionPl: json['questionPl'] as String,
        optionsPl: (json['optionsPl'] as List<dynamic>).cast<String>(),
        selectedOptionPl: json['selectedOptionPl'] as String?,
      );
}

class AdvisorRecommendation {
  const AdvisorRecommendation({
    required this.id,
    required this.aquariumId,
    required this.createdAt,
    required this.titlePl,
    required this.severity,
    required this.correlatedTriggers,
    required this.rootCauseExplanationPl,
    required this.steps,
    this.safetyWarningsPl = const [],
    this.suggestedWaterChangePct,
    this.suggestedWaterChangeLiters,
    this.followUpQuestions = const [],
    this.status = RecommendationStatus.open,
  });

  final String id;
  final String aquariumId;
  final DateTime createdAt;
  final String titlePl;
  final AlertSeverity severity;
  final List<String> correlatedTriggers;
  final String rootCauseExplanationPl;
  final List<ActionStep> steps;
  final List<String> safetyWarningsPl;
  final double? suggestedWaterChangePct;
  final double? suggestedWaterChangeLiters;
  final List<ContextQuestion> followUpQuestions;
  final RecommendationStatus status;

  AdvisorRecommendation copyWith({
    String? rootCauseExplanationPl,
    List<ActionStep>? steps,
    List<String>? safetyWarningsPl,
    List<ContextQuestion>? followUpQuestions,
    RecommendationStatus? status,
  }) {
    return AdvisorRecommendation(
      id: id,
      aquariumId: aquariumId,
      createdAt: createdAt,
      titlePl: titlePl,
      severity: severity,
      correlatedTriggers: correlatedTriggers,
      rootCauseExplanationPl:
          rootCauseExplanationPl ?? this.rootCauseExplanationPl,
      steps: steps ?? this.steps,
      safetyWarningsPl: safetyWarningsPl ?? this.safetyWarningsPl,
      suggestedWaterChangePct: suggestedWaterChangePct,
      suggestedWaterChangeLiters: suggestedWaterChangeLiters,
      followUpQuestions: followUpQuestions ?? this.followUpQuestions,
      status: status ?? this.status,
    );
  }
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
    this.mqttTopicPlaceholder = '',
  });

  final String id;
  final String aquariumId;
  final String namePl;
  final SensorType sensorType;
  final SensorConnectionMode connectionMode;
  final SensorStatus status;
  final double? currentValue;
  final String unit;
  final int? batteryPct;
  final DateTime lastUpdatedAt;
  final DateTime? lastCalibratedAt;
  final DateTime? nextCalibrationDue;
  final String mqttTopicPlaceholder;

  SensorDevice copyWith({
    SensorStatus? status,
    double? currentValue,
    int? batteryPct,
    DateTime? lastUpdatedAt,
    DateTime? lastCalibratedAt,
    DateTime? nextCalibrationDue,
    String? mqttTopicPlaceholder,
    SensorConnectionMode? connectionMode,
  }) {
    return SensorDevice(
      id: id,
      aquariumId: aquariumId,
      namePl: namePl,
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
    );
  }
}

class SensorTodoItem {
  const SensorTodoItem({
    required this.id,
    required this.aquariumId,
    required this.titlePl,
    required this.descriptionPl,
    required this.category,
    required this.priority,
    this.isCompleted = false,
    this.dueDate,
    this.linkedSensorId,
    this.estimatedCostPln,
    this.diyEsp32TipPl,
  });

  final String id;
  final String aquariumId;
  final String titlePl;
  final String descriptionPl;
  final SensorTodoCategory category;
  final TodoPriority priority;
  final bool isCompleted;
  final DateTime? dueDate;
  final String? linkedSensorId;
  final String? estimatedCostPln;
  final String? diyEsp32TipPl;

  SensorTodoItem copyWith({bool? isCompleted, DateTime? dueDate}) {
    return SensorTodoItem(
      id: id,
      aquariumId: aquariumId,
      titlePl: titlePl,
      descriptionPl: descriptionPl,
      category: category,
      priority: priority,
      isCompleted: isCompleted ?? this.isCompleted,
      dueDate: dueDate ?? this.dueDate,
      linkedSensorId: linkedSensorId,
      estimatedCostPln: estimatedCostPln,
      diyEsp32TipPl: diyEsp32TipPl,
    );
  }
}

class UserContextLog {
  const UserContextLog({
    required this.id,
    required this.aquariumId,
    required this.timestamp,
    required this.category,
    required this.titlePl,
    required this.detailsPl,
    this.metadataJson = '{}',
  });

  final String id;
  final String aquariumId;
  final DateTime timestamp;
  final ContextCategory category;
  final String titlePl;
  final String detailsPl;
  final String metadataJson;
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
    required this.deepLinkRoute,
    this.isRead = false,
    this.isAcknowledged = false,
    this.snoozedUntil,
  });

  final String id;
  final String aquariumId;
  final DateTime createdAt;
  final AlertTier tier;
  final AlertSourceModule sourceModule;
  final String titlePl;
  final String messagePl;
  final String deepLinkRoute;
  final bool isRead;
  final bool isAcknowledged;
  final DateTime? snoozedUntil;

  bool get isSnoozed =>
      snoozedUntil != null && snoozedUntil!.isAfter(DateTime.now());

  AlertNotification copyWith({
    bool? isRead,
    bool? isAcknowledged,
    DateTime? snoozedUntil,
  }) {
    return AlertNotification(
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
    );
  }
}

/// Clinical profile for each video-detectable fish disease (Polish UI).
class DiseaseProfile {
  const DiseaseProfile({
    required this.flag,
    required this.namePl,
    required this.symptomsPl,
    required this.contagiousnessPl,
    required this.quarantineAdvicePl,
    required this.treatmentOverviewPl,
  });

  final DiseaseFlag flag;
  final String namePl;
  final List<String> symptomsPl;
  final String contagiousnessPl;
  final String quarantineAdvicePl;
  final String treatmentOverviewPl;
}

/// Configuration for Phase 1 Prototype vs Phase 2 Production Backend (JWE + FCM + WebSocket + MQTT + Gemini LLM).
class AppBackendConfig {
  const AppBackendConfig({
    this.useProductionBackend = true,
    this.backendBaseUrl = 'http://127.0.0.1:8000',
    this.apiKey = '',
    this.mqttBrokerHost = 'mqtt://192.168.1.50:1883',
    this.jweAccessToken = '',
    this.jweRefreshToken = '',
    this.userEmail = '',
    this.userDisplayName = '',
    this.fcmDeviceToken = '',
  });

  final bool useProductionBackend;
  final String backendBaseUrl;
  final String apiKey;
  final String mqttBrokerHost;
  final String jweAccessToken;
  final String jweRefreshToken;
  final String userEmail;
  final String userDisplayName;
  final String fcmDeviceToken;

  bool get isAuthenticatedJwe => jweAccessToken.isNotEmpty;

  /// Prefers encrypted JWE access token over static legacy API key.
  String get effectiveAuthToken =>
      jweAccessToken.isNotEmpty ? jweAccessToken : apiKey;

  AppBackendConfig copyWith({
    bool? useProductionBackend,
    String? backendBaseUrl,
    String? apiKey,
    String? mqttBrokerHost,
    String? jweAccessToken,
    String? jweRefreshToken,
    String? userEmail,
    String? userDisplayName,
    String? fcmDeviceToken,
  }) {
    return AppBackendConfig(
      useProductionBackend: useProductionBackend ?? this.useProductionBackend,
      backendBaseUrl: backendBaseUrl ?? this.backendBaseUrl,
      apiKey: apiKey ?? this.apiKey,
      mqttBrokerHost: mqttBrokerHost ?? this.mqttBrokerHost,
      jweAccessToken: jweAccessToken ?? this.jweAccessToken,
      jweRefreshToken: jweRefreshToken ?? this.jweRefreshToken,
      userEmail: userEmail ?? this.userEmail,
      userDisplayName: userDisplayName ?? this.userDisplayName,
      fcmDeviceToken: fcmDeviceToken ?? this.fcmDeviceToken,
    );
  }
}

class NotificationPreferences {
  const NotificationPreferences({
    this.criticalEnabled = true,
    this.warningEnabled = true,
    this.infoEnabled = true,
    this.quietHoursEnabled = false,
    this.quietStartHour = 22,
    this.quietEndHour = 7,
    this.allowCriticalInQuietHours = true,
  });

  final bool criticalEnabled;
  final bool warningEnabled;
  final bool infoEnabled;
  final bool quietHoursEnabled;
  final int quietStartHour;
  final int quietEndHour;
  final bool allowCriticalInQuietHours;

  NotificationPreferences copyWith({
    bool? criticalEnabled,
    bool? warningEnabled,
    bool? infoEnabled,
    bool? quietHoursEnabled,
    int? quietStartHour,
    int? quietEndHour,
    bool? allowCriticalInQuietHours,
  }) {
    return NotificationPreferences(
      criticalEnabled: criticalEnabled ?? this.criticalEnabled,
      warningEnabled: warningEnabled ?? this.warningEnabled,
      infoEnabled: infoEnabled ?? this.infoEnabled,
      quietHoursEnabled: quietHoursEnabled ?? this.quietHoursEnabled,
      quietStartHour: quietStartHour ?? this.quietStartHour,
      quietEndHour: quietEndHour ?? this.quietEndHour,
      allowCriticalInQuietHours:
          allowCriticalInQuietHours ?? this.allowCriticalInQuietHours,
    );
  }
}

/// Story 4: Recurring routine maintenance reminder tailored to a specific aquarium.
enum CareReminderCategory {
  waterChange,
  waterTesting,
  filterMaintenance,
  fertilization,
  feedingCheck,
  custom,
}

class CareReminder {
  const CareReminder({
    required this.id,
    required this.aquariumId,
    required this.titlePl,
    required this.notesPl,
    required this.category,
    required this.intervalDays,
    required this.nextDueAt,
    this.lastCompletedAt,
    this.snoozedUntil,
    this.isEnabled = true,
    this.contextCheckHintPl = '',
  });

  final String id;
  final String aquariumId;
  final String titlePl;
  final String notesPl;
  final CareReminderCategory category;
  final int intervalDays;
  final DateTime nextDueAt;
  final DateTime? lastCompletedAt;
  final DateTime? snoozedUntil;
  final bool isEnabled;
  final String contextCheckHintPl;

  DateTime get effectiveDueAt =>
      (snoozedUntil != null && snoozedUntil!.isAfter(nextDueAt))
          ? snoozedUntil!
          : nextDueAt;

  bool get isMissed => isEnabled && effectiveDueAt.isBefore(DateTime.now());

  bool get isSnoozed =>
      snoozedUntil != null && snoozedUntil!.isAfter(DateTime.now());

  CareReminder copyWith({
    String? titlePl,
    String? notesPl,
    CareReminderCategory? category,
    int? intervalDays,
    DateTime? nextDueAt,
    DateTime? lastCompletedAt,
    DateTime? snoozedUntil,
    bool clearSnooze = false,
    bool? isEnabled,
    String? contextCheckHintPl,
  }) {
    return CareReminder(
      id: id,
      aquariumId: aquariumId,
      titlePl: titlePl ?? this.titlePl,
      notesPl: notesPl ?? this.notesPl,
      category: category ?? this.category,
      intervalDays: intervalDays ?? this.intervalDays,
      nextDueAt: nextDueAt ?? this.nextDueAt,
      lastCompletedAt: lastCompletedAt ?? this.lastCompletedAt,
      snoozedUntil: clearSnooze ? null : (snoozedUntil ?? this.snoozedUntil),
      isEnabled: isEnabled ?? this.isEnabled,
      contextCheckHintPl: contextCheckHintPl ?? this.contextCheckHintPl,
    );
  }
}

/// Story 6: Explicit distinction between device/monitoring outages and aquarium health issues.
class DeviceOutageItem {
  const DeviceOutageItem({
    required this.deviceId,
    required this.aquariumId,
    required this.aquariumName,
    required this.deviceNamePl,
    required this.lastReceivedAt,
    required this.reasonPl,
    this.isAcknowledged = false,
  });

  final String deviceId;
  final String aquariumId;
  final String aquariumName;
  final String deviceNamePl;
  final DateTime lastReceivedAt;
  final String reasonPl;
  final bool isAcknowledged;
}

/// Domain enumerations shared across all features.
///
/// Persisted by name (drift `textEnum`), so never rename values without a
/// database migration.
library;

enum TankType { freshwater, planted, biotope, marine, shrimp, quarantine }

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

enum HealthState { healthy, watch, sick, quarantined }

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

enum DiseaseFlag { none, ich, finRot, fungus, dropsy, velvet, cloudyEye, clampedFins }

enum VideoEventType {
  speciesDiscovered,
  diseaseSuspected,
  behaviorAnomaly,
  motionSpike,
  monitoringHeartbeat,
}

enum Severity { info, warning, critical }

/// Recovery tracking for disease events (Aktywna → W trakcie leczenia → Wyleczona).
enum DiseaseStatus { active, treating, cured }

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

enum ConnectionMode { simulated, mqtt, ble, wifiHttp, rtsp }

enum SensorStatus { online, offline, needsCalibration, lowBattery }

enum TodoCategory { recommendedHardware, installation, calibration, maintenance, pairing }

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

enum AlertSource { videoDisease, videoSpecies, behavior, water, sensor, video247, maintenance }

/// Measurable water parameters.
enum WaterParam { temp, ph, nh3, no2, no3, gh, kh, tds, salinity, o2, co2 }

/// Traffic-light status of a value against its safe range.
enum ParamStatus { ok, warning, critical, unknown }

enum Trend { up, down, flat }

/// Whether the app runs on local simulated adapters or a production backend.
enum DataMode { prototype, backend }

extension SeverityX on Severity {
  int get rank => index;
  Severity max(Severity other) => other.index > index ? other : this;
}

from __future__ import annotations

from datetime import datetime
from typing import Literal

from pydantic import BaseModel, Field

# Exact enum string values matching Dart enums in lib/core/domain/models.dart
BehaviorTag = Literal[
    "normalSwimming",
    "surfaceGasping",
    "flashing",
    "lethargy",
    "hiding",
    "chasingAggression",
    "schooling",
    "feeding",
]

DiseaseFlag = Literal[
    "none",
    "ich",
    "finRot",
    "fungus",
    "dropsy",
    "velvet",
    "cloudyEye",
    "clampedFins",
]

VideoEventType = Literal[
    "speciesDiscovered",
    "diseaseSuspected",
    "behaviorAnomaly",
    "motionSpike",
    "monitoringHeartbeat",
]

AlertSeverity = Literal["info", "warning", "critical"]

SensorType = Literal[
    "temperature",
    "phProbe",
    "tdsEc",
    "waterLevel",
    "leakDetector",
    "ipCamera",
    "smartFeeder",
    "heaterController",
    "filterFlow",
]


class NormalizedRect(BaseModel):
    left: float = Field(ge=0.0, le=1.0)
    top: float = Field(ge=0.0, le=1.0)
    width: float = Field(gt=0.0, le=1.0)
    height: float = Field(gt=0.0, le=1.0)


class VideoFrameDetection(BaseModel):
    trackId: str
    normalizedRect: NormalizedRect
    speciesId: str
    speciesNamePl: str
    speciesConfidence: float = Field(ge=0.0, le=1.0)
    behaviorTag: BehaviorTag
    behaviorConfidence: float = Field(ge=0.0, le=1.0)
    diseaseFlag: DiseaseFlag = "none"
    diseaseConfidence: float = Field(default=0.0, ge=0.0, le=1.0)


class VisionAnalyzeRequest(BaseModel):
    aquariumId: str
    capturedAt: datetime
    imageBase64: str
    knownSpeciesIds: list[str] = Field(default_factory=list)
    simulateScenario: Literal["none", "ich", "hypoxia", "auto_id"] = "none"


class VisionAnalyzeResponse(BaseModel):
    detections: list[VideoFrameDetection]
    autoDiscoveredSpeciesId: str | None = None
    autoDiscoveredSpeciesNamePl: str | None = None
    autoDiscoveredCount: int = 0
    engineName: str = "Backend Vision AI (FastAPI)"
    evidenceSummaryPl: str = ""
    uncertaintyNotePl: str = (
        "Obserwacja z kamery jest niepewnym wsparciem decyzji i nie zastępuje diagnozy weterynaryjnej. "
        "Posejdon nie przepisuje leków ani dawek na podstawie samego obrazu."
    )


class VideoEventLog(BaseModel):
    id: str
    aquariumId: str
    timestamp: datetime
    eventType: VideoEventType
    severity: AlertSeverity
    titlePl: str
    summaryPl: str
    confidence: float = Field(ge=0.0, le=1.0)
    snapshotRef: str = ""
    detections: list[VideoFrameDetection] = Field(default_factory=list)
    isReviewed: bool = False


class MqttSensorPayload(BaseModel):
    tankId: str
    sensorType: SensorType
    value: float
    unit: str
    recordedAt: datetime
    batteryPct: int | None = Field(default=None, ge=0, le=100)
    rssiDbm: int | None = None


class SensorStateResponse(BaseModel):
    tankId: str
    sensorType: SensorType
    value: float
    unit: str
    status: Literal["online", "offline", "needsCalibration", "lowBattery"] = "online"
    batteryPct: int | None = None
    rssiDbm: int | None = None
    recordedAt: datetime
    mqttTopic: str


class WaterReadingCreate(BaseModel):
    aquariumId: str
    recordedAt: datetime
    source: Literal["sensor", "manual", "testStrip"] = "sensor"
    tempC: float
    ph: float
    nh3MgL: float = 0.0
    no2MgL: float = 0.0
    no3MgL: float = 10.0
    ghDgh: float = 7.0
    khDkh: float = 4.0
    tdsPpm: float = 220.0
    salinityPpt: float = 0.0
    dissolvedO2MgL: float = 7.5
    co2Ppm: float = 0.0


class MonitoringStartRequest(BaseModel):
    rtspUrl: str | None = None
    streamUrl: str | None = None  # Accepts rtp://..., rtsp://..., udp://..., or .sdp
    intervalSeconds: int = Field(default=5, ge=1, le=60)
    knownSpeciesIds: list[str] = Field(default_factory=list)

    @property
    def effective_stream_url(self) -> str | None:
        return (self.streamUrl or self.rtspUrl or "").strip() or None


class MonitoringWorkerStatus(BaseModel):
    aquariumId: str
    isRunning: bool
    rtspUrl: str | None = None
    streamUrl: str | None = None
    intervalSeconds: int
    framesAnalyzed: int
    startedAt: datetime | None = None
    lastFrameAt: datetime | None = None
    mode: Literal["rtp_live", "rtsp_live", "simulated_worker"] = "simulated_worker"
    captureMode: Literal["ffmpeg_rtp_rtsp", "opencv_capture", "simulated_fallback"] = (
        "simulated_fallback"
    )
    lastCaptureError: str | None = None


class SnapshotResponse(BaseModel):
    aquariumId: str
    capturedAt: datetime | None = None
    captureMode: Literal["ffmpeg_rtp_rtsp", "opencv_capture", "simulated_fallback"]
    imageBase64: str = ""
    lastCaptureError: str | None = None


class HealthResponse(BaseModel):
    status: Literal["ok"] = "ok"
    appName: str
    version: str
    visionProvider: str
    mqttConnected: bool
    activeWorkers: int
    activeWebSockets: int
    fcmConfigured: bool = False
    jweAuthEnabled: bool = True
    llmConfigured: bool = False
    llmModel: str = "gemini-2.5-flash"


# ---------------------------------------------------------------------------
# JWE Authentication & Google FCM Remote Push Schemas
# ---------------------------------------------------------------------------


class RegisterRequest(BaseModel):
    email: str = Field(min_length=5, max_length=160)
    password: str = Field(min_length=8, max_length=128)
    displayName: str = Field(default="Akwarysta", min_length=1, max_length=80)


class LoginRequest(BaseModel):
    email: str = Field(min_length=5, max_length=160)
    password: str = Field(min_length=1, max_length=128)


class RefreshRequest(BaseModel):
    refreshToken: str = Field(min_length=20)


class UserProfileResponse(BaseModel):
    id: str
    email: str
    displayName: str
    createdAt: datetime


class AuthTokenResponse(BaseModel):
    tokenType: Literal["Bearer"] = "Bearer"
    tokenFormat: Literal["JWE"] = "JWE"
    algorithm: Literal["A256KW+A256GCM"] = "A256KW+A256GCM"
    accessToken: str
    refreshToken: str
    expiresInSeconds: int
    user: UserProfileResponse


class DeviceRegisterRequest(BaseModel):
    token: str = Field(min_length=10, max_length=512)
    platform: Literal["ios", "android", "web"] = "android"
    aquariumIds: list[str] = Field(default_factory=list)


class DeviceTokenRecord(BaseModel):
    token: str
    userId: str | None = None
    platform: Literal["ios", "android", "web"]
    aquariumIds: list[str] = Field(default_factory=list)
    updatedAt: datetime


class FcmTestPushRequest(BaseModel):
    aquariumId: str = "tank_planted_120"
    titlePl: str = "Testowe powiadomienie Push (Google FCM v1)"
    bodyPl: str = "Zdalne powiadomienia AquaSense AI działają poprawnie."
    severity: AlertSeverity = "critical"
    deepLinkRoute: str = "/dashboard"


class FcmDispatchReport(BaseModel):
    endpoint: str
    configured: bool
    dryRun: bool
    attempted: int
    sent: int
    failed: int
    errors: list[str] = Field(default_factory=list)
    samplePayload: dict | None = None


# ---------------------------------------------------------------------------
# Grounded LLM Assistant Schemas (Story 2: Maya & Story 3: Sam)
# ---------------------------------------------------------------------------


class SetupAssistantSpeciesRef(BaseModel):
    id: str
    polishName: str
    waterType: Literal["freshwater", "marine", "brackish"] = "freshwater"
    minTankLiters: float = 40.0


class SetupAssistantRequest(BaseModel):
    userDescriptionPl: str = Field(min_length=3, max_length=2000)
    availableSpecies: list[SetupAssistantSpeciesRef] = Field(default_factory=list)


class SetupCheckItem(BaseModel):
    titlePl: str
    whyItMattersPl: str
    isTankSpecific: bool = False


class SetupAssistantResponse(BaseModel):
    inferredNamePl: str
    inferredVolumeLiters: float
    volumeWasGuessed: bool = False
    inferredTankType: Literal[
        "freshwater", "planted", "biotope", "marine", "shrimp", "quarantine"
    ] = "freshwater"
    inferredWaterSource: Literal["tap", "roRemineralized", "mixed"] = "tap"
    matchedSpeciesIds: list[str] = Field(default_factory=list)
    importantUnknownsPl: list[str] = Field(default_factory=list)
    checksWithReasons: list[SetupCheckItem] = Field(default_factory=list)
    furtherResearchNotesPl: list[str] = Field(default_factory=list)
    honestDisclaimerPl: str
    providerUsed: str = "Lokalny parser regułowy (brak klucza LLM)"


class WaterReadingBrief(BaseModel):
    recordedAt: datetime
    source: Literal["sensor", "manual", "testStrip"] = "manual"
    tempC: float
    ph: float
    nh3MgL: float = 0.0
    no2MgL: float = 0.0
    no3MgL: float = 0.0
    ghDgh: float = 7.0
    khDkh: float = 4.0
    tdsPpm: float = 200.0
    salinityPpt: float = 0.0


class WaterExplainRequest(BaseModel):
    aquariumId: str
    tankName: str
    tankType: str
    volumeLiters: float
    speciesNamesPl: list[str] = Field(default_factory=list)
    recentReadings: list[WaterReadingBrief] = Field(default_factory=list)
    isStale: bool = False
    freshnessLabelPl: str = ""
    missingContextPl: list[str] = Field(default_factory=list)
    recentContextLogsPl: list[str] = Field(default_factory=list)
    userQuestionPl: str = ""


class WaterExplainResponse(BaseModel):
    summaryPl: str
    dataBasisUsedPl: list[str] = Field(default_factory=list)
    staleOrMissingContextPl: list[str] = Field(default_factory=list)
    cautiousNextStepsPl: list[str] = Field(default_factory=list)
    uncertaintyDisclaimerPl: str
    providerUsed: str = "Lokalny silnik regułowy (brak klucza LLM)"

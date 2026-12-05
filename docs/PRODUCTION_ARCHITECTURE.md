# AquaSense AI: Production Architecture (Phase 2)

This document is for the backend and integration team. It explains how the phone-only prototype (Phase 1) becomes a production system. In production, a server watches every aquarium 24/7 and the phone app only shows the results.

The app is built so that this switch does not touch screens or business logic. Every external dependency sits behind a **port** (an abstract interface). The UI only talks to ports, and Riverpod decides which implementation (adapter) is plugged in.

---

## 1. Ports and adapters

| Port (`lib/core/ports/`) | Phase 1 adapter (`adapters/prototype/`) | Phase 2 adapter (`adapters/remote_stubs/`) |
|---|---|---|
| `VisionInferenceEngine` | `SimulatedVisionEngine` (deterministic scene) | `RemoteVisionApiEngine` (HTTP, already functional) |
| `VideoSourceAdapter` | `SimulatedVideoSource`, `LocalCameraAdapter`, `LocalVideoFileAdapter` | `RtspVideoSourceStub` |
| `MonitoringStreamService` | `MonitoringController` (on-device sampling loop) | `WebSocketMonitoringService` (functional client) |
| `SensorTelemetryRepository` | `SimulatedSensorRepository` (drift + timers) | `MqttSensorRepositoryStub` |
| `NotificationService` | `LocalNotificationService` (flutter_local_notifications) | FCM / APNs adapter (to add) |

The adapters are chosen in `lib/core/di/providers.dart`:

```dart
final visionEngineProvider = Provider<VisionInferenceEngine>((ref) {
  final mode = ref.watch(dataModeProvider);           // Settings → "Tryb danych"
  final config = ref.watch(backendConfigProvider);    // Base URL + API key
  if (mode == DataMode.backend && config.isConfigured) return RemoteVisionApiEngine(config);
  return ref.watch(simulatedVisionEngineProvider);
});
```

If the backend URL is missing, the app falls back to the prototype adapters, so it always keeps working.

Domain engines are pure Dart and are covered by unit tests. They run on the phone in both phases:
- `ThresholdCalculator`
- `WaterSafetyAnalyzer`
- `StockingEngine`
- `HealthScoreEngine`
- `BehaviorDeviationDetector`
- `AdvisorEngine`

The same rules can be ported to the server if notifications must be produced there.

---

## 2. Target topology

```
 IP camera (RTSP) ──► Stream sampler ──► Detector (YOLO / RT-DETR) ──► Tracker (ByteTrack)
                                              │                              │
                                              ▼                              ▼
                                     Disease classifier            Behavior features
                                     (crop → CNN/ViT)              (speed, depth, flashing)
                                              │                              │
                                              └──────► Event engine ◄────────┘
                                                          │  (dedup, thresholds, VLM verification)
                                                          ▼
 ESP32 / Home Assistant ──MQTT──► Telemetry ingest ──► PostgreSQL/Timescale ──► Advisor rules
                                                          │
                                      ┌───────────────────┼───────────────────┐
                                      ▼                   ▼                   ▼
                                REST API (FastAPI)   WebSocket hub       FCM / APNs push
                                      │                   │                   │
                                      └────────── AquaSense AI mobile app ────┘
```

### Components
1. **Stream sampler**: one worker per camera. It reads the RTSP stream with ffmpeg/GStreamer and samples 1 frame every N seconds. N is set per tank and matches the app's "Interwał próbkowania".
2. **Detector**: a YOLOv8/YOLO11 or RT-DETR model fine-tuned on aquarium species. It outputs normalized boxes and a `species_id` from the app's species catalog (`lib/core/database/seed/species_catalog.dart`).
3. **Tracker**: ByteTrack assigns stable `track_id`s. These IDs drive the behavior metrics (surface time, hiding, flashing, aggression, school cohesion).
4. **Disease classifier**: a second-stage classifier on fish crops. It outputs `ich`, `finRot`, `fungus`, `dropsy`, `velvet`, `cloudyEye` or `clampedFins` with a confidence score.
5. **VLM verification (optional)**: a high-severity candidate (for example Ich ≥ 0.8) is double-checked by a vision-language model before a critical push is sent. This keeps false alarms down.
6. **Event engine**: turns raw detections into `VideoEventLog` rows. It removes duplicates using the same keys as the app (for example `disease:{tankId}:ich`, `behavior:{tankId}:gasping`, `species:{tankId}:{speciesId}`).
7. **Telemetry ingest**: an MQTT broker (Mosquitto/EMQX) plus a consumer that writes readings and updates sensor status (offline after more than 15 minutes without data).
8. **Advisor rules**: the same correlation rules as `AdvisorEngine`, run on each new event or reading.
9. **Push**: FCM (Android) and APNs (iOS). The payload carries the `deep_link` route.

---

## 3. REST API

Base URL: configured in **Ustawienia → Połączenie z backendem**. Auth: `Authorization: Bearer <API key>`.

### `POST /api/v1/vision/analyze`
On-demand analysis of a single frame. The app calls it for a snapshot scan, and in backend mode it also uses it for on-device monitoring frames.

Request (`VisionAnalyzeRequest`):
```json
{
  "tank_id": "aq_planted_120",
  "captured_at": "2026-12-05T10:15:00Z",
  "frame_base64": "<JPEG base64>",
  "species_hints": ["sp_neon", "sp_panda_cory"],
  "tasks": ["species", "disease", "behavior"]
}
```

Response (`VisionAnalyzeResponse`):
```json
{
  "model_version": "aquasense-det-2026.11",
  "detections": [
    {
      "trackId": 7,
      "normalizedRect": { "left": 0.42, "top": 0.31, "width": 0.08, "height": 0.04 },
      "speciesId": "sp_neon",
      "speciesNamePl": "Neon Innesa",
      "speciesConfidence": 0.94,
      "behaviorTag": "normalSwimming",
      "behaviorConfidence": 0.81,
      "diseaseFlag": "ich",
      "diseaseConfidence": 0.89
    }
  ]
}
```

Enum values are the Dart enum names in `lib/core/domain/enums.dart`:
- **`behaviorTag`**: normalSwimming, surfaceGasping, flashing, lethargy, hiding, chasingAggression, schooling, feeding
- **`diseaseFlag`**: none, ich, finRot, fungus, dropsy, velvet, cloudyEye, clampedFins

### Endpoints to add for full sync
| Method | Path | Purpose |
|---|---|---|
| GET/POST/PUT/DELETE | `/api/v1/tanks[/{id}]` | Aquarium CRUD (mirrors `Aquarium`) |
| GET/POST | `/api/v1/tanks/{id}/inhabitants` | Stocking (`TankInhabitant`) |
| GET | `/api/v1/tanks/{id}/readings?from=&to=` | Water history (`WaterReading`) |
| GET | `/api/v1/tanks/{id}/events?since=` | 24/7 event history (`VideoEventLog`) |
| GET/PATCH | `/api/v1/tanks/{id}/recommendations` | Advisor plans, step progress |
| POST | `/api/v1/tanks/{id}/context` | Journal entries and follow-up answers (`UserContextLog`) |
| POST | `/api/v1/devices/push-token` | Register the FCM/APNs token |

---

## 4. WebSocket: live 24/7 events

`wss://<host>/ws/tanks/{tankId}/monitoring?token=<API key>`

The server pushes one message per new event (`WebSocketMonitoringService`):
```json
{
  "type": "event",
  "data": {
    "id": "evt_01JF…",
    "tank_id": "aq_amazon_240",
    "timestamp": "2026-12-05T10:15:04Z",
    "event_type": "diseaseSuspected",
    "severity": "critical",
    "title_pl": "Podejrzenie ospy rybiej (Ich)",
    "summary_pl": "Białe kropki na płetwach u 2 ryb. Pewność 89%.",
    "confidence": 0.89,
    "snapshot_url": "https://cdn…/evt_01JF.jpg",
    "disease_flag": "ich",
    "species_id": null,
    "detections": [ /* same shape as the REST detections */ ]
  }
}
```
`event_type` is one of: speciesDiscovered, diseaseSuspected, behaviorAnomaly, motionSpike, monitoringHeartbeat. A `monitoringHeartbeat` sent every 60 s lets the app show that the worker is alive.

---

## 5. MQTT: sensors (ESP32 / Home Assistant)

Topic: `aquasense/{tankId}/sensors/{sensorType}`. `sensorType` is one of: temperature, phProbe, tdsEc, waterLevel, leakDetector, ipCamera, smartFeeder, heaterController, filterFlow.

Payload (`MqttSensorPayload`):
```json
{ "device_id": "esp32-salon-01", "value": 25.4, "unit": "°C", "ts": 1796465700, "battery": 87, "rssi": -61 }
```

Recommended ESP32 hardware is also listed in the in-app "To-Do sensorów":
- DS18B20 temperature probe
- An analog pH probe with an isolation board
- A TDS meter module
- Non-contact level sensors

All publish every 60 s with QoS 1. A sensor is marked `offline` after 15 minutes without a message, and the advisor's `sensor_offline` rule then fires.

---

## 6. Push notifications

| Tier | Android channel | Behavior |
|---|---|---|
| `critical` | `aquasense_critical` (max importance) | Ignores quiet hours when "Zawsze przepuszczaj alarmy krytyczne" is on |
| `warning` | `aquasense_warning` | Respects quiet hours |
| `info` | `aquasense_info` | Respects quiet hours, low importance |

FCM data payload: `{ "tank_id": "...", "route": "/obsada/doradca/<recId>" }`. The app switches to that tank and then navigates to the route, which is the same path a local notification tap takes (`openDeepLink`).

---

## 7. Migration checklist

1. Deploy the API, the WebSocket hub and the MQTT broker. Set the Base URL and API key in **Ustawienia → Połączenie z backendem**, and set **Tryb danych** to "Backend produkcyjny".
2. Add the RTSP URL for each tank in the same screen. The server workers take over the cameras; the app's "Kamera IP / RTSP" source then shows server events.
3. Swap these adapters:
   - `MqttSensorRepositoryStub` → a real `mqtt_client` implementation, or server-side ingest plus REST polling.
   - `LocalNotificationService` → FCM (keep the local service for foreground display).
4. Replace drift-only storage with a sync layer: the server is the source of truth and drift acts as the offline cache.
5. Keep the domain engines in shared tests so the phone and the server compute the same thresholds, scores and plans.

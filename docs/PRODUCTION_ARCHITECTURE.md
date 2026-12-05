# AquaSense AI — Phase 2 Production Architecture Blueprint

This document defines the exact API contracts, MQTT topics, WebSocket schemas, and edge/cloud AI pipeline required to upgrade **AquaSense AI** from **Phase 1 (Offline-First Prototype)** to **Phase 2 (24/7 Production IoT & RTSP Vision System)** with **zero UI or domain rewrites**.

---

## 1. Port & Adapter Swap Strategy

All external I/O in the Flutter application is strictly isolated behind interfaces in `lib/core/ports/` and wired via Riverpod DI in `lib/core/state/app_providers.dart`:

| Port Interface | Phase 1 Prototype Adapter | Phase 2 Production Adapter |
|---|---|---|
| `VideoSourceAdapter` | `LocalCameraAndVideoAdapter` (`camera`, `video_player`, simulated canvas fallback) | RTSP preview player (`media_kit` / HLS proxy from backend) |
| `VisionInferenceEngine` | `SimulatedVisionEngine` | `RemoteVisionApiEngine` (`POST /api/v1/vision/analyze`) |
| `MonitoringStreamService` | `LocalMonitoringStreamService` (foreground sampling loop) | `WebSocketMonitoringService` (`wss://<host>/ws/tanks/{tankId}/monitoring`) |
| `SensorTelemetryRepository` | `SimulatedSensorRepository` (Drift SQLite) | `MqttSensorRepositoryStub` (ESP32 / Home Assistant MQTT broker) |
| `NotificationService` | `LocalNotificationService` (`flutter_local_notifications`) | Firebase Cloud Messaging (FCM) + APNs critical alerts |

Users can switch between `Prototyp lokalny` and `Backend produkcyjny (Beta)` inside **Akwaria → Połączenie z backendem (Etap 2)**.

---

## 2. Recommended Phase 2 Server Pipeline (24/7 Headless Analysis)

Because mobile OSes (iOS/Android) suspend background camera capture, true headless 24/7 analysis runs on a local edge box (Raspberry Pi 5 / Jetson Orin Nano / Mini PC) or cloud worker:

```text
IP Camera (RTSP H.264)
  └─> FFmpeg / OpenCV Frame Sampler (1 fps normal, 5 fps on motion spike)
        ├─> Stage 1: Fine-tuned YOLO11 / RT-DETR (Fish Species Detection + Disease Spot Localization)
        ├─> Stage 2: ByteTrack Multi-Object Tracker (Track IDs, Swimming Zone, Flashing & Surface Gasping Kinematics)
        ├─> Stage 3: Vision LLM Verification (only triggered when disease confidence is 0.45–0.85 to eliminate false positives)
        └─> FastAPI Backend + TimescaleDB/PostgreSQL
              ├─> WebSocket Push -> Flutter App (`Wideo 24/7` & `Pulpit`)
              └─> FCM / APNs Push -> Critical Alerts (Ich, Hypoxia, NH3 Spike, Leak)
```

---

## 3. REST API Contract — Vision Frame Analysis

**Endpoint:** `POST /api/v1/vision/analyze`  
**Headers:**
```http
Content-Type: application/json
Authorization: Bearer <API_KEY>
```

**Request JSON:**
```json
{
  "aquariumId": "tank_planted_120",
  "capturedAt": "2026-12-04T18:30:00Z",
  "imageBase64": "<base64-encoded-jpeg>",
  "knownSpeciesIds": ["neon_innesa", "kirysek_panda", "bojownik_wspanialy"]
}
```

**Response JSON (`200 OK`):**
```json
{
  "detections": [
    {
      "trackId": "ID-01",
      "normalizedRect": { "left": 0.32, "top": 0.34, "width": 0.22, "height": 0.16 },
      "speciesId": "neon_innesa",
      "speciesNamePl": "Neon Innesa",
      "speciesConfidence": 0.94,
      "behaviorTag": "flashing",
      "behaviorConfidence": 0.87,
      "diseaseFlag": "ich",
      "diseaseConfidence": 0.89
    }
  ],
  "autoDiscoveredSpeciesId": "razbora_klinowa",
  "autoDiscoveredSpeciesNamePl": "Razbora Klinowa",
  "autoDiscoveredCount": 6
}
```

---

## 4. WebSocket Contract — 24/7 Continuous Event Stream

**Endpoint:** `wss://<host>/ws/tanks/{tankId}/monitoring`

**Server → Client Message (`VideoEventLog` JSON):**
```json
{
  "id": "evt_9821f",
  "aquariumId": "tank_planted_120",
  "timestamp": "2026-12-04T18:31:12Z",
  "eventType": "diseaseSuspected",
  "severity": "critical",
  "titlePl": "Wykryto objawy: Ospa rybia (Ich) • 89%",
  "summaryPl": "Białe punkciki na płetwie ogonowej i ocieranie się o korzeń.",
  "confidence": 0.89,
  "snapshotRef": "https://cdn.aquasense.local/snaps/evt_9821f.jpg",
  "detections": []
}
```

---

## 5. MQTT IoT Sensor Schema (ESP32 / ESPHome / Home Assistant)

**Topic Pattern:** `aquasense/{tankId}/sensors/{sensorType}`

Supported `{sensorType}` values match the Dart enum `SensorType`:
`temperature`, `phProbe`, `tdsEc`, `waterLevel`, `leakDetector`, `heaterController`, `filterFlow`, `smartFeeder`.

**Payload JSON:**
```json
{
  "tankId": "tank_planted_120",
  "sensorType": "temperature",
  "value": 24.3,
  "unit": "°C",
  "recordedAt": "2026-12-04T18:32:00Z",
  "batteryPct": 96,
  "rssiDbm": -58
}
```

---

## 6. Recommended Starter Hardware BOM (DIY & Off-the-Shelf)

- **24/7 Camera:** Tapo C110 / Reolink E1 (RTSP enabled) or ESP32-CAM in waterproof mount.
- **Temperature:** DS18B20 stainless-steel waterproof probe + ESP32-C3 (ESPHome MQTT).
- **pH Monitoring:** Gravity Analog pH Sensor Pro V2 + galvanic isolator + ESP32.
- **Water Level / ATO:** Non-contact capacitive sensor XKC-Y25-V mounted outside glass.
- **Leak Protection:** Zigbee Aqara Water Leak Sensor or ESP32 flood probe under aquarium cabinet.

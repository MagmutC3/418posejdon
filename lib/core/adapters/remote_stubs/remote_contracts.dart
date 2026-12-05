/// Typed Phase 2 wire contracts. Mirrors `docs/PRODUCTION_ARCHITECTURE.md`.
library;

import '../../domain/entities.dart';
import '../../domain/enums.dart';

class BackendNotConfiguredException implements Exception {
  const BackendNotConfiguredException(this.messagePl);
  final String messagePl;
  @override
  String toString() => 'BackendNotConfiguredException: $messagePl';
}

class BackendConfig {
  const BackendConfig({required this.baseUrl, required this.apiKey});
  final String baseUrl;
  final String apiKey;

  bool get isConfigured => baseUrl.trim().isNotEmpty;

  Uri http(String path) => Uri.parse('${baseUrl.replaceAll(RegExp(r'/+$'), '')}$path');

  Uri ws(String path) {
    final u = Uri.parse(baseUrl);
    return u.replace(scheme: u.scheme == 'https' ? 'wss' : 'ws', path: path);
  }

  Map<String, String> get headers => {
        'Content-Type': 'application/json',
        if (apiKey.isNotEmpty) 'Authorization': 'Bearer $apiKey',
      };
}

/// `POST /api/v1/vision/analyze` request body.
class VisionAnalyzeRequest {
  const VisionAnalyzeRequest({required this.tankId, required this.capturedAt, required this.frameBase64, this.speciesHints = const []});
  final String tankId;
  final DateTime capturedAt;
  final String frameBase64;
  final List<String> speciesHints;

  Map<String, dynamic> toJson() => {
        'tank_id': tankId,
        'captured_at': capturedAt.toUtc().toIso8601String(),
        'frame_base64': frameBase64,
        'species_hints': speciesHints,
        'tasks': ['species', 'disease', 'behavior'],
      };
}

/// `POST /api/v1/vision/analyze` response body.
class VisionAnalyzeResponse {
  const VisionAnalyzeResponse({required this.detections, required this.modelVersion});
  final List<VideoFrameDetection> detections;
  final String modelVersion;

  factory VisionAnalyzeResponse.fromJson(Map<String, dynamic> j) => VisionAnalyzeResponse(
        modelVersion: j['model_version'] as String? ?? 'unknown',
        detections: [
          for (final d in (j['detections'] as List? ?? const []))
            VideoFrameDetection.fromJson(Map<String, dynamic>.from(d as Map)),
        ],
      );
}

/// WebSocket 24/7 event: `wss://<host>/ws/tanks/{tankId}/monitoring`.
class MonitoringEventMessage {
  const MonitoringEventMessage(this.event);
  final VideoEventLog event;

  factory MonitoringEventMessage.fromJson(Map<String, dynamic> j) => MonitoringEventMessage(
        VideoEventLog(
          id: j['id'] as String,
          aquariumId: j['tank_id'] as String,
          timestamp: DateTime.parse(j['timestamp'] as String).toLocal(),
          eventType: VideoEventType.values.byName(j['event_type'] as String),
          severity: Severity.values.byName(j['severity'] as String),
          titlePl: j['title_pl'] as String,
          summaryPl: j['summary_pl'] as String? ?? '',
          confidence: (j['confidence'] as num?)?.toDouble() ?? 0,
          snapshotRef: j['snapshot_url'] as String?,
          detectionsJson: j['detections'] == null ? null : VideoFrameDetection.encodeList([
            for (final d in j['detections'] as List) VideoFrameDetection.fromJson(Map<String, dynamic>.from(d as Map)),
          ]),
          isReviewed: false,
          diseaseFlag: j['disease_flag'] == null ? null : DiseaseFlag.values.byName(j['disease_flag'] as String),
          speciesId: j['species_id'] as String?,
        ),
      );
}

/// MQTT payload on `aquasense/{tankId}/sensors/{sensorType}`.
class MqttSensorPayload {
  const MqttSensorPayload({
    required this.tankId,
    required this.sensorType,
    required this.deviceId,
    required this.value,
    required this.unit,
    required this.timestamp,
    this.batteryPct,
    this.rssi,
  });

  final String tankId;
  final SensorType sensorType;
  final String deviceId;
  final double value;
  final String unit;
  final DateTime timestamp;
  final int? batteryPct;
  final int? rssi;

  static String topicFor(String tankId, SensorType type) => 'aquasense/$tankId/sensors/${type.name}';

  factory MqttSensorPayload.fromJson(String topic, Map<String, dynamic> j) {
    final parts = topic.split('/');
    return MqttSensorPayload(
      tankId: parts.length > 1 ? parts[1] : j['tank_id'] as String,
      sensorType: SensorType.values.byName(parts.length > 3 ? parts[3] : j['sensor_type'] as String),
      deviceId: j['device_id'] as String,
      value: (j['value'] as num).toDouble(),
      unit: j['unit'] as String? ?? '',
      timestamp: DateTime.fromMillisecondsSinceEpoch((j['ts'] as num).toInt() * 1000),
      batteryPct: (j['battery'] as num?)?.toInt(),
      rssi: (j['rssi'] as num?)?.toInt(),
    );
  }
}

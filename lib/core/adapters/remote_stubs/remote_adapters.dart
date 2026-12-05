import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../domain/entities.dart';
import '../../domain/enums.dart';
import '../../ports/monitoring_stream_service.dart';
import '../../ports/sensor_telemetry_repository.dart';
import '../../ports/video_source_adapter.dart';
import '../../ports/vision_inference_engine.dart';
import 'remote_contracts.dart';

/// Phase 2: server-side vision (YOLO/RT-DETR + ByteTrack + VLM verification).
class RemoteVisionApiEngine implements VisionInferenceEngine {
  RemoteVisionApiEngine(this.config, {http.Client? client}) : _client = client ?? http.Client();
  final BackendConfig config;
  final http.Client _client;

  @override
  String get engineNamePl => 'Zdalne API wizyjne (Etap 2)';

  @override
  bool get isRemote => true;

  @override
  Future<List<VideoFrameDetection>> analyzeFrame(FrameInput input) async {
    if (!config.isConfigured) {
      throw const BackendNotConfiguredException('Podaj adres backendu w Ustawieniach → Połączenie z backendem.');
    }
    final bytes = input.imageBytes;
    if (bytes == null) {
      throw const BackendNotConfiguredException('To źródło wideo nie udostępnia klatek – wybierz kamerę telefonu lub zrób zdjęcie.');
    }
    final body = VisionAnalyzeRequest(
      tankId: input.aquariumId,
      capturedAt: input.timestamp,
      frameBase64: base64Encode(bytes),
    );
    final res = await _client
        .post(config.http('/api/v1/vision/analyze'), headers: config.headers, body: jsonEncode(body.toJson()))
        .timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) {
      throw http.ClientException('HTTP ${res.statusCode}: ${res.body}', res.request?.url);
    }
    return VisionAnalyzeResponse.fromJson(jsonDecode(res.body) as Map<String, dynamic>).detections;
  }
}

/// Phase 2: subscribes to the headless 24/7 RTSP worker.
class WebSocketMonitoringService implements MonitoringStreamService {
  WebSocketMonitoringService(this.config);
  final BackendConfig config;
  WebSocketChannel? _channel;
  final _controller = StreamController<VideoEventLog>.broadcast();

  @override
  bool get isBackendWorker => true;

  @override
  Stream<VideoEventLog> events(String aquariumId) => _controller.stream.where((e) => e.aquariumId == aquariumId);

  @override
  Future<void> connect(String aquariumId) async {
    if (!config.isConfigured) {
      throw const BackendNotConfiguredException('Brak adresu backendu – worker 24/7 nie jest skonfigurowany.');
    }
    await disconnect();
    final uri = config.ws('/ws/tanks/$aquariumId/monitoring').replace(
      queryParameters: config.apiKey.isEmpty ? null : {'token': config.apiKey},
    );
    final ch = WebSocketChannel.connect(uri);
    _channel = ch;
    ch.stream.listen(
      (msg) {
        final j = jsonDecode(msg as String) as Map<String, dynamic>;
        if (j['type'] == 'event') {
          _controller.add(MonitoringEventMessage.fromJson(Map<String, dynamic>.from(j['data'] as Map)).event);
        }
      },
      onError: _controller.addError,
    );
  }

  @override
  Future<void> disconnect() async {
    await _channel?.sink.close();
    _channel = null;
  }
}

/// Phase 2: MQTT ingestion from ESP32 / Home Assistant. The prototype ships
/// the typed contract only; plug in an MQTT client (e.g. `mqtt_client`) here.
class MqttSensorRepositoryStub implements SensorTelemetryRepository {
  MqttSensorRepositoryStub(this.config);
  final BackendConfig config;

  /// Converts an MQTT message into a partial water reading.
  static Map<WaterParam, double> toWaterValues(MqttSensorPayload p) => switch (p.sensorType) {
        SensorType.temperature => {WaterParam.temp: p.value},
        SensorType.phProbe => {WaterParam.ph: p.value},
        SensorType.tdsEc => {WaterParam.tds: p.value},
        _ => const {},
      };

  @override
  bool get isRunning => false;

  @override
  Future<void> start() async {
    throw const BackendNotConfiguredException(
      'Broker MQTT nie jest jeszcze podłączony. Tematy: aquasense/{tankId}/sensors/{sensorType}.',
    );
  }

  @override
  Future<void> stop() async {}

  @override
  Future<List<WaterReading>> tick() async => const [];
}

/// Phase 2: RTSP IP camera. Decoding RTSP on the phone is out of scope; the
/// 24/7 analysis runs on the backend worker which pulls the stream directly.
class RtspVideoSourceStub implements VideoSourceAdapter {
  RtspVideoSourceStub(this.rtspUrl);
  final String? rtspUrl;

  @override
  CameraSourceMode get mode => CameraSourceMode.rtsp;

  @override
  VideoSourceAvailability get availability => VideoSourceAvailability.notConfigured;

  @override
  Future<VideoSourceAvailability> initialize() async => VideoSourceAvailability.notConfigured;

  @override
  Future<Uint8List?> captureFrame() async => null;

  @override
  Future<void> dispose() async {}
}

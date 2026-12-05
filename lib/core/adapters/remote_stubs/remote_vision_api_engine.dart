import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../domain/models.dart';
import '../../ports/video_source_adapter.dart';
import '../../ports/vision_inference_engine.dart';
import '../prototype/simulated_vision_engine.dart';

/// Phase 2 Remote Vision Inference Adapter.
/// Sends base64-encoded video frames to `POST <backendBaseUrl>/api/v1/vision/analyze`
/// expecting `{"detections": [VideoFrameDetection, ...]}`.
/// Falls back cleanly to [fallbackEngine] when unconfigured or offline.
class RemoteVisionApiEngine implements VisionInferenceEngine {
  RemoteVisionApiEngine({
    required this.config,
    required this.fallbackEngine,
    http.Client? httpClient,
  }) : _client = httpClient ?? http.Client();

  final AppBackendConfig config;
  final SimulatedVisionEngine fallbackEngine;
  final http.Client _client;

  @override
  String get engineId => 'remote_vision_api_engine_v1';

  @override
  Future<VisionInferenceResult> analyzeFrame({
    required VideoFramePacket frame,
    required List<TankInhabitant> knownInhabitants,
    required Map<String, FishSpecies> speciesById,
  }) async {
    if (!config.useProductionBackend || config.backendBaseUrl.isEmpty) {
      return fallbackEngine.analyzeFrame(
        frame: frame,
        knownInhabitants: knownInhabitants,
        speciesById: speciesById,
      );
    }

    try {
      final uri = Uri.parse('${config.backendBaseUrl}/api/v1/vision/analyze');
      final response = await _client
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              if (config.effectiveAuthToken.isNotEmpty)
                'Authorization': 'Bearer ${config.effectiveAuthToken}',
            },
            body: jsonEncode({
              'aquariumId': frame.aquariumId,
              'capturedAt': frame.capturedAt.toIso8601String(),
              'imageBase64':
                  frame.jpegBytes == null ? '' : base64Encode(frame.jpegBytes!),
              'knownSpeciesIds':
                  knownInhabitants.map((e) => e.speciesId).toList(),
            }),
          )
          .timeout(const Duration(seconds: 6));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        final rawDetections = decoded['detections'] as List<dynamic>? ?? [];
        final detections = rawDetections
            .map((e) => VideoFrameDetection.fromJson(e as Map<String, dynamic>))
            .toList();

        return VisionInferenceResult(
          aquariumId: frame.aquariumId,
          analyzedAt: DateTime.now(),
          detections: detections,
          engineName: 'Backend Vision AI (REST)',
          autoDiscoveredSpeciesId: decoded['autoDiscoveredSpeciesId'] as String?,
          autoDiscoveredSpeciesNamePl:
              decoded['autoDiscoveredSpeciesNamePl'] as String?,
          autoDiscoveredCount: decoded['autoDiscoveredCount'] as int? ?? 0,
        );
      }
    } catch (_) {
      // Fall back gracefully so UI never breaks when backend is unreachable.
    }

    return fallbackEngine.analyzeFrame(
      frame: frame,
      knownInhabitants: knownInhabitants,
      speciesById: speciesById,
    );
  }
}

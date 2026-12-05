import '../domain/models.dart';
import 'video_source_adapter.dart';

/// Result returned by a VisionInferenceEngine for a single analyzed video frame.
class VisionInferenceResult {
  const VisionInferenceResult({
    required this.aquariumId,
    required this.analyzedAt,
    required this.detections,
    required this.engineName,
    this.autoDiscoveredSpeciesId,
    this.autoDiscoveredSpeciesNamePl,
    this.autoDiscoveredCount = 0,
  });

  final String aquariumId;
  final DateTime analyzedAt;
  final List<VideoFrameDetection> detections;
  final String engineName;
  final String? autoDiscoveredSpeciesId;
  final String? autoDiscoveredSpeciesNamePl;
  final int autoDiscoveredCount;
}

/// Abstract port for pluggable AI Vision Inference (Phase 1 Simulated vs Phase 2 Remote FastAPI/VLM).
abstract interface class VisionInferenceEngine {
  String get engineId;

  Future<VisionInferenceResult> analyzeFrame({
    required VideoFramePacket frame,
    required List<TankInhabitant> knownInhabitants,
    required Map<String, FishSpecies> speciesById,
  });
}

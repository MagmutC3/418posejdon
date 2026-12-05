import 'dart:typed_data';

import '../domain/entities.dart';
import '../domain/enums.dart';

/// A single frame submitted for AI analysis.
class FrameInput {
  const FrameInput({
    required this.aquariumId,
    required this.timestamp,
    required this.sceneTimeSec,
    required this.source,
    this.imageBytes,
  });

  final String aquariumId;
  final DateTime timestamp;

  /// Monotonic clock of the simulated scene (used by the prototype engine).
  final double sceneTimeSec;
  final CameraSourceMode source;

  /// Encoded JPEG/PNG frame. Required by remote engines, optional locally.
  final Uint8List? imageBytes;
}

/// Port: species / disease / behavior detector.
///
/// Phase 1: `SimulatedVisionEngine` (deterministic, offline).
/// Phase 2: `RemoteVisionApiEngine` → `POST /api/v1/vision/analyze`.
abstract interface class VisionInferenceEngine {
  /// Polish, user-facing engine name.
  String get engineNamePl;
  bool get isRemote;
  Future<List<VideoFrameDetection>> analyzeFrame(FrameInput input);
}

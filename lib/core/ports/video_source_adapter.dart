import 'dart:typed_data';

import '../domain/models.dart';

/// Represents a snapshot frame or source status provided by a video feed adapter.
class VideoFramePacket {
  const VideoFramePacket({
    required this.aquariumId,
    required this.capturedAt,
    required this.sourceMode,
    this.jpegBytes,
    this.frameIndex = 0,
  });

  final String aquariumId;
  final DateTime capturedAt;
  final CameraSourceMode sourceMode;
  final Uint8List? jpegBytes;
  final int frameIndex;
}

/// Abstract port for Phase 1 (simulated / local phone camera / local video file)
/// and Phase 2 (RTSP IP camera stream) video sources.
abstract interface class VideoSourceAdapter {
  CameraSourceMode get activeMode;

  Future<bool> checkAndRequestCameraPermission();

  /// Returns whether a real hardware camera is available on this device.
  Future<bool> hasHardwareCamera();

  /// Captures a frame packet from the current video source for AI inference.
  Future<VideoFramePacket> captureFrame({
    required String aquariumId,
    required int frameIndex,
  });

  Future<void> dispose();
}

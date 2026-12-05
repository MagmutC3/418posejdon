import 'dart:typed_data';

import '../domain/enums.dart';

enum VideoSourceAvailability { available, unavailable, permissionDenied, notConfigured, error }

/// Port: where frames come from (simulated canvas, phone camera, local file,
/// RTSP stream). The UI renders a preview appropriate to the concrete adapter
/// and falls back to the simulated canvas when a source is not available.
abstract interface class VideoSourceAdapter {
  CameraSourceMode get mode;
  VideoSourceAvailability get availability;

  /// Prepares the source. Never throws — reports problems via [availability].
  Future<VideoSourceAvailability> initialize();

  /// Captures the current frame as encoded image bytes, if supported.
  Future<Uint8List?> captureFrame();

  Future<void> dispose();
}

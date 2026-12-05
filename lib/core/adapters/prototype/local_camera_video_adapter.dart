import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../domain/models.dart';
import '../../ports/video_source_adapter.dart';

/// Phase 1 VideoSourceAdapter wrapping local phone camera, local video playback,
/// and graceful simulated canvas fallback when camera permission is denied or no camera exists.
class LocalCameraAndVideoAdapter implements VideoSourceAdapter {
  LocalCameraAndVideoAdapter({CameraSourceMode initialMode = CameraSourceMode.simulated})
      : _mode = initialMode;

  CameraSourceMode _mode;
  CameraController? _cameraController;

  @override
  CameraSourceMode get activeMode => _mode;

  CameraController? get cameraController => _cameraController;

  void setMode(CameraSourceMode mode) {
    _mode = mode;
  }

  @override
  Future<bool> checkAndRequestCameraPermission() async {
    if (kIsWeb ||
        defaultTargetPlatform == TargetPlatform.linux ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS) {
      return false;
    }
    try {
      final status = await Permission.camera.status;
      if (status.isGranted) return true;
      final req = await Permission.camera.request();
      return req.isGranted;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> hasHardwareCamera() async {
    if (kIsWeb ||
        defaultTargetPlatform == TargetPlatform.linux ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS) {
      return false;
    }
    try {
      final cameras = await availableCameras();
      return cameras.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  /// Attempts to initialize the device's back camera; returns null cleanly on failure or emulator.
  Future<CameraController?> tryInitializeCamera() async {
    try {
      final granted = await checkAndRequestCameraPermission();
      if (!granted) return null;
      final cameras = await availableCameras();
      if (cameras.isEmpty) return null;

      final selected = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      await _cameraController?.dispose();
      final controller = CameraController(
        selected,
        ResolutionPreset.medium,
        enableAudio: false,
      );
      await controller.initialize();
      _cameraController = controller;
      return controller;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<VideoFramePacket> captureFrame({
    required String aquariumId,
    required int frameIndex,
  }) async {
    Uint8List? bytes;
    if (_mode == CameraSourceMode.phoneCamera &&
        _cameraController != null &&
        _cameraController!.value.isInitialized &&
        !_cameraController!.value.isTakingPicture) {
      try {
        final xfile = await _cameraController!.takePicture();
        bytes = await xfile.readAsBytes();
      } catch (_) {
        bytes = null;
      }
    }

    return VideoFramePacket(
      aquariumId: aquariumId,
      capturedAt: DateTime.now(),
      sourceMode: _mode,
      jpegBytes: bytes,
      frameIndex: frameIndex,
    );
  }

  @override
  Future<void> dispose() async {
    await _cameraController?.dispose();
    _cameraController = null;
  }
}

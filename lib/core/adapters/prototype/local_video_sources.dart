import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

import '../../domain/enums.dart';
import '../../ports/video_source_adapter.dart';

/// Always-available animated simulated aquarium.
class SimulatedVideoSource implements VideoSourceAdapter {
  @override
  CameraSourceMode get mode => CameraSourceMode.simulated;
  @override
  VideoSourceAvailability get availability => VideoSourceAvailability.available;
  @override
  Future<VideoSourceAvailability> initialize() async => VideoSourceAvailability.available;
  @override
  Future<Uint8List?> captureFrame() async => null;
  @override
  Future<void> dispose() async {}
}

/// Live phone camera. Reports `unavailable` on emulators/simulators without a
/// camera and `permissionDenied` when the user refuses access, so the UI can
/// gracefully fall back to the simulated canvas.
class LocalCameraAdapter implements VideoSourceAdapter {
  CameraController? controller;
  VideoSourceAvailability _availability = VideoSourceAvailability.unavailable;

  @override
  CameraSourceMode get mode => CameraSourceMode.phoneCamera;
  @override
  VideoSourceAvailability get availability => _availability;

  @override
  Future<VideoSourceAvailability> initialize() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return _availability = VideoSourceAvailability.unavailable;
      final back = cameras.firstWhere((c) => c.lensDirection == CameraLensDirection.back, orElse: () => cameras.first);
      final c = CameraController(back, ResolutionPreset.medium, enableAudio: false);
      await c.initialize();
      controller = c;
      return _availability = VideoSourceAvailability.available;
    } on CameraException catch (e) {
      debugPrint('Camera error: ${e.code} ${e.description}');
      final denied = e.code.toLowerCase().contains('denied') || e.code.toLowerCase().contains('restricted');
      return _availability = denied ? VideoSourceAvailability.permissionDenied : VideoSourceAvailability.unavailable;
    } catch (e) {
      debugPrint('Camera unavailable: $e');
      return _availability = VideoSourceAvailability.unavailable;
    }
  }

  @override
  Future<Uint8List?> captureFrame() async {
    final c = controller;
    if (c == null || !c.value.isInitialized || c.value.isTakingPicture) return null;
    try {
      final file = await c.takePicture();
      return await file.readAsBytes();
    } catch (e) {
      debugPrint('Capture failed: $e');
      return null;
    }
  }

  @override
  Future<void> dispose() async {
    final c = controller;
    controller = null;
    await c?.dispose();
  }
}

/// Plays a user-picked local aquarium video in a loop.
class LocalVideoFileAdapter implements VideoSourceAdapter {
  LocalVideoFileAdapter(this.path);
  final String? path;
  VideoPlayerController? controller;
  VideoSourceAvailability _availability = VideoSourceAvailability.notConfigured;

  @override
  CameraSourceMode get mode => CameraSourceMode.localVideo;
  @override
  VideoSourceAvailability get availability => _availability;

  @override
  Future<VideoSourceAvailability> initialize() async {
    final p = path;
    if (p == null || p.isEmpty || !File(p).existsSync()) return _availability = VideoSourceAvailability.notConfigured;
    try {
      final c = VideoPlayerController.file(File(p));
      await c.initialize();
      await c.setLooping(true);
      await c.setVolume(0);
      await c.play();
      controller = c;
      return _availability = VideoSourceAvailability.available;
    } catch (e) {
      debugPrint('Video error: $e');
      return _availability = VideoSourceAvailability.error;
    }
  }

  @override
  Future<Uint8List?> captureFrame() async => null;

  @override
  Future<void> dispose() async {
    final c = controller;
    controller = null;
    await c?.dispose();
  }
}

/// Thin wrapper over image_picker for snapshot scans, test strips and videos.
class MediaPickerService {
  final ImagePicker _picker = ImagePicker();

  Future<String?> pickVideoPath() async {
    try {
      final f = await _picker.pickVideo(source: ImageSource.gallery);
      return f?.path;
    } catch (e) {
      debugPrint('pickVideo failed: $e');
      return null;
    }
  }

  Future<Uint8List?> pickImage({required bool fromCamera}) async {
    try {
      final f = await _picker.pickImage(source: fromCamera ? ImageSource.camera : ImageSource.gallery, maxWidth: 1280);
      return await f?.readAsBytes();
    } catch (e) {
      debugPrint('pickImage failed: $e');
      return null;
    }
  }
}

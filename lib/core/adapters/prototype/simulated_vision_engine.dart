import '../../domain/entities.dart';
import '../../ports/vision_inference_engine.dart';
import 'simulated_scene.dart';

/// Deterministic offline detector. It "sees" the simulated scene of the tank,
/// including demo scenarios (Ich, new species, surface gasping), regardless of
/// whether the preview shows the simulated canvas, phone camera or a file.
class SimulatedVisionEngine implements VisionInferenceEngine {
  final Map<String, SimulatedScene> _scenes = {};

  void updateScene(SimulatedScene scene) => _scenes[scene.aquariumId] = scene;
  SimulatedScene? sceneFor(String aquariumId) => _scenes[aquariumId];

  @override
  String get engineNamePl => 'Lokalny silnik symulacyjny';

  @override
  bool get isRemote => false;

  @override
  Future<List<VideoFrameDetection>> analyzeFrame(FrameInput input) async {
    final scene = _scenes[input.aquariumId];
    if (scene == null) return const [];
    return [for (final p in scene.posesAt(input.sceneTimeSec)) p.toDetection()];
  }
}

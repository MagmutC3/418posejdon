import '../domain/entities.dart';

/// Port: continuous 24/7 monitoring event stream.
///
/// Phase 1: `LocalMonitoringStreamService` re-publishes events produced by the
/// on-device analysis loop while the app is in the foreground.
/// Phase 2: `WebSocketMonitoringService` subscribes to
/// `wss://<host>/ws/tanks/{tankId}/monitoring` fed by a headless RTSP worker.
abstract interface class MonitoringStreamService {
  /// True when events come from a server-side worker that runs 24/7.
  bool get isBackendWorker;

  Stream<VideoEventLog> events(String aquariumId);
  Future<void> connect(String aquariumId);
  Future<void> disconnect();
}

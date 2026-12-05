import '../domain/models.dart';

class MonitoringStatus {
  const MonitoringStatus({
    required this.isRunning,
    required this.isRemoteBackendWorker,
    required this.samplingIntervalSeconds,
    required this.framesAnalyzed,
    required this.startedAt,
    required this.lastCheckAt,
    this.latestDetections = const [],
  });

  final bool isRunning;
  final bool isRemoteBackendWorker;
  final int samplingIntervalSeconds;
  final int framesAnalyzed;
  final DateTime? startedAt;
  final DateTime? lastCheckAt;
  final List<VideoFrameDetection> latestDetections;

  Duration get uptime =>
      startedAt == null ? Duration.zero : DateTime.now().difference(startedAt!);

  MonitoringStatus copyWith({
    bool? isRunning,
    bool? isRemoteBackendWorker,
    int? samplingIntervalSeconds,
    int? framesAnalyzed,
    DateTime? startedAt,
    DateTime? lastCheckAt,
    List<VideoFrameDetection>? latestDetections,
  }) {
    return MonitoringStatus(
      isRunning: isRunning ?? this.isRunning,
      isRemoteBackendWorker:
          isRemoteBackendWorker ?? this.isRemoteBackendWorker,
      samplingIntervalSeconds:
          samplingIntervalSeconds ?? this.samplingIntervalSeconds,
      framesAnalyzed: framesAnalyzed ?? this.framesAnalyzed,
      startedAt: startedAt ?? this.startedAt,
      lastCheckAt: lastCheckAt ?? this.lastCheckAt,
      latestDetections: latestDetections ?? this.latestDetections,
    );
  }
}

/// Abstract port for continuous 24/7 video monitoring stream (Phase 1 local loop vs Phase 2 WebSocket worker).
abstract interface class MonitoringStreamService {
  Stream<VideoEventLog> get eventStream;

  Future<void> startMonitoring({
    required String aquariumId,
    required int intervalSeconds,
  });

  Future<void> stopMonitoring();

  Future<void> dispose();
}

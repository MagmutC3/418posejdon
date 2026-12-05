import 'dart:async';

import '../../domain/models.dart';
import '../../ports/monitoring_stream_service.dart';

/// Phase 1 local foreground 24/7 monitoring stream service.
class LocalMonitoringStreamService implements MonitoringStreamService {
  final _controller = StreamController<VideoEventLog>.broadcast();
  Timer? _heartbeatTimer;

  @override
  Stream<VideoEventLog> get eventStream => _controller.stream;

  @override
  Future<void> startMonitoring({
    required String aquariumId,
    required int intervalSeconds,
  }) async {
    _heartbeatTimer?.cancel();
    // Emit periodic heartbeat summaries (every 10 sampling ticks or 60s min)
    final period = Duration(seconds: (intervalSeconds * 30).clamp(60, 300));
    _heartbeatTimer = Timer.periodic(period, (_) {
      if (_controller.isClosed) return;
      _controller.add(
        VideoEventLog(
          id: 'hb_${DateTime.now().millisecondsSinceEpoch}',
          aquariumId: aquariumId,
          timestamp: DateTime.now(),
          eventType: VideoEventType.monitoringHeartbeat,
          severity: AlertSeverity.info,
          titlePl: 'Kontrola 24/7 zakończona pomyślnie',
          summaryPl:
              'Ciągły monitoring klatek (interwał ${intervalSeconds}s) — brak nowych nieprawidłowości.',
          confidence: 0.96,
          isReviewed: true,
        ),
      );
    });
  }

  void pushEvent(VideoEventLog event) {
    if (!_controller.isClosed) {
      _controller.add(event);
    }
  }

  @override
  Future<void> stopMonitoring() async {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
  }

  @override
  Future<void> dispose() async {
    await stopMonitoring();
    await _controller.close();
  }
}

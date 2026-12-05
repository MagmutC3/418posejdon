import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../domain/models.dart';
import '../../ports/monitoring_stream_service.dart';

enum WsConnectionState { disconnected, connecting, connected, reconnecting }

typedef WebSocketChannelFactory = WebSocketChannel Function(Uri uri);

/// Live Phase 2 WebSocket 24/7 Monitoring Service.
/// Connects to `ws(s)://<host>/ws/tanks/{tankId}/monitoring?token=<JWE>` with
/// automatic ping/pong keepalive, exponential reconnect backoff, and REST worker control.
class WebSocketMonitoringService implements MonitoringStreamService {
  WebSocketMonitoringService({
    required this.config,
    WebSocketChannelFactory? channelFactory,
    http.Client? httpClient,
  })  : _channelFactory = channelFactory ?? WebSocketChannel.connect,
        _httpClient = httpClient ?? http.Client();

  final AppBackendConfig config;
  final WebSocketChannelFactory _channelFactory;
  final http.Client _httpClient;

  final _eventController = StreamController<VideoEventLog>.broadcast();
  final _statusController = StreamController<WsConnectionState>.broadcast();

  WebSocketChannel? _channel;
  StreamSubscription<dynamic>? _subscription;
  Timer? _pingTimer;
  Timer? _reconnectTimer;
  String? _activeAquariumId;
  int _reconnectAttempts = 0;
  bool _manuallyStopped = false;
  WsConnectionState _currentState = WsConnectionState.disconnected;

  @override
  Stream<VideoEventLog> get eventStream => _eventController.stream;

  Stream<WsConnectionState> get statusStream => _statusController.stream;

  WsConnectionState get currentState => _currentState;

  Uri buildSocketUri(String aquariumId) {
    final trimmed = config.backendBaseUrl.replaceAll(RegExp(r'/+$'), '');
    final wsBase = trimmed.startsWith('https://')
        ? trimmed.replaceFirst('https://', 'wss://')
        : trimmed.startsWith('http://')
            ? trimmed.replaceFirst('http://', 'ws://')
            : 'wss://$trimmed';

    final baseUri = Uri.parse('$wsBase/ws/tanks/$aquariumId/monitoring');
    final token = config.effectiveAuthToken;
    if (token.isEmpty) return baseUri;
    return baseUri.replace(
      queryParameters: {...baseUri.queryParameters, 'token': token},
    );
  }

  void _setState(WsConnectionState next) {
    _currentState = next;
    if (!_statusController.isClosed) {
      _statusController.add(next);
    }
  }

  @override
  Future<void> startMonitoring({
    required String aquariumId,
    required int intervalSeconds,
  }) async {
    _manuallyStopped = false;
    _activeAquariumId = aquariumId;
    _reconnectAttempts = 0;
    await _connectNow(aquariumId);
  }

  Future<void> _connectNow(String aquariumId) async {
    await _closeSocketOnly();
    if (_manuallyStopped || config.backendBaseUrl.isEmpty) {
      _setState(WsConnectionState.disconnected);
      return;
    }

    _setState(
      _reconnectAttempts == 0
          ? WsConnectionState.connecting
          : WsConnectionState.reconnecting,
    );

    try {
      final uri = buildSocketUri(aquariumId);
      final channel = _channelFactory(uri);
      _channel = channel;

      _subscription = channel.stream.listen(
        (raw) {
          if (_currentState != WsConnectionState.connected) {
            _reconnectAttempts = 0;
            _setState(WsConnectionState.connected);
          }
          _handleMessage(raw);
        },
        onError: (_) => _scheduleReconnect(),
        onDone: () => _scheduleReconnect(),
        cancelOnError: false,
      );

      // Mark connected once socket sink accepts initial ping
      _pingTimer?.cancel();
      _pingTimer = Timer.periodic(const Duration(seconds: 25), (_) {
        try {
          _channel?.sink.add('ping');
        } catch (_) {}
      });
      try {
        channel.sink.add('ping');
      } catch (_) {}
    } catch (_) {
      _scheduleReconnect();
    }
  }

  void _handleMessage(dynamic raw) {
    if (raw is! String) return;
    if (raw == 'pong' || raw.trim().isEmpty) return;

    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final rawDets = map['detections'] as List<dynamic>? ?? const [];
      final detections = rawDets
          .map((e) => VideoFrameDetection.fromJson(e as Map<String, dynamic>))
          .toList();

      final event = VideoEventLog(
        id: map['id'] as String,
        aquariumId: map['aquariumId'] as String,
        timestamp: DateTime.parse(map['timestamp'] as String),
        eventType: VideoEventType.values.byName(map['eventType'] as String),
        severity: AlertSeverity.values.byName(map['severity'] as String),
        titlePl: map['titlePl'] as String,
        summaryPl: map['summaryPl'] as String,
        confidence: (map['confidence'] as num).toDouble(),
        snapshotRef: map['snapshotRef'] as String? ?? '',
        detections: detections,
        isReviewed: map['isReviewed'] as bool? ?? false,
      );

      if (!_eventController.isClosed) {
        _eventController.add(event);
      }
    } catch (_) {
      // Ignore malformed frames cleanly without dropping the socket
    }
  }

  void _scheduleReconnect() {
    if (_manuallyStopped || _activeAquariumId == null) {
      _setState(WsConnectionState.disconnected);
      return;
    }
    _pingTimer?.cancel();
    _reconnectTimer?.cancel();
    _reconnectAttempts++;
    final backoffSeconds = (2 * _reconnectAttempts).clamp(2, 30);
    _setState(WsConnectionState.reconnecting);
    _reconnectTimer = Timer(Duration(seconds: backoffSeconds), () {
      if (!_manuallyStopped && _activeAquariumId != null) {
        _connectNow(_activeAquariumId!);
      }
    });
  }

  /// Starts the headless 24/7 RTSP worker on the FastAPI backend for [aquariumId].
  Future<bool> startServerWorker({
    required String aquariumId,
    String? rtspUrl,
    required int intervalSeconds,
    List<String> knownSpeciesIds = const [],
  }) async {
    try {
      final base = config.backendBaseUrl.replaceAll(RegExp(r'/+$'), '');
      final resp = await _httpClient
          .post(
            Uri.parse('$base/api/v1/tanks/$aquariumId/monitoring/start'),
            headers: {
              'Content-Type': 'application/json',
              if (config.effectiveAuthToken.isNotEmpty)
                'Authorization': 'Bearer ${config.effectiveAuthToken}',
            },
            body: jsonEncode({
              'rtspUrl': rtspUrl,
              'streamUrl': rtspUrl,
              'intervalSeconds': intervalSeconds,
              'knownSpeciesIds': knownSpeciesIds,
            }),
          )
          .timeout(const Duration(seconds: 6));
      return resp.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  /// Stops the headless 24/7 RTSP worker on the FastAPI backend.
  Future<bool> stopServerWorker(String aquariumId) async {
    try {
      final base = config.backendBaseUrl.replaceAll(RegExp(r'/+$'), '');
      final resp = await _httpClient
          .post(
            Uri.parse('$base/api/v1/tanks/$aquariumId/monitoring/stop'),
            headers: {
              if (config.effectiveAuthToken.isNotEmpty)
                'Authorization': 'Bearer ${config.effectiveAuthToken}',
            },
          )
          .timeout(const Duration(seconds: 6));
      return resp.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  Future<void> _closeSocketOnly() async {
    _pingTimer?.cancel();
    _pingTimer = null;
    await _subscription?.cancel();
    _subscription = null;
    try {
      await _channel?.sink.close();
    } catch (_) {}
    _channel = null;
  }

  @override
  Future<void> stopMonitoring() async {
    _manuallyStopped = true;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    await _closeSocketOnly();
    _setState(WsConnectionState.disconnected);
  }

  @override
  Future<void> dispose() async {
    await stopMonitoring();
    await _eventController.close();
    await _statusController.close();
  }
}

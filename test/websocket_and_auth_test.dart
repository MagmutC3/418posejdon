import 'dart:async';
import 'dart:convert';

import 'package:aquasense_ai/core/adapters/remote_stubs/backend_auth_and_push_client.dart';
import 'package:aquasense_ai/core/adapters/remote_stubs/firebase_push_service.dart';
import 'package:aquasense_ai/core/adapters/remote_stubs/websocket_monitoring_service.dart';
import 'package:aquasense_ai/core/domain/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mocktail/mocktail.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class _FakeWebSocketSink implements WebSocketSink {
  final List<dynamic> sent = [];
  final _doneCompleter = Completer<void>();

  @override
  void add(dynamic data) => sent.add(data);

  @override
  void addError(Object error, [StackTrace? stackTrace]) {}

  @override
  Future<dynamic> addStream(Stream<dynamic> stream) async {}

  @override
  Future<void> close([int? closeCode, String? closeReason]) async {
    if (!_doneCompleter.isCompleted) _doneCompleter.complete();
  }

  @override
  Future<void> get done => _doneCompleter.future;
}

class _FakeWebSocketChannel extends Mock implements WebSocketChannel {
  _FakeWebSocketChannel(this._incomingController);

  final StreamController<dynamic> _incomingController;
  final _fakeSink = _FakeWebSocketSink();

  @override
  Stream<dynamic> get stream => _incomingController.stream;

  @override
  WebSocketSink get sink => _fakeSink;
}

void main() {
  group('WebSocketMonitoringService (Live Flutter WS Client)', () {
    test(
      'builds authenticated wss URI with JWE token and parses live VideoEventLog messages',
      () async {
        final incoming = StreamController<dynamic>.broadcast();
        Uri? connectedUri;

        final service = WebSocketMonitoringService(
          config: const AppBackendConfig(
            useProductionBackend: true,
            backendBaseUrl: 'https://aqua.example.com',
            jweAccessToken: 'hdr.ek.iv.ct.tag',
          ),
          channelFactory: (uri) {
            connectedUri = uri;
            return _FakeWebSocketChannel(incoming);
          },
        );

        final receivedEvents = <VideoEventLog>[];
        final states = <WsConnectionState>[];
        final evSub = service.eventStream.listen(receivedEvents.add);
        final stSub = service.statusStream.listen(states.add);

        await service.startMonitoring(
          aquariumId: 'tank_planted_120',
          intervalSeconds: 5,
        );

        expect(
          connectedUri.toString(),
          'wss://aqua.example.com/ws/tanks/tank_planted_120/monitoring?token=hdr.ek.iv.ct.tag',
        );

        incoming.add('pong');
        incoming.add(
          jsonEncode({
            'id': 'evt_ws_1',
            'aquariumId': 'tank_planted_120',
            'timestamp': '2026-12-04T19:00:00Z',
            'eventType': 'diseaseSuspected',
            'severity': 'critical',
            'titlePl': 'Wykryto ospę rybią (Ich)',
            'summaryPl': 'Zdarzenie przesłane na żywo przez WebSocket.',
            'confidence': 0.91,
            'snapshotRef': '',
            'detections': [],
            'isReviewed': false,
          }),
        );

        await Future<void>.delayed(const Duration(milliseconds: 50));

        expect(states, contains(WsConnectionState.connected));
        expect(receivedEvents, hasLength(1));
        expect(receivedEvents.first.id, 'evt_ws_1');
        expect(receivedEvents.first.severity, AlertSeverity.critical);

        await evSub.cancel();
        await stSub.cancel();
        await service.dispose();
        await incoming.close();
      },
    );
  });

  group('BackendAuthAndPushClient (JWE + Google FCM v1)', () {
    test('authenticates with JWE and registers/tests Google FCM v1 push',
        () async {
      final mockHttp = MockClient((request) async {
        if (request.url.path == '/api/v1/auth/login') {
          return http.Response(
            jsonEncode({
              'tokenType': 'Bearer',
              'tokenFormat': 'JWE',
              'algorithm': 'A256KW+A256GCM',
              'accessToken': 'a.b.c.d.e',
              'refreshToken': 'r1.r2.r3.r4.r5',
              'expiresInSeconds': 3600,
              'user': {
                'id': 'usr_1',
                'email': 'test@aquasense.pl',
                'displayName': 'Marek',
                'createdAt': '2026-12-04T18:00:00Z',
              },
            }),
            200,
          );
        }
        if (request.url.path == '/api/v1/devices/register') {
          expect(request.headers['Authorization'], 'Bearer a.b.c.d.e');
          return http.Response(
            jsonEncode({
              'token': 'fcm_ios_token_123456',
              'platform': 'ios',
              'aquariumIds': ['tank_planted_120'],
              'updatedAt': '2026-12-04T18:01:00Z',
            }),
            200,
          );
        }
        if (request.url.path == '/api/v1/devices/test-push') {
          return http.Response(
            jsonEncode({
              'endpoint':
                  'https://fcm.googleapis.com/v1/projects/aquasense/messages:send',
              'configured': true,
              'dryRun': false,
              'attempted': 1,
              'sent': 1,
              'failed': 0,
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final client = BackendAuthAndPushClient(
        config: const AppBackendConfig(
          useProductionBackend: true,
          backendBaseUrl: 'https://aqua.example.com',
          jweAccessToken: 'a.b.c.d.e',
        ),
        httpClient: mockHttp,
      );

      final auth = await client.login(
        email: 'test@aquasense.pl',
        password: 'Password123!',
      );
      expect(auth.accessToken.split('.'), hasLength(5));
      expect(auth.algorithm, 'A256KW+A256GCM');

      final regOk = await client.registerFcmDeviceToken(
        deviceToken: 'fcm_ios_token_123456',
        aquariumIds: ['tank_planted_120'],
      );
      expect(regOk, isTrue);

      final pushReport =
          await client.sendTestFcmPush(aquariumId: 'tank_planted_120');
      expect(pushReport.configured, isTrue);
      expect(pushReport.sent, 1);
    });
  });

  group('FirebasePushService (Native Firebase SDK)', () {
    test('maps incoming Google FCM v1 data payload into AlertNotification', () {
      final alert = FirebasePushService.parseRawFcmDataToAlert(
        title: 'Alarm NH3 (FCM)',
        body: 'Wykryto skok amoniaku 1.2 mg/L',
        data: const {
          'aquariumId': 'tank_planted_120',
          'eventId': 'evt_999',
          'severity': 'critical',
          'deepLinkRoute': '/advisor',
        },
      );

      expect(alert.id, 'fcm_evt_999');
      expect(alert.aquariumId, 'tank_planted_120');
      expect(alert.tier, AlertTier.critical);
      expect(alert.deepLinkRoute, '/advisor');
      expect(alert.sourceModule, AlertSourceModule.videoDisease);
    });
  });
}

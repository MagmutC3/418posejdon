import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../domain/models.dart';

class JweAuthResult {
  const JweAuthResult({
    required this.accessToken,
    required this.refreshToken,
    required this.userEmail,
    required this.userDisplayName,
    required this.algorithm,
  });

  final String accessToken;
  final String refreshToken;
  final String userEmail;
  final String userDisplayName;
  final String algorithm;
}

class FcmPushTestResult {
  const FcmPushTestResult({
    required this.endpoint,
    required this.configured,
    required this.dryRun,
    required this.sent,
    required this.failed,
    this.summaryPl = '',
  });

  final String endpoint;
  final bool configured;
  final bool dryRun;
  final int sent;
  final int failed;
  final String summaryPl;
}

/// Phase 2 HTTP client for RFC 7516 JWE user authentication, Google FCM v1 device registration,
/// and water parameter synchronization with the FastAPI backend.
class BackendAuthAndPushClient {
  BackendAuthAndPushClient({
    required this.config,
    http.Client? httpClient,
  }) : _client = httpClient ?? http.Client();

  final AppBackendConfig config;
  final http.Client _client;

  String get _base => config.backendBaseUrl.replaceAll(RegExp(r'/+$'), '');

  Map<String, String> _headers({bool includeAuth = true}) => {
        'Content-Type': 'application/json',
        if (includeAuth && config.effectiveAuthToken.isNotEmpty)
          'Authorization': 'Bearer ${config.effectiveAuthToken}',
      };

  Future<JweAuthResult> register({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final resp = await _client
        .post(
          Uri.parse('$_base/api/v1/auth/register'),
          headers: _headers(includeAuth: false),
          body: jsonEncode({
            'email': email.trim(),
            'password': password,
            'displayName': displayName.trim(),
          }),
        )
        .timeout(const Duration(seconds: 8));

    if (resp.statusCode != 201 && resp.statusCode != 200) {
      throw Exception(_extractError(resp.body, 'Błąd rejestracji (${resp.statusCode})'));
    }
    return _parseAuthResponse(resp.body);
  }

  Future<JweAuthResult> login({
    required String email,
    required String password,
  }) async {
    final resp = await _client
        .post(
          Uri.parse('$_base/api/v1/auth/login'),
          headers: _headers(includeAuth: false),
          body: jsonEncode({
            'email': email.trim(),
            'password': password,
          }),
        )
        .timeout(const Duration(seconds: 8));

    if (resp.statusCode != 200) {
      throw Exception(_extractError(resp.body, 'Błąd logowania (${resp.statusCode})'));
    }
    return _parseAuthResponse(resp.body);
  }

  Future<JweAuthResult> refreshToken(String refreshJwe) async {
    final resp = await _client
        .post(
          Uri.parse('$_base/api/v1/auth/refresh'),
          headers: _headers(includeAuth: false),
          body: jsonEncode({'refreshToken': refreshJwe}),
        )
        .timeout(const Duration(seconds: 8));

    if (resp.statusCode != 200) {
      throw Exception(_extractError(resp.body, 'Błąd odświeżania tokena JWE'));
    }
    return _parseAuthResponse(resp.body);
  }

  Future<bool> registerFcmDeviceToken({
    required String deviceToken,
    required List<String> aquariumIds,
  }) async {
    final platform = switch (defaultTargetPlatform) {
      TargetPlatform.iOS => 'ios',
      TargetPlatform.android => 'android',
      _ => 'web',
    };
    final resp = await _client
        .post(
          Uri.parse('$_base/api/v1/devices/register'),
          headers: _headers(),
          body: jsonEncode({
            'token': deviceToken,
            'platform': platform,
            'aquariumIds': aquariumIds,
          }),
        )
        .timeout(const Duration(seconds: 8));
    return resp.statusCode == 200;
  }

  Future<FcmPushTestResult> sendTestFcmPush({
    required String aquariumId,
  }) async {
    final resp = await _client
        .post(
          Uri.parse('$_base/api/v1/devices/test-push'),
          headers: _headers(),
          body: jsonEncode({
            'aquariumId': aquariumId,
            'titlePl': 'Testowy Push Google FCM v1 — AquaSense AI',
            'bodyPl': 'Zdalne powiadomienia alarmowe działają poprawnie.',
            'severity': 'critical',
            'deepLinkRoute': '/advisor',
          }),
        )
        .timeout(const Duration(seconds: 10));

    if (resp.statusCode != 200) {
      throw Exception(_extractError(resp.body, 'Błąd wysyłki testu FCM (${resp.statusCode})'));
    }

    final map = jsonDecode(resp.body) as Map<String, dynamic>;
    final configured = map['configured'] as bool? ?? false;
    final dryRun = map['dryRun'] as bool? ?? true;
    final sent = map['sent'] as int? ?? 0;
    final failed = map['failed'] as int? ?? 0;
    final endpoint = map['endpoint'] as String? ?? '';

    final summary = dryRun
        ? 'Tryb Dry-Run (brak pliku konta serwisowego Google na serwerze): zbudowano poprawny ładunek FCM HTTP v1 dla $endpoint.'
        : 'Wysłano przez Google FCM HTTP v1! Dostarczono: $sent, błędy: $failed.';

    return FcmPushTestResult(
      endpoint: endpoint,
      configured: configured,
      dryRun: dryRun,
      sent: sent,
      failed: failed,
      summaryPl: summary,
    );
  }

  Future<void> syncWaterReading(WaterReading reading) async {
    if (!config.useProductionBackend || _base.isEmpty) return;
    try {
      await _client
          .post(
            Uri.parse('$_base/api/v1/tanks/${reading.aquariumId}/water'),
            headers: _headers(),
            body: jsonEncode({
              'aquariumId': reading.aquariumId,
              'recordedAt': reading.recordedAt.toUtc().toIso8601String(),
              'source': reading.source.name,
              'tempC': reading.tempC,
              'ph': reading.ph,
              'nh3MgL': reading.nh3MgL,
              'no2MgL': reading.no2MgL,
              'no3MgL': reading.no3MgL,
              'ghDgh': reading.ghDgh,
              'khDkh': reading.khDkh,
              'tdsPpm': reading.tdsPpm,
              'salinityPpt': reading.salinityPpt,
              'dissolvedO2MgL': reading.dissolvedO2MgL,
              'co2Ppm': reading.co2Ppm,
            }),
          )
          .timeout(const Duration(seconds: 5));
    } catch (_) {
      // Offline-first: local SQLite already saved the reading
    }
  }

  JweAuthResult _parseAuthResponse(String rawBody) {
    final map = jsonDecode(rawBody) as Map<String, dynamic>;
    final user = map['user'] as Map<String, dynamic>;
    return JweAuthResult(
      accessToken: map['accessToken'] as String,
      refreshToken: map['refreshToken'] as String,
      userEmail: user['email'] as String,
      userDisplayName: user['displayName'] as String? ?? '',
      algorithm: map['algorithm'] as String? ?? 'A256KW+A256GCM',
    );
  }

  String _extractError(String rawBody, String fallback) {
    try {
      final decoded = jsonDecode(rawBody);
      if (decoded is Map<String, dynamic> && decoded['detail'] != null) {
        return decoded['detail'].toString();
      }
    } catch (_) {}
    return fallback;
  }
}

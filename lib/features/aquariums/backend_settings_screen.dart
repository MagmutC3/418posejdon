import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/adapters/remote_stubs/firebase_push_service.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

const _uuid = Uuid();

/// Phase 2 Production Backend Settings ("Połączenie z backendem — Etap 2"):
/// - Data mode toggle (Prototyp lokalny vs Backend produkcyjny)
/// - Live `/health` diagnostics
/// - RFC 7516 JWE encrypted user authentication (Register / Login / Refresh / Logout)
/// - Google FCM HTTP v1 remote push device registration & test dispatch
class BackendSettingsScreen extends ConsumerStatefulWidget {
  const BackendSettingsScreen({super.key});

  @override
  ConsumerState<BackendSettingsScreen> createState() =>
      _BackendSettingsScreenState();
}

class _BackendSettingsScreenState extends ConsumerState<BackendSettingsScreen> {
  late TextEditingController _baseUrlCtrl;
  late TextEditingController _apiKeyCtrl;
  late TextEditingController _mqttCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _passwordCtrl;
  late TextEditingController _displayNameCtrl;
  late TextEditingController _fcmTokenCtrl;

  late bool _useProd;
  bool _testingConnection = false;
  bool _authBusy = false;
  bool _fcmBusy = false;
  String? _healthStatusMessage;
  bool _healthOk = false;
  String? _fcmReportMessage;

  @override
  void initState() {
    super.initState();
    final cfg = ref.read(backendConfigProvider);
    _useProd = cfg.useProductionBackend;
    _baseUrlCtrl = TextEditingController(text: cfg.backendBaseUrl);
    _apiKeyCtrl = TextEditingController(text: cfg.apiKey);
    _mqttCtrl = TextEditingController(text: cfg.mqttBrokerHost);
    _emailCtrl = TextEditingController(text: cfg.userEmail);
    _passwordCtrl = TextEditingController();
    _displayNameCtrl = TextEditingController(
      text: cfg.userDisplayName.isEmpty ? 'Akwarysta' : cfg.userDisplayName,
    );
    _fcmTokenCtrl = TextEditingController(
      text: cfg.fcmDeviceToken.isEmpty
          ? 'fcm_device_${_uuid.v4().replaceAll('-', '').substring(0, 20)}'
          : cfg.fcmDeviceToken,
    );
  }

  @override
  void dispose() {
    _baseUrlCtrl.dispose();
    _apiKeyCtrl.dispose();
    _mqttCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _displayNameCtrl.dispose();
    _fcmTokenCtrl.dispose();
    super.dispose();
  }

  Future<void> _save({bool showSnack = true}) async {
    final current = ref.read(backendConfigProvider);
    await ref.read(backendConfigProvider.notifier).save(
          current.copyWith(
            useProductionBackend: _useProd,
            backendBaseUrl: _baseUrlCtrl.text.trim(),
            apiKey: _apiKeyCtrl.text.trim(),
            mqttBrokerHost: _mqttCtrl.text.trim(),
            fcmDeviceToken: _fcmTokenCtrl.text.trim(),
          ),
        );
    if (!mounted || !showSnack) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _useProd
              ? 'Zapisano tryb Backend produkcyjny (Beta). Gdy serwer jest offline, aplikacja bezpiecznie wraca do symulacji.'
              : 'Zapisano tryb Prototyp lokalny (100% offline).',
        ),
      ),
    );
  }

  Future<void> _testHealth() async {
    final base = _baseUrlCtrl.text.trim().replaceAll(RegExp(r'/+$'), '');
    if (base.isEmpty) return;
    setState(() {
      _testingConnection = true;
      _healthStatusMessage = null;
    });
    try {
      final resp = await http
          .get(Uri.parse('$base/health'))
          .timeout(const Duration(seconds: 5));
      if (!mounted) return;
      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body) as Map<String, dynamic>;
        setState(() {
          _healthOk = true;
          _healthStatusMessage =
              'Połączono! ${data['appName']} v${data['version']} • '
              'LLM: ${data['llmModel'] ?? 'gemini-2.5-flash'} (${data['llmConfigured'] == true ? "Klucz aktywny" : "Tryb fallback"}) • '
              'Vision: ${data['visionProvider']} • '
              'JWE: ${data['jweAuthEnabled'] == true ? "Aktywne" : "Wył."} • '
              'FCM v1: ${data['fcmConfigured'] == true ? "Skonfigurowane" : "Dry-Run"} • '
              'Workery 24/7: ${data['activeWorkers']} • '
              'WS: ${data['activeWebSockets']}';
        });
      } else {
        setState(() {
          _healthOk = false;
          _healthStatusMessage =
              'Serwer odpowiedział kodem HTTP ${resp.statusCode}. Sprawdź adres URL.';
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _healthOk = false;
        _healthStatusMessage =
            'Nie można połączyć z $base/health. Upewnij się, że uruchomiono backend FastAPI (uvicorn).';
      });
    } finally {
      if (mounted) setState(() => _testingConnection = false);
    }
  }

  Future<void> _authenticate({required bool isRegister}) async {
    await _save(showSnack: false);
    if (_emailCtrl.text.trim().isEmpty || _passwordCtrl.text.length < 8) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Podaj poprawny adres e-mail oraz hasło (min. 8 znaków).'),
        ),
      );
      return;
    }

    setState(() => _authBusy = true);
    try {
      final client = ref.read(backendAuthPushClientProvider);
      final result = isRegister
          ? await client.register(
              email: _emailCtrl.text,
              password: _passwordCtrl.text,
              displayName: _displayNameCtrl.text,
            )
          : await client.login(
              email: _emailCtrl.text,
              password: _passwordCtrl.text,
            );

      final current = ref.read(backendConfigProvider);
      await ref.read(backendConfigProvider.notifier).save(
            current.copyWith(
              jweAccessToken: result.accessToken,
              jweRefreshToken: result.refreshToken,
              userEmail: result.userEmail,
              userDisplayName: result.userDisplayName,
            ),
          );
      _passwordCtrl.clear();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Zalogowano bezpiecznym szyfrowanym tokenem JWE (${result.algorithm}) jako ${result.userEmail}.',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => _authBusy = false);
    }
  }

  Future<void> _refreshJwe() async {
    final cfg = ref.read(backendConfigProvider);
    if (cfg.jweRefreshToken.isEmpty) return;
    setState(() => _authBusy = true);
    try {
      final result = await ref
          .read(backendAuthPushClientProvider)
          .refreshToken(cfg.jweRefreshToken);
      await ref.read(backendConfigProvider.notifier).save(
            cfg.copyWith(
              jweAccessToken: result.accessToken,
              jweRefreshToken: result.refreshToken,
            ),
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Odświeżono szyfrowaną parę tokenów JWE.')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => _authBusy = false);
    }
  }

  Future<void> _logoutJwe() async {
    final cfg = ref.read(backendConfigProvider);
    await ref.read(backendConfigProvider.notifier).save(
          cfg.copyWith(
            jweAccessToken: '',
            jweRefreshToken: '',
            userEmail: '',
            userDisplayName: '',
          ),
        );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Wylogowano — usunięto lokalne tokeny JWE.')),
    );
  }

  Future<void> _registerFcmDevice() async {
    await _save(showSnack: false);
    final tanks = ref.read(aquariumsProvider).asData?.value ?? const [];
    setState(() {
      _fcmBusy = true;
      _fcmReportMessage = null;
    });
    try {
      final ok = await ref
          .read(backendAuthPushClientProvider)
          .registerFcmDeviceToken(
            deviceToken: _fcmTokenCtrl.text.trim(),
            aquariumIds: tanks.map((t) => t.id).toList(),
          );
      if (!mounted) return;
      setState(() {
        _fcmReportMessage = ok
            ? 'Zarejestrowano token FCM urządzenia w backendzie dla ${tanks.length} akwariów.'
            : 'Nie udało się zarejestrować tokena FCM — sprawdź połączenie z backendem.';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _fcmReportMessage = 'Błąd rejestracji FCM: $e';
      });
    } finally {
      if (mounted) setState(() => _fcmBusy = false);
    }
  }

  Future<void> _sendTestFcmPush() async {
    await _save(showSnack: false);
    final activeId = ref.read(selectedAquariumIdProvider);
    setState(() {
      _fcmBusy = true;
      _fcmReportMessage = null;
    });
    try {
      final report = await ref
          .read(backendAuthPushClientProvider)
          .sendTestFcmPush(aquariumId: activeId);
      if (!mounted) return;
      setState(() => _fcmReportMessage = report.summaryPl);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _fcmReportMessage = e.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) setState(() => _fcmBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cfg = ref.watch(backendConfigProvider);
    final tanks = ref.watch(aquariumsProvider).asData?.value ?? const [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Połączenie z backendem (Etap 2)'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 1. Mode toggle
          GlassCard(
            borderColor: AppColors.primaryTeal.withValues(alpha: 0.55),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tryb danych i silnik AI',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                ),
                const SizedBox(height: 6),
                Text(
                  'W trybie produkcyjnym aplikacja łączy się z backendem przez REST, żywy WebSocket 24/7, '
                  'szyfrowane tokeny JWE oraz zdalne powiadomienia Google FCM HTTP v1.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(
                      value: false,
                      label: Text('Prototyp lokalny'),
                      icon: Icon(Icons.offline_bolt_outlined, size: 16),
                    ),
                    ButtonSegment(
                      value: true,
                      label: Text('Backend produkcyjny'),
                      icon: Icon(Icons.cloud_outlined, size: 16),
                    ),
                  ],
                  selected: {_useProd},
                  onSelectionChanged: (s) =>
                      setState(() => _useProd = s.first),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 2. Server URL & Health Check
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Adres serwera FastAPI / WebSocket / MQTT',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _baseUrlCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Adres bazowy backendu (REST & WS)',
                    hintText: 'http://10.0.2.2:8000',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _apiKeyCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Opcjonalny klucz statyczny API (gdy bez JWE)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _mqttCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Broker MQTT (ESP32 / Home Assistant)',
                    hintText: 'mqtt://192.168.1.50:1883',
                  ),
                ),
                if (_healthStatusMessage != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: (_healthOk ? AppColors.healthy : AppColors.critical)
                          .withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color:
                            (_healthOk ? AppColors.healthy : AppColors.critical)
                                .withValues(alpha: 0.55),
                      ),
                    ),
                    child: Text(
                      _healthStatusMessage!,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color:
                            _healthOk ? AppColors.healthy : AppColors.critical,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: _save,
                      icon: const Icon(Icons.save_rounded),
                      label: const Text('Zapisz konfigurację'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _testingConnection ? null : _testHealth,
                      icon: _testingConnection
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.wifi_tethering_rounded),
                      label: const Text('Testuj połączenie'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 3. JWE User Authentication Card
          GlassCard(
            borderColor: cfg.isAuthenticatedJwe
                ? AppColors.healthy.withValues(alpha: 0.6)
                : null,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Icon(Icons.enhanced_encryption_rounded,
                        size: 18, color: AppColors.primaryTeal),
                    const Text(
                      'Autoryzacja JWE (RFC 7516)',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    if (cfg.isAuthenticatedJwe)
                      const StatusBadge(
                        label: 'A256KW+A256GCM Aktywny',
                        color: AppColors.healthy,
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                if (cfg.isAuthenticatedJwe) ...[
                  Text(
                    'Zalogowano jako: ${cfg.userDisplayName} (${cfg.userEmail})',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Szyfrowany token JWE jest automatycznie dołączany do zapytań REST i połączenia WebSocket 24/7.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton.tonalIcon(
                        onPressed: _authBusy ? null : _refreshJwe,
                        icon: const Icon(Icons.refresh_rounded, size: 16),
                        label: const Text('Odśwież token JWE'),
                      ),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.critical,
                        ),
                        onPressed: _authBusy ? null : _logoutJwe,
                        icon: const Icon(Icons.logout_rounded, size: 16),
                        label: const Text('Wyloguj się'),
                      ),
                    ],
                  ),
                ] else ...[
                  TextField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Adres e-mail'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _displayNameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Imię / nazwa (przy rejestracji)',
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _passwordCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Hasło (min. 8 znaków)',
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton.icon(
                        onPressed: _authBusy
                            ? null
                            : () => _authenticate(isRegister: false),
                        icon: const Icon(Icons.login_rounded, size: 16),
                        label: const Text('Zaloguj (JWE)'),
                      ),
                      OutlinedButton.icon(
                        onPressed: _authBusy
                            ? null
                            : () => _authenticate(isRegister: true),
                        icon: const Icon(Icons.person_add_outlined, size: 16),
                        label: const Text('Zarejestruj konto'),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 4. Google FCM HTTP v1 Remote Push Registration Card
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Icon(Icons.notifications_active_outlined,
                        size: 18, color: AppColors.secondaryCyan),
                    const Text(
                      'Zdalne powiadomienia Push (Firebase SDK + FCM v1)',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Builder(
                      builder: (_) {
                        final sdkStatus =
                            ref.read(firebasePushServiceProvider).status;
                        final ready = sdkStatus == FirebasePushStatus.ready;
                        return StatusBadge(
                          label: ready
                              ? 'Firebase SDK: Aktywny'
                              : 'Firebase SDK: Wymaga google-services / Info.plist',
                          color: ready ? AppColors.healthy : AppColors.warning,
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Pobiera natywny token FCM z Firebase Messaging SDK (Android/iOS) i rejestruje go w backendzie '
                  'do odbioru alarmów krytycznych (kanał aquasense_critical + iOS APNs time-sensitive).',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _fcmTokenCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Token FCM urządzenia (Android / iOS)',
                  ),
                ),
                if (_fcmReportMessage != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.secondaryCyan.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      _fcmReportMessage!,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: _fcmBusy
                          ? null
                          : () async {
                              setState(() {
                                _fcmBusy = true;
                                _fcmReportMessage = null;
                              });
                              final nativeToken = await ref
                                  .read(firebasePushServiceProvider)
                                  .fetchNativeToken();
                              if (!mounted) return;
                              setState(() {
                                _fcmBusy = false;
                                if (nativeToken != null &&
                                    nativeToken.isNotEmpty) {
                                  _fcmTokenCtrl.text = nativeToken;
                                  _fcmReportMessage =
                                      'Pobrano natywny token urządzenia z Firebase SDK!';
                                } else {
                                  _fcmReportMessage =
                                      'Brak plików konfiguracyjnych Firebase (android/app/google-services.json lub ios/Runner/GoogleService-Info.plist) — pozostawiono token testowy.';
                                }
                              });
                            },
                      icon: const Icon(Icons.key_rounded, size: 16),
                      label: const Text('Pobierz z Firebase SDK'),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: _fcmBusy ? null : _registerFcmDevice,
                      icon: const Icon(Icons.phonelink_ring_rounded, size: 16),
                      label: const Text('Zarejestruj urządzenie'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _fcmBusy ? null : _sendTestFcmPush,
                      icon: const Icon(Icons.send_rounded, size: 16),
                      label: const Text('Wyślij testowy Push FCM'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // 5. RTP / RTSP endpoints list
          const SectionHeader(
            title: 'Adresy strumieni RTP / RTSP kamer w Twoich zbiornikach',
          ),
          const SizedBox(height: 8),
          ...tanks.map(
            (t) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.name,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      t.rtspUrl ?? 'Brak przypisanego strumienia RTP / RTSP',
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        color: AppColors.secondaryCyan,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

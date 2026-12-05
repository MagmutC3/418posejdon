import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/enums.dart';

class AppSettings {
  const AppSettings({
    this.darkTheme = true,
    this.dataMode = DataMode.prototype,
    this.backendUrl = '',
    this.apiKey = '',
    this.pushEnabled = true,
    this.quietHoursEnabled = false,
    this.quietStartHour = 22,
    this.quietEndHour = 7,
    this.criticalBypassQuiet = true,
    this.disabledSources = const {},
    this.samplingIntervalSec = 2,
    this.lastAquariumId,
  });

  final bool darkTheme;
  final DataMode dataMode;
  final String backendUrl;
  final String apiKey;
  final bool pushEnabled;
  final bool quietHoursEnabled;
  final int quietStartHour;
  final int quietEndHour;
  final bool criticalBypassQuiet;
  final Set<AlertSource> disabledSources;
  final int samplingIntervalSec;
  final String? lastAquariumId;

  bool isQuietAt(DateTime t) {
    if (!quietHoursEnabled) return false;
    final h = t.hour;
    if (quietStartHour == quietEndHour) return true;
    return quietStartHour < quietEndHour
        ? h >= quietStartHour && h < quietEndHour
        : h >= quietStartHour || h < quietEndHour;
  }

  /// Whether a push notification for this alert may be shown now.
  bool allowsPush(Severity tier, AlertSource source, DateTime now) {
    if (!pushEnabled) return false;
    if (disabledSources.contains(source)) return false;
    if (isQuietAt(now) && !(tier == Severity.critical && criticalBypassQuiet)) return false;
    return true;
  }

  AppSettings copyWith({
    bool? darkTheme,
    DataMode? dataMode,
    String? backendUrl,
    String? apiKey,
    bool? pushEnabled,
    bool? quietHoursEnabled,
    int? quietStartHour,
    int? quietEndHour,
    bool? criticalBypassQuiet,
    Set<AlertSource>? disabledSources,
    int? samplingIntervalSec,
    String? lastAquariumId,
  }) =>
      AppSettings(
        darkTheme: darkTheme ?? this.darkTheme,
        dataMode: dataMode ?? this.dataMode,
        backendUrl: backendUrl ?? this.backendUrl,
        apiKey: apiKey ?? this.apiKey,
        pushEnabled: pushEnabled ?? this.pushEnabled,
        quietHoursEnabled: quietHoursEnabled ?? this.quietHoursEnabled,
        quietStartHour: quietStartHour ?? this.quietStartHour,
        quietEndHour: quietEndHour ?? this.quietEndHour,
        criticalBypassQuiet: criticalBypassQuiet ?? this.criticalBypassQuiet,
        disabledSources: disabledSources ?? this.disabledSources,
        samplingIntervalSec: samplingIntervalSec ?? this.samplingIntervalSec,
        lastAquariumId: lastAquariumId ?? this.lastAquariumId,
      );
}

final sharedPrefsProvider = Provider<SharedPreferences>((ref) => throw UnimplementedError('Override in main()'));

class SettingsNotifier extends Notifier<AppSettings> {
  SharedPreferences get _p => ref.read(sharedPrefsProvider);

  @override
  AppSettings build() {
    final p = ref.watch(sharedPrefsProvider);
    return AppSettings(
      darkTheme: p.getBool('darkTheme') ?? true,
      dataMode: DataMode.values.asNameMap()[p.getString('dataMode')] ?? DataMode.prototype,
      backendUrl: p.getString('backendUrl') ?? '',
      apiKey: p.getString('apiKey') ?? '',
      pushEnabled: p.getBool('pushEnabled') ?? true,
      quietHoursEnabled: p.getBool('quietHoursEnabled') ?? false,
      quietStartHour: p.getInt('quietStartHour') ?? 22,
      quietEndHour: p.getInt('quietEndHour') ?? 7,
      criticalBypassQuiet: p.getBool('criticalBypassQuiet') ?? true,
      disabledSources: {
        for (final n in p.getStringList('disabledSources') ?? const <String>[])
          if (AlertSource.values.asNameMap()[n] != null) AlertSource.values.asNameMap()[n]!,
      },
      samplingIntervalSec: p.getInt('samplingIntervalSec') ?? 2,
      lastAquariumId: p.getString('lastAquariumId'),
    );
  }

  void update(AppSettings s) {
    state = s;
    _p
      ..setBool('darkTheme', s.darkTheme)
      ..setString('dataMode', s.dataMode.name)
      ..setString('backendUrl', s.backendUrl)
      ..setString('apiKey', s.apiKey)
      ..setBool('pushEnabled', s.pushEnabled)
      ..setBool('quietHoursEnabled', s.quietHoursEnabled)
      ..setInt('quietStartHour', s.quietStartHour)
      ..setInt('quietEndHour', s.quietEndHour)
      ..setBool('criticalBypassQuiet', s.criticalBypassQuiet)
      ..setStringList('disabledSources', s.disabledSources.map((e) => e.name).toList())
      ..setInt('samplingIntervalSec', s.samplingIntervalSec);
    if (s.lastAquariumId != null) _p.setString('lastAquariumId', s.lastAquariumId!);
  }

  void modify(AppSettings Function(AppSettings) f) => update(f(state));
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);

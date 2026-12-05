import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/di/providers.dart';
import 'core/localization/app_strings_pl.dart';
import 'core/router/app_router.dart';
import 'core/router/deep_link.dart';
import 'core/services/alert_service.dart';
import 'core/theme/app_theme.dart';

class AquaSenseApp extends ConsumerStatefulWidget {
  const AquaSenseApp({super.key});

  @override
  ConsumerState<AquaSenseApp> createState() => _AquaSenseAppState();
}

class _AquaSenseAppState extends ConsumerState<AquaSenseApp> {
  StreamSubscription<String>? _taps;

  @override
  void initState() {
    super.initState();
    // Notification taps deep-link into the affected aquarium's screen.
    _taps = ref.read(notificationServiceProvider).onTap.listen((payload) {
      final (aq, route) = AlertService.parsePayload(payload);
      openDeepLink(ref, aq, route);
    });
  }

  @override
  void dispose() {
    _taps?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = ref.watch(settingsProvider.select((s) => s.darkTheme));
    return MaterialApp.router(
      title: S.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      locale: const Locale('pl'),
      supportedLocales: const [Locale('pl')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: ref.watch(routerProvider),
      // fl_chart still depends on package:flutter/material; the bridge maps the
      // material_ui theme onto it until fl_chart migrates.
      // ignore: deprecated_member_use
      builder: (context, child) => MaterialUiCompatibilityBridge(child: child!),
    );
  }
}

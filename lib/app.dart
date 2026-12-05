import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/localization/app_strings.dart';
import 'core/router/app_router.dart';
import 'core/state/app_providers.dart';
import 'core/theme/app_theme.dart';

/// Root Material 3 application widget for AquaSense AI.
class AquaSenseApp extends ConsumerStatefulWidget {
  const AquaSenseApp({super.key});

  @override
  ConsumerState<AquaSenseApp> createState() => _AquaSenseAppState();
}

class _AquaSenseAppState extends ConsumerState<AquaSenseApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final notifService = ref.read(notificationServiceProvider);
      await notifService.initialize(
        onTapNotification: (route) {
          if (route != null && route.isNotEmpty) {
            ref.read(appRouterProvider).go(route);
          }
        },
      );

      // Initialize native Firebase SDK (Android/iOS) cleanly with safe fallback when unconfigured
      final fcmService = ref.read(firebasePushServiceProvider);
      await fcmService.initialize(
        onTokenReceived: (token) async {
          if (!mounted) return;
          final cfg = ref.read(backendConfigProvider);
          await ref
              .read(backendConfigProvider.notifier)
              .save(cfg.copyWith(fcmDeviceToken: token));
          if (cfg.useProductionBackend) {
            final tanks = ref.read(aquariumsProvider).asData?.value ?? const [];
            await ref.read(backendAuthPushClientProvider).registerFcmDeviceToken(
                  deviceToken: token,
                  aquariumIds: tanks.map((t) => t.id).toList(),
                );
          }
        },
        onForegroundAlert: (alert) async {
          if (!mounted) return;
          await ref.read(databaseProvider).upsertNotification(alert);
          await notifService.dispatchAlert(
            alert: alert,
            preferences: ref.read(notificationPrefsProvider),
          );
          ref.read(dataRevisionProvider.notifier).bump();
        },
        onOpenDeepLink: (route, aquariumId) {
          if (!mounted) return;
          if (aquariumId != null && aquariumId.isNotEmpty) {
            ref.read(selectedAquariumIdProvider.notifier).select(aquariumId);
          }
          ref.read(appRouterProvider).go(route);
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}

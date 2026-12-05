import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/advisor/presentation/recommendation_detail_screen.dart';
import '../../features/aquariums/presentation/tank_wizard_screen.dart';
import '../../features/aquariums/presentation/tanks_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/demo_simulator/presentation/demo_screen.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/settings/presentation/backend_settings_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/stocking/presentation/stocking_screen.dart';
import '../../features/video_monitoring/presentation/event_detail_screen.dart';
import '../../features/video_monitoring/presentation/video_screen.dart';
import '../../features/water_parameters/presentation/water_screen.dart';
import 'app_shell.dart';

/// Deep-linkable routes.
abstract final class Routes {
  static const dashboard = '/pulpit';
  static const video = '/wideo';
  static const water = '/woda';
  static const stocking = '/obsada';
  static const tanks = '/akwaria';
  static const notifications = '/powiadomienia';
  static const demo = '/demo';
  static const settings = '/ustawienia';
  static const backend = '/ustawienia/backend';
  static const newTank = '/akwaria/nowe';
  static String editTank(String id) => '/akwaria/$id/edytuj';
  static String event(String id) => '/wideo/zdarzenie/$id';
  static String recommendation(String id) => '/obsada/doradca/$id';
  static String waterSeg(int seg) => '/woda?seg=$seg';
  static String stockingSeg(int seg) => '/obsada?seg=$seg';
}

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

int? _seg(GoRouterState s) => int.tryParse(s.uri.queryParameters['seg'] ?? '');

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: Routes.dashboard,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: Routes.dashboard, builder: (c, s) => const DashboardScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.video,
              builder: (c, s) => VideoScreen(tab: _seg(s)),
              routes: [
                GoRoute(
                  path: 'zdarzenie/:id',
                  parentNavigatorKey: rootNavigatorKey,
                  builder: (c, s) => EventDetailScreen(eventId: s.pathParameters['id']!),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: Routes.water, builder: (c, s) => WaterScreen(segment: _seg(s))),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.stocking,
              builder: (c, s) => StockingScreen(segment: _seg(s)),
              routes: [
                GoRoute(
                  path: 'doradca/:id',
                  parentNavigatorKey: rootNavigatorKey,
                  builder: (c, s) => RecommendationDetailScreen(recommendationId: s.pathParameters['id']!),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.tanks,
              builder: (c, s) => const TanksScreen(),
              routes: [
                GoRoute(
                  path: 'nowe',
                  parentNavigatorKey: rootNavigatorKey,
                  builder: (c, s) => const TankWizardScreen(),
                ),
                GoRoute(
                  path: ':id/edytuj',
                  parentNavigatorKey: rootNavigatorKey,
                  builder: (c, s) => TankWizardScreen(editAquariumId: s.pathParameters['id']),
                ),
              ],
            ),
          ]),
        ],
      ),
      GoRoute(path: Routes.notifications, parentNavigatorKey: rootNavigatorKey, builder: (c, s) => const NotificationsScreen()),
      GoRoute(path: Routes.demo, parentNavigatorKey: rootNavigatorKey, builder: (c, s) => const DemoScreen()),
      GoRoute(
        path: Routes.settings,
        parentNavigatorKey: rootNavigatorKey,
        builder: (c, s) => const SettingsScreen(),
        routes: [
          GoRoute(path: 'backend', parentNavigatorKey: rootNavigatorKey, builder: (c, s) => const BackendSettingsScreen()),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

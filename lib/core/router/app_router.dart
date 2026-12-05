import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';

import '../../features/advisor/advisor_screen.dart';
import '../../features/aquariums/aquariums_screen.dart';
import '../../features/aquariums/backend_settings_screen.dart';
import '../../features/aquariums/beginner_setup_assistant_screen.dart';
import '../../features/aquariums/tank_wizard_screen.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/demo_simulator/demo_simulator_sheet.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/video_monitoring/video_monitoring_screen.dart';
import '../../features/water_parameters/water_parameters_screen.dart';
import '../localization/app_strings.dart';
import '../state/app_providers.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/dashboard',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _AquaSenseShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard',
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/video',
                builder: (context, state) => const VideoMonitoringScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/water',
                builder: (context, state) => WaterParametersScreen(
                  initialSegment: state.uri.queryParameters['tab'],
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/advisor',
                builder: (context, state) => AdvisorScreen(
                  initialSegment: state.uri.queryParameters['tab'],
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/aquariums',
                builder: (context, state) => const AquariumsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/demo',
        builder: (context, state) => const DemoSimulatorScreen(),
      ),
      GoRoute(
        path: '/settings/backend',
        builder: (context, state) => const BackendSettingsScreen(),
      ),
      GoRoute(
        path: '/aquariums/new',
        builder: (context, state) => const TankWizardScreen(),
      ),
      GoRoute(
        path: '/aquariums/assistant',
        builder: (context, state) => const BeginnerSetupAssistantScreen(),
      ),
    ],
  );
});

class _AquaSenseShell extends ConsumerWidget {
  const _AquaSenseShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unreadCount = ref.watch(unreadNotificationsCountProvider);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 12,
        title: const TankSwitcherPill(),
        actions: [
          IconButton(
            tooltip: AppStrings.demoTitle,
            icon: const Icon(
              Icons.science_outlined,
              color: AppColors.secondaryCyan,
            ),
            onPressed: () => context.push('/demo'),
          ),
          IconButton(
            tooltip: 'Powiadomienia',
            onPressed: () => context.push('/notifications'),
            icon: Badge(
              isLabelVisible: unreadCount > 0,
              label: Text('$unreadCount'),
              backgroundColor: AppColors.critical,
              child: const Icon(Icons.notifications_outlined),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: navigationShell,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.4),
            ),
          ),
        ),
        child: NavigationBar(
          height: 68,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (idx) {
            HapticFeedback.selectionClick();
            navigationShell.goBranch(
              idx,
              initialLocation: idx == navigationShell.currentIndex,
            );
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard_rounded),
              label: AppStrings.tabDashboard,
            ),
            NavigationDestination(
              icon: Icon(Icons.videocam_outlined),
              selectedIcon: Icon(Icons.videocam_rounded),
              label: AppStrings.tabVideo,
            ),
            NavigationDestination(
              icon: Icon(Icons.water_drop_outlined),
              selectedIcon: Icon(Icons.water_drop_rounded),
              label: AppStrings.tabWaterSensors,
            ),
            NavigationDestination(
              icon: Icon(Icons.auto_awesome_outlined),
              selectedIcon: Icon(Icons.auto_awesome_rounded),
              label: AppStrings.tabStockingAdvisor,
            ),
            NavigationDestination(
              icon: Icon(Icons.waves_outlined),
              selectedIcon: Icon(Icons.waves_rounded),
              label: AppStrings.tabAquariums,
            ),
          ],
        ),
      ),
    );
  }
}

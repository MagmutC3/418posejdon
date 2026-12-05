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

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surface = isDark ? AppColors.darkCanvas : AppColors.lightCanvas;
    final divider = isDark ? AppColors.darkBorder : AppColors.lightBorder;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: ColoredBox(
          color: surface,
          child: SafeArea(
            bottom: false,
            child: Container(
              height: 56,
              padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: divider)),
              ),
              child: Row(
                children: [
                  const Expanded(child: TankSwitcherPill()),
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
                ],
              ),
            ),
          ),
        ),
      ),
      body: navigationShell,
      bottomNavigationBar: _InstrumentNavigation(
        selectedIndex: navigationShell.currentIndex,
        onSelected: (idx) {
          HapticFeedback.selectionClick();
          navigationShell.goBranch(
            idx,
            initialLocation: idx == navigationShell.currentIndex,
          );
        },
      ),
    );
  }
}

class _InstrumentNavigation extends StatelessWidget {
  const _InstrumentNavigation({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
    final divider = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final surface = isDark ? AppColors.darkCanvas : AppColors.lightCanvas;
    final items = const [
      (
        Icons.dashboard_outlined,
        Icons.dashboard_rounded,
        AppStrings.tabDashboard,
      ),
      (Icons.videocam_outlined, Icons.videocam_rounded, AppStrings.tabVideo),
      (
        Icons.water_drop_outlined,
        Icons.water_drop_rounded,
        AppStrings.tabWaterSensors,
      ),
      (
        Icons.auto_awesome_outlined,
        Icons.auto_awesome_rounded,
        AppStrings.tabStockingAdvisor,
      ),
      (Icons.waves_outlined, Icons.waves_rounded, AppStrings.tabAquariums),
    ];

    return ColoredBox(
      color: surface,
      child: SafeArea(
        top: false,
        child: Container(
          height: 64,
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: divider)),
          ),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onSelected(i),
                    child: ColoredBox(
                      color: i == selectedIndex
                          ? Theme.of(context).colorScheme.primary
                                .withValues(alpha: 0.10)
                          : Colors.transparent,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            i == selectedIndex ? items[i].$2 : items[i].$1,
                            size: 20,
                            color: i == selectedIndex
                                ? Theme.of(context).colorScheme.primary
                                : color,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            items[i].$3,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'IBMPlexMono',
                              fontSize: 8,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.15,
                              color: i == selectedIndex
                                  ? Theme.of(context).colorScheme.primary
                                  : color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

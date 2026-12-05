import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
    final activeTank = ref.watch(activeAquariumProvider);

    return PosejdonBackdrop(
      tankType: activeTank?.tankType,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          titleSpacing: 14,
          title: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.oceanBlue, AppColors.primaryTeal],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.oceanBlue.withValues(alpha: 0.30),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.waves_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
              const SizedBox(width: 8),
              const Flexible(child: TankSwitcherPill()),
            ],
          ),
          actions: [
            _CircleHeaderButton(
              tooltip: AppStrings.demoTitle,
              onTap: () => context.push('/demo'),
              child: const Icon(
                Icons.science_outlined,
                size: 19,
                color: AppColors.oceanBlue,
              ),
            ),
            const SizedBox(width: 8),
            _CircleHeaderButton(
              tooltip: 'Powiadomienia',
              onTap: () => context.push('/notifications'),
              child: Badge(
                isLabelVisible: unreadCount > 0,
                label: Text('$unreadCount'),
                backgroundColor: AppColors.critical,
                child: const Icon(Icons.notifications_none_rounded, size: 20),
              ),
            ),
            const SizedBox(width: 14),
          ],
        ),
        body: navigationShell,
        bottomNavigationBar: _FloatingPillNavBar(
          currentIndex: navigationShell.currentIndex,
          onSelect: (idx) {
            navigationShell.goBranch(
              idx,
              initialLocation: idx == navigationShell.currentIndex,
            );
          },
        ),
      ),
    );
  }
}

class _CircleHeaderButton extends StatelessWidget {
  const _CircleHeaderButton({
    required this.tooltip,
    required this.onTap,
    required this.child,
  });

  final String tooltip;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: isDark
            ? AppColors.darkSurface.withValues(alpha: 0.88)
            : Colors.white.withValues(alpha: 0.92),
        shape: CircleBorder(
          side: BorderSide(
            color: isDark
                ? AppColors.darkBorder
                : Colors.white.withValues(alpha: 0.95),
          ),
        ),
        elevation: isDark ? 0 : 2,
        shadowColor: AppColors.lightShadow,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: 38,
            height: 38,
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}

class _FloatingPillNavBar extends StatelessWidget {
  const _FloatingPillNavBar({
    required this.currentIndex,
    required this.onSelect,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;

  static const _items = [
    (
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: AppStrings.tabDashboard,
    ),
    (
      icon: Icons.videocam_outlined,
      activeIcon: Icons.videocam_rounded,
      label: AppStrings.tabVideo,
    ),
    (
      icon: Icons.water_drop_outlined,
      activeIcon: Icons.water_drop_rounded,
      label: AppStrings.tabWaterSensors,
    ),
    (
      icon: Icons.auto_awesome_outlined,
      activeIcon: Icons.auto_awesome_rounded,
      label: AppStrings.tabStockingAdvisor,
    ),
    (
      icon: Icons.set_meal_outlined,
      activeIcon: Icons.set_meal_rounded,
      label: AppStrings.tabAquariums,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.darkSurface.withValues(alpha: 0.96)
                : Colors.white.withValues(alpha: 0.97),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: isDark
                  ? AppColors.darkBorder
                  : AppColors.lightBorder.withValues(alpha: 0.9),
            ),
            boxShadow: [
              BoxShadow(
                color: isDark ? AppColors.darkShadow : AppColors.lightShadow,
                blurRadius: 24,
                offset: const Offset(0, 10),
                spreadRadius: -4,
              ),
            ],
          ),
          child: Row(
            children: List.generate(_items.length, (idx) {
              final item = _items[idx];
              final selected = idx == currentIndex;
              return Expanded(
                flex: selected ? 13 : 10,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () => onSelect(idx),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 240),
                      curve: Curves.easeOutCubic,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.oceanBlue
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: selected
                            ? [
                                BoxShadow(
                                  color: AppColors.oceanBlue
                                      .withValues(alpha: 0.34),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : null,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            selected ? item.activeIcon : item.icon,
                            size: 20,
                            color: selected
                                ? Colors.white
                                : (isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.lightTextSecondary),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: selected
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                              color: selected
                                  ? Colors.white
                                  : (isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.lightTextSecondary),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

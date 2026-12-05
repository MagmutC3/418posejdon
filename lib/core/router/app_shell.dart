import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/aquariums/presentation/tank_switcher.dart';
import '../di/providers.dart';
import '../localization/app_strings_pl.dart';
import '../theme/app_theme.dart';
import 'app_router.dart';

/// Persistent shell: top bar (tank switcher, bell, demo) + 5 bottom tabs.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(unreadAlertsCountProvider);
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 12,
        title: const TankSwitcherPill(),
        actions: [
          IconButton(
            key: const Key('demo_button'),
            tooltip: S.demoMode,
            icon: const Icon(Icons.science_outlined),
            onPressed: () => context.push(Routes.demo),
          ),
          IconButton(
            key: const Key('bell_button'),
            tooltip: S.notifications,
            onPressed: () => context.push(Routes.notifications),
            icon: Badge(
              isLabelVisible: unread > 0,
              backgroundColor: AquaColors.critical,
              label: Text(S.unreadCount(unread)),
              child: const Icon(Icons.notifications_outlined),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: S.tabDashboard),
          NavigationDestination(icon: Icon(Icons.videocam_outlined), selectedIcon: Icon(Icons.videocam), label: S.tabVideo),
          NavigationDestination(icon: Icon(Icons.water_drop_outlined), selectedIcon: Icon(Icons.water_drop), label: S.tabWater),
          NavigationDestination(icon: Icon(Icons.set_meal_outlined), selectedIcon: Icon(Icons.set_meal), label: S.tabStocking),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), selectedIcon: Icon(Icons.grid_view), label: S.tabTanks),
        ],
      ),
    );
  }
}

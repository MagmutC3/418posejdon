import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../di/providers.dart';
import 'app_router.dart';

/// Switches to the alert's aquarium and navigates to its deep-link route.
void openDeepLink(WidgetRef ref, String aquariumId, String? route) {
  if (aquariumId.isNotEmpty) ref.read(selectedAquariumIdProvider.notifier).select(aquariumId);
  ref.read(routerProvider).go(route == null || route.isEmpty ? Routes.dashboard : route);
}

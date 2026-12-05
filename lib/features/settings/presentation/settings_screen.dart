import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/app_strings_pl.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';

/// App settings: appearance, notification preferences, quiet hours.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final n = ref.read(settingsProvider.notifier);
    String hour(int h) => '${h.toString().padLeft(2, '0')}:00';

    Future<void> pickHour(bool start) async {
      final t = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(hour: start ? s.quietStartHour : s.quietEndHour, minute: 0),
      );
      if (t == null) return;
      n.modify((x) => start ? x.copyWith(quietStartHour: t.hour) : x.copyWith(quietEndHour: t.hour));
    }

    return Scaffold(
      appBar: AppBar(title: const Text(S.settings)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          const SectionHeader(S.appearance, icon: Icons.palette_outlined),
          GlassCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(children: [
              RadioGroup<bool>(
                groupValue: s.darkTheme,
                onChanged: (v) => n.modify((x) => x.copyWith(darkTheme: v)),
                child: const Column(children: [
                  RadioListTile<bool>(key: Key('theme_dark'), value: true, title: Text(S.darkTheme)),
                  RadioListTile<bool>(key: Key('theme_light'), value: false, title: Text(S.lightTheme)),
                ]),
              ),
            ]),
          ),
          const SectionHeader(S.notificationPrefs, icon: Icons.notifications_outlined),
          GlassCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(children: [
              SwitchListTile(
                key: const Key('push_switch'),
                value: s.pushEnabled,
                title: const Text(S.pushEnabled),
                onChanged: (v) => n.modify((x) => x.copyWith(pushEnabled: v)),
              ),
              SwitchListTile(
                value: s.quietHoursEnabled,
                title: const Text(S.quietHours),
                subtitle: Text('${hour(s.quietStartHour)} – ${hour(s.quietEndHour)}'),
                onChanged: (v) => n.modify((x) => x.copyWith(quietHoursEnabled: v)),
              ),
              if (s.quietHoursEnabled) ...[
                ListTile(
                  leading: const Icon(Icons.bedtime_outlined),
                  title: const Text(S.quietFrom),
                  trailing: Text(hour(s.quietStartHour), style: context.text.titleSmall),
                  onTap: () => pickHour(true),
                ),
                ListTile(
                  leading: const Icon(Icons.wb_sunny_outlined),
                  title: const Text(S.quietTo),
                  trailing: Text(hour(s.quietEndHour), style: context.text.titleSmall),
                  onTap: () => pickHour(false),
                ),
              ],
              SwitchListTile(
                value: s.criticalBypassQuiet,
                title: const Text(S.criticalBypass),
                onChanged: (v) => n.modify((x) => x.copyWith(criticalBypassQuiet: v)),
              ),
            ]),
          ),
          const SectionHeader(S.categories, icon: Icons.category_outlined),
          GlassCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(children: [
              for (final src in AlertSource.values)
                SwitchListTile(
                  dense: true,
                  value: !s.disabledSources.contains(src),
                  title: Text(src.pl),
                  onChanged: (v) => n.modify((x) => x.copyWith(
                        disabledSources: v ? (x.disabledSources.toSet()..remove(src)) : {...x.disabledSources, src},
                      )),
                ),
            ]),
          ),
          const SizedBox(height: 12),
          FilledButton.tonalIcon(
            key: const Key('send_test'),
            onPressed: () async {
              await ref.read(alertServiceProvider).sendTest();
              if (context.mounted) showSnack(context, S.testSent);
            },
            icon: const Icon(Icons.notifications_active_outlined),
            label: const Text(S.sendTest),
          ),
          const SectionHeader(S.more, icon: Icons.more_horiz),
          GlassCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(children: [
              ListTile(
                leading: const Icon(Icons.cloud_outlined),
                title: const Text(S.backendTitle),
                subtitle: Text(s.dataMode == DataMode.prototype ? S.dataPrototype : S.dataBackend),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(Routes.backend),
              ),
              ListTile(
                leading: const Icon(Icons.science_outlined),
                title: const Text(S.demoMode),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(Routes.demo),
              ),
            ]),
          ),
          const SectionHeader(S.about, icon: Icons.info_outline),
          GlassCard(child: Text(S.aboutText, style: context.text.bodySmall)),
        ],
      ),
    );
  }
}

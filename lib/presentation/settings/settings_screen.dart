import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/app_settings.dart';
import '../format.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/form_fields.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider).value ?? const AppSettings();
    final notifier = ref.read(settingsProvider.notifier);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text(S.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          _SectionLabel(S.reminders),
          ListTile(
            leading: const Icon(Icons.alarm),
            title: const Text(S.reminderTime),
            subtitle: Text(Fmt.minutes(settings.reminderTime)),
            onTap: () async {
              final picked = await pickMinutes(
                context,
                initialMinutes: settings.reminderTime,
              );
              if (picked == null) return;
              await notifier.change(
                (value) => value.copyWith(reminderTime: picked),
              );
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.summarize_outlined),
            title: const Text(S.dailySummary),
            subtitle: const Text(S.dailySummaryHelp),
            value: settings.dailySummaryEnabled,
            onChanged: (value) => notifier.change(
              (current) => current.copyWith(dailySummaryEnabled: value),
            ),
          ),
          if (settings.dailySummaryEnabled)
            ListTile(
              leading: const Icon(Icons.schedule),
              title: const Text(S.dailySummaryTime),
              subtitle: Text(Fmt.minutes(settings.dailySummaryMinutes)),
              onTap: () async {
                final picked = await pickMinutes(
                  context,
                  initialMinutes: settings.dailySummaryMinutes,
                );
                if (picked == null) return;
                await notifier.change(
                  (value) => value.copyWith(dailySummaryMinutes: picked),
                );
              },
            ),
          const Divider(),
          _SectionLabel(S.workloadSettings),
          ListTile(
            leading: const Icon(Icons.local_fire_department_outlined),
            title: const Text(S.workloadCount),
            subtitle: Text('${settings.workloadCount}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: settings.workloadCount <= 1
                      ? null
                      : () => notifier.change(
                          (value) => value.copyWith(
                            workloadCount: value.workloadCount - 1,
                          ),
                        ),
                  icon: const Icon(Icons.remove_circle_outline),
                  tooltip: S.workloadCount,
                ),
                IconButton(
                  onPressed: () => notifier.change(
                    (value) => value.copyWith(
                      workloadCount: value.workloadCount + 1,
                    ),
                  ),
                  icon: const Icon(Icons.add_circle_outline),
                  tooltip: S.workloadCount,
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.date_range_outlined),
            title: const Text(S.workloadWindow),
            subtitle: Text('${settings.workloadWindowDays}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: settings.workloadWindowDays <= 1
                      ? null
                      : () => notifier.change(
                          (value) => value.copyWith(
                            workloadWindowDays: value.workloadWindowDays - 1,
                          ),
                        ),
                  icon: const Icon(Icons.remove_circle_outline),
                  tooltip: S.workloadWindow,
                ),
                IconButton(
                  onPressed: () => notifier.change(
                    (value) => value.copyWith(
                      workloadWindowDays: value.workloadWindowDays + 1,
                    ),
                  ),
                  icon: const Icon(Icons.add_circle_outline),
                  tooltip: S.workloadWindow,
                ),
              ],
            ),
          ),
          const Divider(),
          _SectionLabel(S.backup),
          ListTile(
            leading: const Icon(Icons.save_alt_outlined),
            title: const Text(S.exportData),
            subtitle: const Text(S.exportHelp),
            onTap: () => context.push('/backup'),
          ),
          const Divider(),
          _SectionLabel(S.about),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(S.aboutBody, style: theme.textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

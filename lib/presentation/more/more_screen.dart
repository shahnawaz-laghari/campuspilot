import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/app_settings.dart';
import '../providers.dart';
import '../strings.dart';

class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider).value ?? const AppSettings();

    return Scaffold(
      appBar: AppBar(title: const Text(S.moreTitle)),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.task_alt_outlined),
            title: const Text(S.allTasks),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/tasks'),
          ),
          ListTile(
            leading: const Icon(Icons.done_all),
            title: const Text(S.completedTasks),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/tasks/completed'),
          ),
          ListTile(
            leading: const Icon(Icons.school_outlined),
            title: const Text(S.examsTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/exams'),
          ),
          ListTile(
            leading: const Icon(Icons.calendar_view_month_outlined),
            title: const Text(S.semestersTitle),
            subtitle: const Text(S.semesterDates),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/semesters'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text(S.settingsTitle),
            subtitle: Text(
              '${S.reminderTime}: ${_minutes(settings.reminderTime)}',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings'),
          ),
          ListTile(
            leading: const Icon(Icons.cloud_off_outlined),
            title: const Text(S.backup),
            subtitle: const Text(S.exportHelp),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/backup'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text(S.about),
            subtitle: const Text(S.aboutBody),
          ),
        ],
      ),
    );
  }

  static String _minutes(int minutes) {
    final h = (minutes ~/ 60) % 24;
    final m = minutes % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
  }
}

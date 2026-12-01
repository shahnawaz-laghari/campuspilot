import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers.dart';
import '../strings.dart';
import '../widgets/empty_state.dart';
import 'course_files_tab.dart';
import 'course_settings_tab.dart';
import 'course_tasks_tab.dart';

class CourseDetailScreen extends ConsumerWidget {
  const CourseDetailScreen({super.key, required this.courseId});

  final int courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final course = ref.watch(coursesByIdProvider)[courseId];
    if (course == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(message: S.noCoursesYet),
      );
    }

    final scheme = Theme.of(context).colorScheme;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            course.code,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          actions: [
            IconButton(
              onPressed: () => context.push('/courses/${course.id}/edit'),
              icon: const Icon(Icons.edit_rounded),
              tooltip: S.edit,
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: Container(
              decoration: BoxDecoration(
                color: scheme.surface,
                border: Border(
                  bottom: BorderSide(
                    color: scheme.outlineVariant.withValues(alpha: 0.5),
                  ),
                ),
              ),
              child: TabBar(
                isScrollable: true,
                indicatorWeight: 3,
                indicatorColor: scheme.primary,
                labelColor: scheme.primary,
                unselectedLabelColor: scheme.onSurfaceVariant,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
                tabs: const [
                  Tab(text: S.tasksTab),
                  Tab(text: S.settingsTab),
                  Tab(text: S.filesTab),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            CourseTasksTab(course: course),
            CourseSettingsTab(course: course),
            CourseFilesTab(course: course),
          ],
        ),
      ),
    );
  }
}

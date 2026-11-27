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

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(course.code),
          actions: [
            IconButton(
              onPressed: () => context.push('/courses/${course.id}/edit'),
              icon: const Icon(Icons.edit_outlined),
              tooltip: S.edit,
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: S.tasksTab),
              Tab(text: S.settingsTab),
              Tab(text: S.filesTab),
            ],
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

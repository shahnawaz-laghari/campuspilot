import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../attendance/attendance_tab.dart';
import '../grades/grades_tab.dart';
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
      length: 5,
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
              Tab(text: S.gradesTab),
              Tab(text: S.attendanceTab),
              Tab(text: S.settingsTab),
              Tab(text: S.filesTab),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            CourseTasksTab(course: course),
            GradesTab(course: course),
            AttendanceTab(course: course),
            CourseSettingsTab(course: course),
            CourseFilesTab(course: course),
          ],
        ),
      ),
    );
  }
}

/// Shared header used by the course tabs.
class CourseHeader extends StatelessWidget {
  const CourseHeader({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(course.name, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 2),
          Text(
            '${course.code} · ${course.creditHours.toStringAsFixed(1)} credits'
            '${course.archived ? ' · ${S.archivedCourses}' : ''}',
          ),
        ],
      ),
    );
  }
}

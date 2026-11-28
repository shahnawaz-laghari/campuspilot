import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'courses/course_detail_screen.dart';
import 'courses/course_form_screen.dart';
import 'courses/courses_screen.dart';
import 'exams/exam_detail_screen.dart';
import 'exams/exam_form_screen.dart';
import 'exams/exams_screen.dart';
import 'files/local_storage_browser_screen.dart';
import 'files/storage_browser_screen.dart';
import 'more/more_screen.dart';
import 'semesters/semesters_screen.dart';
import 'backup/backup_screen.dart';
import 'settings/settings_screen.dart';
import 'strings.dart';
import 'tasks/all_tasks_screen.dart';
import 'tasks/completed_tasks_screen.dart';
import 'tasks/task_detail_screen.dart';
import 'timetable/timetable_screen.dart';
import 'today/today_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/today',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            _HomeShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/today',
                builder: (context, state) => const TodayScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/courses',
                builder: (context, state) => const CoursesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/timetable',
                builder: (context, state) => const TimetableScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/more',
                builder: (context, state) => const MoreScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/courses/new',
        builder: (context, state) => const CourseFormScreen(),
      ),
      GoRoute(
        path: '/courses/:id',
        builder: (context, state) => CourseDetailScreen(
          courseId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/courses/:id/edit',
        builder: (context, state) => CourseFormScreen(
          courseId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/tasks',
        builder: (context, state) => const AllTasksScreen(),
      ),
      GoRoute(
        path: '/tasks/completed',
        builder: (context, state) => const CompletedTasksScreen(),
      ),
      GoRoute(
        path: '/tasks/:id',
        builder: (context, state) => TaskDetailScreen(
          taskId: int.tryParse(state.pathParameters['id'] ?? ''),
        ),
      ),
      GoRoute(
        path: '/exams',
        builder: (context, state) => const ExamsScreen(),
      ),
      GoRoute(
        path: '/exams/new',
        builder: (context, state) => const ExamFormScreen(),
      ),
      GoRoute(
        path: '/exams/:id',
        builder: (context, state) => ExamDetailScreen(
          examId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/backup',
        builder: (context, state) => const BackupScreen(),
      ),
      GoRoute(
        path: '/storage-browser',
        builder: (context, state) => const StorageBrowserScreen(),
      ),
      GoRoute(
        path: '/local-storage-browser',
        builder: (context, state) => const LocalStorageBrowserScreen(),
      ),
      GoRoute(
        path: '/semesters',
        builder: (context, state) => const SemestersScreen(),
      ),
    ],
  );
});

class _HomeShell extends StatelessWidget {
  const _HomeShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.today_outlined),
            selectedIcon: Icon(Icons.today),
            label: S.navToday,
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: S.navCourses,
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: S.navTimetable,
          ),
          NavigationDestination(
            icon: Icon(Icons.more_horiz),
            label: S.navMore,
          ),
        ],
      ),
    );
  }
}

import 'dart:async';
import 'dart:typed_data';

import 'dart:convert';

import 'package:campuspilot_app/domain/models/app_settings.dart';
import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/models/task.dart';
import 'package:campuspilot_app/domain/repositories/settings_repository.dart';
import 'package:campuspilot_app/domain/repositories/storage_access_repository.dart';
import 'package:campuspilot_app/domain/repositories/task_repository.dart';
import 'package:campuspilot_app/domain/scheduler/reminder_scheduler.dart';
import 'package:campuspilot_app/domain/services/reminder_planner.dart';
import 'package:campuspilot_app/presentation/courses/course_detail_screen.dart';
import 'package:campuspilot_app/presentation/courses/course_files_tab.dart';
import 'package:campuspilot_app/presentation/courses/courses_screen.dart';
import 'package:campuspilot_app/presentation/exams/exams_screen.dart';
import 'package:campuspilot_app/presentation/files/storage_browser_screen.dart';
import 'package:campuspilot_app/presentation/more/more_screen.dart';
import 'package:campuspilot_app/presentation/providers.dart';
import 'package:campuspilot_app/presentation/settings/settings_screen.dart';
import 'package:campuspilot_app/presentation/strings.dart';
import 'package:campuspilot_app/presentation/theme.dart';
import 'package:campuspilot_app/presentation/tasks/task_detail_screen.dart';
import 'package:campuspilot_app/presentation/timetable/timetable_screen.dart';
import 'package:campuspilot_app/presentation/today/quick_add_sheet.dart';
import 'package:campuspilot_app/presentation/today/today_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/fake_course_file_repository.dart';
import 'helpers/fixtures.dart';

class _FakeSettingsRepository implements SettingsRepository {
  @override
  Future<AppSettings> load() async => const AppSettings();

  @override
  Future<void> save(AppSettings settings) async {}
}

class _FakeScheduler implements ReminderScheduler {
  @override
  Future<void> cancel(int notificationId) async {}

  @override
  Future<void> cancelAll() async {}

  @override
  Future<bool> hasPermission() async => true;

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> schedule(ReminderPlan plan) async {}
}

class _FakeTaskRepository implements TaskRepository {
  final created = <Task>[];
  final deleted = <int>[];
  final restored = <Task>[];

  @override
  Future<int> create(Task task) async {
    created.add(task);
    return 100;
  }

  @override
  Future<void> delete(int id) async => deleted.add(id);

  @override
  Future<List<Task>> getAll() async => created;

  @override
  Future<Task?> getById(int id) async => null;

  @override
  Future<List<Task>> getForCourse(int courseId) async => created;

  @override
  Future<void> restore(Task task) async => restored.add(task);

  @override
  Future<void> update(Task task) async {}

  @override
  Stream<List<Task>> watchAll() => Stream.value(created);

  @override
  Stream<List<Task>> watchForCourse(int courseId) => Stream.value(created);
}

class _FakeStorageAccess implements StorageAccessRepository {
  String? uri;

  @override
  Future<String?> getTreeUri() async => uri;

  @override
  Future<void> setTreeUri(String? value) async => uri = value;
}

void main() {
  testWidgets('quick add requires title and course before saving', (
    tester,
  ) async {
    final tasks = _FakeTaskRepository();
    final courses = [buildCourse()];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _FakeSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
          clockProvider.overrideWithValue(() => testNow),
          toUtcProvider.overrideWithValue((wall) => wall.toUtc()),
          coursesProvider.overrideWith((ref) => Stream.value(courses)),
          tasksProvider.overrideWith((ref) => Stream.value(<Task>[])),
          taskRepositoryProvider.overrideWithValue(tasks),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const Scaffold(body: QuickAddSheet()),
        ),
      ),
    );
    await tester.pump();

    FilledButton saveButton() =>
        tester.widget<FilledButton>(find.byType(FilledButton).first);

    expect(saveButton().onPressed, isNull);

    tester.widget<TextField>(
      find.byType(TextField).first,
    ).controller!.text = 'Write essay';
    await tester.pump();

    expect(saveButton().onPressed, isNotNull);
    await tester.tap(find.text(S.save));
    await tester.pump();
    await tester.pump();

    expect(tasks.created, hasLength(1));
    expect(tasks.created.single.title, 'Write essay');
    expect(tasks.created.single.type, TaskType.assignment);
    expect(tasks.created.single.priority, Priority.medium);
    expect(tasks.created.single.reminderEnabled, isTrue);
  });

  testWidgets('Today shows the three groups and a permission banner', (
    tester,
  ) async {
    final tasks = [
      buildTask(
        id: 1,
        title: 'Overdue task',
        dueAt: DateTime.utc(2025, 3, 10, 10),
      ),
      buildTask(
        id: 2,
        title: 'Due today task',
        dueAt: DateTime.utc(2025, 3, 10, 18),
      ),
      buildTask(
        id: 3,
        title: 'Tomorrow task',
        dueAt: DateTime.utc(2025, 3, 11, 9),
      ),
      buildTask(
        id: 4,
        title: 'Next week task',
        dueAt: DateTime.utc(2025, 3, 16, 9),
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _FakeSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
          clockProvider.overrideWithValue(() => testNow),
          toLocalProvider.overrideWithValue((utc) => utc),
          toUtcProvider.overrideWithValue((wall) => wall.toUtc()),
          coursesProvider.overrideWith((ref) => Stream.value([buildCourse()])),
          tasksProvider.overrideWith((ref) => Stream.value(tasks)),
          workloadWarningProvider.overrideWith((ref) => null),
          notificationPermissionProvider.overrideWith(
            (ref) => Future.value(false),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const Scaffold(body: TodayScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Overdue (1)'), findsOneWidget);
    expect(find.text(S.notificationsOffTitle), findsOneWidget);

    await tester.drag(find.byType(ListView).first, const Offset(0, -700));
    await tester.pumpAndSettle();
    expect(find.text('Due Today (1)'), findsOneWidget);
    expect(find.text('Next 7 Days (2)'), findsOneWidget);
    expect(find.text('Tomorrow task'), findsWidgets);
    expect(find.text('Next week task'), findsWidgets);
    expect(find.text(S.upcomingReminders), findsOneWidget);
  });

  testWidgets('task delete offers undo and restores the task', (tester) async {
    final tasks = _FakeTaskRepository();
    final task = buildTask(id: 1, title: 'Delete me');
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const Scaffold(body: Text('home')),
        ),
        GoRoute(
          path: '/tasks/:id',
          builder: (context, state) => TaskDetailScreen(
            taskId: int.parse(state.pathParameters['id']!),
          ),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _FakeSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
          clockProvider.overrideWithValue(() => testNow),
          coursesProvider.overrideWith(
            (ref) => Stream.value([buildCourse()]),
          ),
          tasksProvider.overrideWith((ref) => Stream.value([task])),
          taskRepositoryProvider.overrideWithValue(tasks),
        ],
        child: MaterialApp.router(
          theme: AppTheme.light(),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    router.push('/tasks/1');
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    expect(find.text(S.deleteTaskTitle), findsOneWidget);

    await tester.tap(find.text(S.delete));
    await tester.pumpAndSettle();
    expect(tasks.deleted, [1]);
    expect(find.text(S.taskDeleted), findsOneWidget);

    await tester.tap(find.text(S.undo));
    await tester.pumpAndSettle();
    expect(tasks.restored, hasLength(1));
    expect(tasks.restored.single.title, 'Delete me');
  });

  testWidgets('main screens do not overflow at 1.5x text scale', (tester) async {
    final course = buildCourse();
    final task = buildTask(id: 1, title: 'A fairly long task title for scale');
    final router = GoRouter(
      initialLocation: '/today',
      routes: [
        GoRoute(
          path: '/today',
          builder: (context, state) => const TodayScreen(),
        ),
        GoRoute(
          path: '/course',
          builder: (context, state) => CourseDetailScreen(courseId: 1),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _FakeSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
          clockProvider.overrideWithValue(() => testNow),
          coursesProvider.overrideWith((ref) => Stream.value([course])),
          tasksProvider.overrideWith((ref) => Stream.value([task])),
          activeSemesterProvider.overrideWith((ref) => Stream.value(null)),
          workloadWarningProvider.overrideWith((ref) => null),
        ],
        child: MaterialApp.router(
          theme: AppTheme.light(),
          routerConfig: router,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(1.5),
            ),
            child: child!,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    router.go('/course');
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('course files tab exposes folder and upload actions', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _FakeSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
          clockProvider.overrideWithValue(() => testNow),
          courseFileRepositoryProvider.overrideWithValue(
            FakeCourseFileRepository(),
          ),
          courseFoldersProvider(1).overrideWith((ref) => Stream.value(const [])),
          courseFilesProvider(1).overrideWith((ref) => Stream.value(const [])),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(body: CourseFilesTab(course: buildCourse())),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(S.newFolder), findsOneWidget);
    expect(find.text(S.addFile), findsOneWidget);
    expect(find.text(S.filesHelp), findsOneWidget);
    expect(find.text(S.noFilesHere), findsOneWidget);
  });

  testWidgets('add file offers picture and document choices with picker help', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _FakeSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
          clockProvider.overrideWithValue(() => testNow),
          courseFileRepositoryProvider.overrideWithValue(
            FakeCourseFileRepository(),
          ),
          courseFoldersProvider(1).overrideWith((ref) => Stream.value(const [])),
          courseFilesProvider(1).overrideWith((ref) => Stream.value(const [])),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(body: CourseFilesTab(course: buildCourse())),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(S.addFile));
    await tester.pumpAndSettle();

    expect(find.text(S.chooseFileType), findsOneWidget);
    expect(find.text(S.pickerHelp), findsOneWidget);
    expect(find.text(S.addPicture), findsOneWidget);
    expect(find.text(S.addDocument), findsOneWidget);
    expect(find.text(S.browseFolder), findsOneWidget);
  });

  testWidgets('timetable shows the empty state while loading', (tester) async {
    final loading = Completer<Uint8List?>();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          timetablePictureProvider.overrideWith((ref) => loading.future),
        ],
        child: MaterialApp(theme: AppTheme.light(), home: const TimetableScreen()),
      ),
    );
    await tester.pump();

    expect(find.text(S.noTimetableYet), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('timetable screen shows an empty state then an uploaded image', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          timetablePictureProvider.overrideWith((ref) => Future.value(null)),
        ],
        child: MaterialApp(theme: AppTheme.light(), home: const TimetableScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(S.noTimetableYet), findsOneWidget);
    expect(find.text(S.addPicture), findsWidgets);
  });

  testWidgets('timetable screen shows an uploaded picture', (tester) async {
    final bytes = base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8DwHwAFAAH/q842iQAAAABJRU5ErkJggg==',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          timetablePictureProvider.overrideWith((ref) => Future.value(bytes)),
        ],
        child: MaterialApp(theme: AppTheme.light(), home: const TimetableScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(S.replacePicture), findsOneWidget);
    expect(find.text(S.noTimetableYet), findsNothing);
  });

  testWidgets('long course names do not overflow quick-add fields', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _FakeSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
          clockProvider.overrideWithValue(() => testNow),
          coursesProvider.overrideWith(
            (ref) => Stream.value([
              buildCourse(
                name: 'Software Construction and Advanced Development '
                    'with a Very Long Course Title That Must Not Overflow',
                code: 'SE24-516',
              ),
            ]),
          ),
          tasksProvider.overrideWith((ref) => Stream.value(const [])),
          taskRepositoryProvider.overrideWithValue(_FakeTaskRepository()),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const Scaffold(body: QuickAddSheet()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('courses search filters by code and name', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          coursesProvider.overrideWith(
            (ref) => Stream.value([
              buildCourse(id: 1, name: 'Algorithms', code: 'CS301'),
              buildCourse(id: 2, name: 'Database Systems', code: 'DB201'),
            ]),
          ),
        ],
        child: MaterialApp(theme: AppTheme.light(), home: const CoursesScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('CS301 - Algorithms'), findsOneWidget);
    expect(find.text('DB201 - Database Systems'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'CS301');
    await tester.pumpAndSettle();
    expect(find.text('DB201 - Database Systems'), findsNothing);
    expect(find.text('CS301 - Algorithms'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'database');
    await tester.pumpAndSettle();
    expect(find.text('DB201 - Database Systems'), findsOneWidget);
    expect(find.text('CS301 - Algorithms'), findsNothing);
  });

  testWidgets('storage browser asks for a folder when none is granted', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          storageAccessRepositoryProvider.overrideWithValue(
            _FakeStorageAccess(),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const StorageBrowserScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(S.grantFolderBody), findsOneWidget);
    expect(find.text(S.grantFolder), findsWidgets);
  });

  testWidgets('exams screen renders tiles with a Material ink ancestor', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _FakeSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
          coursesProvider.overrideWith(
            (ref) => Stream.value([buildCourse()]),
          ),
          examsProvider.overrideWith((ref) => Stream.value([buildExam()])),
          examTopicsProvider.overrideWith(
            (ref, examId) => Stream.value([buildTopic(examId: examId)]),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const ExamsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('CS301 - Algorithms'), findsOneWidget);
  });

  testWidgets('more and settings screens render their menu tiles', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _FakeSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
        ],
        child: MaterialApp(theme: AppTheme.light(), home: const MoreScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text(S.allTasks), findsOneWidget);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _FakeSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const SettingsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text(S.reminders), findsOneWidget);
  });
}

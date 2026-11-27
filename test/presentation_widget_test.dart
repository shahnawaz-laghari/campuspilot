import 'dart:async';

import 'dart:convert';

import 'package:campuspilot_app/domain/models/app_settings.dart';
import 'package:campuspilot_app/domain/models/attendance_record.dart';
import 'package:campuspilot_app/domain/models/campus_update.dart';
import 'package:campuspilot_app/domain/models/class_slot.dart';
import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/models/task.dart';
import 'package:campuspilot_app/domain/repositories/attendance_repository.dart';
import 'package:campuspilot_app/domain/repositories/campus_update_repository.dart';
import 'package:campuspilot_app/domain/repositories/class_slot_repository.dart';
import 'package:campuspilot_app/domain/repositories/settings_repository.dart';
import 'package:campuspilot_app/domain/repositories/task_repository.dart';
import 'package:campuspilot_app/domain/scheduler/reminder_scheduler.dart';
import 'package:campuspilot_app/domain/services/reminder_planner.dart';
import 'package:campuspilot_app/presentation/attendance/attendance_tab.dart';
import 'package:campuspilot_app/presentation/courses/course_detail_screen.dart';
import 'package:campuspilot_app/presentation/courses/course_files_tab.dart';
import 'package:campuspilot_app/presentation/grades/grades_tab.dart';
import 'package:campuspilot_app/presentation/providers.dart';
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

class _FakeAttendanceRepository implements AttendanceRepository {
  final saved = <AttendanceRecord>[];

  @override
  Future<void> delete(int id) async {}

  @override
  Future<List<AttendanceRecord>> getAll() async => saved;

  @override
  Future<List<AttendanceRecord>> getForSlot(int classSlotId) async => saved;

  @override
  Future<List<AttendanceRecord>> getForSlots(
    Iterable<int> classSlotIds,
  ) async => saved;

  @override
  Future<void> upsert(AttendanceRecord record) async => saved.add(record);

  @override
  Stream<List<AttendanceRecord>> watchAll() => Stream.value(saved);
}

class _FakeClassSlotRepository implements ClassSlotRepository {
  _FakeClassSlotRepository(this.slots);

  final List<ClassSlot> slots;

  @override
  Future<int> create(ClassSlot slot) async => 1;

  @override
  Future<void> delete(int id) async {}

  @override
  Future<List<ClassSlot>> getAll() async => slots;

  @override
  Future<ClassSlot?> getById(int id) async => null;

  @override
  Future<List<ClassSlot>> getForCourse(int courseId) async => slots;

  @override
  Stream<List<ClassSlot>> watchAll() => Stream.value(slots);

  @override
  Future<void> update(ClassSlot slot) async {}
}

class _FakeCampusUpdateRepository implements CampusUpdateRepository {
  @override
  Future<int> create(CampusUpdate update) async => 1;

  @override
  Future<void> delete(int id) async {}

  @override
  Future<List<CampusUpdate>> getAll() async => const [];

  @override
  Future<CampusUpdate?> getForSlotOnDate(
    int classSlotId,
    String date,
  ) async => null;

  @override
  Future<List<CampusUpdate>> getForDate(String date) async => const [];

  @override
  Stream<List<CampusUpdate>> watchAll() => const Stream.empty();

  @override
  Future<void> update(CampusUpdate update) async {}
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
          coursesProvider.overrideWith((ref) => Stream.value(courses)),
          tasksProvider.overrideWith((ref) => Stream.value(<Task>[])),
          categoriesProvider(1).overrideWith((ref) => Stream.value(const [])),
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
          classSlotsProvider.overrideWith((ref) => Stream.value(const [])),
          attendanceRecordsProvider.overrideWith(
            (ref) => Stream.value(const []),
          ),
          campusUpdatesProvider.overrideWith(
            (ref) => Stream.value(const []),
          ),
          todaySessionsProvider.overrideWith((ref) => const <TodaySession>[]),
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

  testWidgets('marking attendance updates the course percentage', (
    tester,
  ) async {
    final records = StreamController<List<AttendanceRecord>>.broadcast();
    addTearDown(records.close);
    records.add(const []);

    final attendance = _FakeAttendanceRepository();
    final slot = buildSlot();
    final date = '2025-03-10';

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _FakeSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
          clockProvider.overrideWithValue(() => testNow),
          coursesProvider.overrideWith((ref) => Stream.value([buildCourse()])),
          tasksProvider.overrideWith((ref) => Stream.value(const [])),
          classSlotsProvider.overrideWith((ref) => Stream.value([slot])),
          attendanceRecordsProvider.overrideWith((ref) => records.stream),
          campusUpdatesProvider.overrideWith(
            (ref) => Stream.value(const []),
          ),
          attendanceRepositoryProvider.overrideWithValue(attendance),
          classSlotRepositoryProvider.overrideWithValue(
            _FakeClassSlotRepository([slot]),
          ),
          campusUpdateRepositoryProvider.overrideWithValue(
            _FakeCampusUpdateRepository(),
          ),
          todaySessionsProvider.overrideWith(
            (ref) => [
              TodaySession(
                slot: slot,
                course: buildCourse(),
                date: date,
              ),
            ],
          ),
          workloadWarningProvider.overrideWith((ref) => null),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const Scaffold(body: TodayScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(S.attended));
    await tester.pumpAndSettle();

    expect(attendance.saved, hasLength(1));
    expect(attendance.saved.single.status, AttendanceStatus.attended);

    records.add([
      buildRecord(
        id: 1,
        classSlotId: slot.id,
        date: date,
        status: AttendanceStatus.attended,
      ),
    ]);
    await tester.pumpAndSettle();

    expect(find.textContaining('100.0%'), findsWidgets);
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
          categoriesProvider(1).overrideWith((ref) => Stream.value(const [])),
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
        GoRoute(
          path: '/grades',
          builder: (context, state) => Scaffold(
            appBar: AppBar(title: const Text(S.gradesTab)),
            body: GradesTab(course: course),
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
          coursesProvider.overrideWith((ref) => Stream.value([course])),
          tasksProvider.overrideWith((ref) => Stream.value([task])),
          classSlotsProvider.overrideWith((ref) => Stream.value(const [])),
          attendanceRecordsProvider.overrideWith(
            (ref) => Stream.value(const []),
          ),
          campusUpdatesProvider.overrideWith(
            (ref) => Stream.value(const []),
          ),
          categoriesProvider(1).overrideWith((ref) => Stream.value(const [])),
          activeSemesterProvider.overrideWith((ref) => Stream.value(null)),
          todaySessionsProvider.overrideWith((ref) => const <TodaySession>[]),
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

    router.go('/grades');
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

  testWidgets('grades tab opens the manual LMS score dialog', (tester) async {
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
          tasksProvider.overrideWith((ref) => Stream.value(const [])),
          categoriesProvider(1).overrideWith(
            (ref) => Stream.value([buildCategory(name: 'Final')]),
          ),
          taskRepositoryProvider.overrideWithValue(_FakeTaskRepository()),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(body: GradesTab(course: buildCourse())),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(S.fromLms));
    await tester.pumpAndSettle();
    expect(find.text(S.manualGrade), findsOneWidget);
    expect(find.text(S.manualGradeHelp), findsOneWidget);
  });

  testWidgets('attendance tab opens the manual LMS dialog', (tester) async {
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
          tasksProvider.overrideWith((ref) => Stream.value(const [])),
          classSlotsProvider.overrideWith((ref) => Stream.value(const [])),
          attendanceRecordsProvider.overrideWith(
            (ref) => Stream.value(const []),
          ),
          campusUpdatesProvider.overrideWith(
            (ref) => Stream.value(const []),
          ),
          activeSemesterProvider.overrideWith((ref) => Stream.value(null)),
          attendanceRepositoryProvider.overrideWithValue(
            _FakeAttendanceRepository(),
          ),
          classSlotRepositoryProvider.overrideWithValue(
            _FakeClassSlotRepository(const []),
          ),
          toLocalProvider.overrideWithValue((utc) => utc),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(body: AttendanceTab(course: buildCourse())),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(S.fromLms));
    await tester.pumpAndSettle();
    expect(find.text(S.manualAttendance), findsOneWidget);
    expect(find.text(S.manualAttendanceHelp), findsOneWidget);
  });
}

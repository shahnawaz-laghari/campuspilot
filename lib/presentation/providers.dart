import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

import '../data/database.dart';
import '../data/file_storage.dart';
import '../data/repositories/backup_repository.dart';
import '../data/repositories/course_file_repository.dart';
import '../data/repositories/course_repository.dart';
import '../data/repositories/exam_repository.dart';
import '../data/repositories/semester_repository.dart';
import '../data/repositories/storage_access_repository.dart';
import '../data/repositories/task_repository.dart';
import '../data/repositories/timetable_repository.dart';
import '../data/settings_store.dart';
import '../domain/models/app_settings.dart';
import '../domain/models/course.dart';
import '../domain/models/course_file.dart';
import '../domain/models/course_folder.dart';
import '../domain/models/enums.dart';
import '../domain/models/exam.dart';
import '../domain/models/exam_topic.dart';
import '../domain/models/semester.dart';
import '../domain/models/task.dart';
import '../domain/repositories/backup_repository.dart';
import '../domain/repositories/course_file_repository.dart';
import '../domain/repositories/course_repository.dart';
import '../domain/repositories/exam_repository.dart';
import '../domain/repositories/semester_repository.dart';
import '../domain/repositories/settings_repository.dart';
import '../domain/repositories/storage_access_repository.dart';
import '../domain/repositories/task_repository.dart';
import '../domain/repositories/timetable_repository.dart';
import '../domain/scheduler/reminder_scheduler.dart';
import '../domain/services/reminder_planner.dart';
import '../domain/services/today_grouper.dart';
import '../domain/services/workload_checker.dart';

// Infrastructure -----------------------------------------------------------

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider not overridden'),
);

final reminderSchedulerProvider = Provider<ReminderScheduler>(
  (ref) => throw UnimplementedError('reminderSchedulerProvider not overridden'),
);

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase.file();
  ref.onDispose(database.close);
  return database;
});

final clockProvider = Provider<DateTime Function()>(
  (ref) => () => DateTime.now().toUtc(),
);

final toLocalProvider = Provider<DateTime Function(DateTime)>(
  (ref) => (utc) => utc.toLocal(),
);

final toUtcProvider = Provider<DateTime Function(DateTime)>(
  (ref) => (wall) => tz.TZDateTime(
    tz.local,
    wall.year,
    wall.month,
    wall.day,
    wall.hour,
    wall.minute,
  ).toUtc(),
);

final notificationPermissionProvider = FutureProvider<bool>((ref) async {
  try {
    return await ref.watch(reminderSchedulerProvider).hasPermission();
  } on Object {
    // Treat a failed permission query as denied so the in-app fallback is
    // always visible (same policy as ReminderCoordinator.hasPermission).
    return false;
  }
});

// Repositories --------------------------------------------------------------

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SharedPrefsSettingsRepository(ref.watch(sharedPreferencesProvider)),
);

final storageAccessRepositoryProvider = Provider<StorageAccessRepository>((ref) {
  return SharedPrefsStorageAccessRepository(
    ref.watch(sharedPreferencesProvider),
  );
});

final semesterRepositoryProvider = Provider<SemesterRepository>(
  (ref) => DriftSemesterRepository(ref.watch(databaseProvider)),
);

final courseRepositoryProvider = Provider<CourseRepository>(
  (ref) => DriftCourseRepository(ref.watch(databaseProvider)),
);

final taskRepositoryProvider = Provider<TaskRepository>(
  (ref) => DriftTaskRepository(ref.watch(databaseProvider)),
);

final examRepositoryProvider = Provider<ExamRepository>(
  (ref) => DriftExamRepository(ref.watch(databaseProvider)),
);

final backupRepositoryProvider = Provider<BackupRepository>((ref) {
  return DriftBackupRepository(
    ref.watch(databaseProvider),
    ref.watch(settingsRepositoryProvider),
  );
});

final fileStorageProvider = Provider<FileStorage>((ref) => LocalFileStorage());

final courseFileRepositoryProvider = Provider<CourseFileRepository>((ref) {
  return DriftCourseFileRepository(
    ref.watch(databaseProvider),
    ref.watch(fileStorageProvider),
  );
});

final timetableRepositoryProvider = Provider<TimetableRepository>((ref) {
  return LocalTimetableRepository(ref.watch(fileStorageProvider));
});

// Settings ------------------------------------------------------------------

final settingsProvider =
    AsyncNotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);

class SettingsNotifier extends AsyncNotifier<AppSettings> {
  @override
  Future<AppSettings> build() => ref.watch(settingsRepositoryProvider).load();

  Future<void> change(AppSettings Function(AppSettings current) update) async {
    final current = state.value ?? const AppSettings();
    final next = update(current);
    state = AsyncValue.data(next);
    await ref.read(settingsRepositoryProvider).save(next);
  }
}

// Data streams --------------------------------------------------------------

final semestersProvider = StreamProvider<List<Semester>>(
  (ref) => ref.watch(semesterRepositoryProvider).watchAll(),
);

final activeSemesterProvider = StreamProvider<Semester?>((ref) {
  return ref.watch(semesterRepositoryProvider).watchAll().map((semesters) {
    for (final semester in semesters) {
      if (semester.isActive) return semester;
    }
    return null;
  });
});

final coursesProvider = StreamProvider<List<Course>>((ref) async* {
  final semester = await ref.watch(activeSemesterProvider.future);
  if (semester == null) {
    yield const <Course>[];
    return;
  }
  yield* ref.watch(courseRepositoryProvider).watchForSemester(semester.id);
});

final tasksProvider = StreamProvider<List<Task>>(
  (ref) => ref.watch(taskRepositoryProvider).watchAll(),
);

final examsProvider = StreamProvider<List<Exam>>(
  (ref) => ref.watch(examRepositoryProvider).watchAll(),
);

final examTopicsProvider = StreamProvider.family<List<ExamTopic>, int>((
  ref,
  examId,
) {
  return ref.watch(examRepositoryProvider).watchTopics(examId);
});

final courseFoldersProvider =
    StreamProvider.family<List<CourseFolder>, int>((ref, courseId) {
      return ref
          .watch(courseFileRepositoryProvider)
          .watchFolders(courseId);
    });

final courseFilesProvider = StreamProvider.family<List<CourseFile>, int>((
  ref,
  courseId,
) {
  return ref.watch(courseFileRepositoryProvider).watchFiles(courseId);
});

final timetablePictureProvider = FutureProvider<Uint8List?>((ref) {
  return ref.watch(timetableRepositoryProvider).load();
});

// Derived state -------------------------------------------------------------

final coursesByIdProvider = Provider<Map<int, Course>>((ref) {
  final courses = ref.watch(coursesProvider).value ?? const <Course>[];
  return {for (final course in courses) course.id: course};
});

final todayGroupsProvider = Provider<TodayGroups>((ref) {
  final tasks = ref.watch(tasksProvider).value ?? const <Task>[];
  return groupForToday(
    tasks,
    ref.watch(clockProvider)(),
    toLocal: ref.watch(toLocalProvider),
  );
});

final workloadWarningProvider = Provider<List<Task>?>((ref) {
  final tasks = ref.watch(tasksProvider).value ?? const <Task>[];
  final settings = ref.watch(settingsProvider).value ?? const AppSettings();
  return workloadWarning(
    tasks,
    settings.workloadCount,
    settings.workloadWindowDays,
    ref.watch(toLocalProvider),
  );
});

final upcomingRemindersProvider = Provider<List<ReminderPlan>>((ref) {
  final tasks = ref.watch(tasksProvider).value ?? const <Task>[];
  final settings = ref.watch(settingsProvider).value ?? const AppSettings();
  final now = ref.watch(clockProvider)();
  final toLocal = ref.watch(toLocalProvider);
  final toUtc = ref.watch(toUtcProvider);
  final plans = <ReminderPlan>[];
  for (final task in tasks) {
    if (task.status == TaskStatus.completed) continue;
    plans.addAll(
      planReminders(
        task,
        settings,
        now,
        toLocal: toLocal,
        toUtc: toUtc,
      ),
    );
  }
  plans.sort((a, b) => a.fireAtUtc.compareTo(b.fireAtUtc));
  return plans.take(10).toList();
});

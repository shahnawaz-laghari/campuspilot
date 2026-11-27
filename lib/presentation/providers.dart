import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

import '../data/database.dart';
import '../data/file_storage.dart';
import '../data/repositories/attendance_repository.dart';
import '../data/repositories/backup_repository.dart';
import '../data/repositories/campus_update_repository.dart';
import '../data/repositories/course_repository.dart';
import '../data/repositories/course_file_repository.dart';
import '../data/repositories/exam_repository.dart';
import '../data/repositories/semester_repository.dart';
import '../data/repositories/task_repository.dart';
import '../data/repositories/timetable_repository.dart';
import '../data/settings_store.dart';
import '../domain/models/app_settings.dart';
import '../domain/models/attendance_record.dart';
import '../domain/models/campus_update.dart';
import '../domain/models/class_slot.dart';
import '../domain/models/course.dart';
import '../domain/models/course_file.dart';
import '../domain/models/course_folder.dart';
import '../domain/models/enums.dart';
import '../domain/models/exam.dart';
import '../domain/models/exam_topic.dart';
import '../domain/models/grading_category.dart';
import '../domain/models/semester.dart';
import '../domain/models/task.dart';
import '../domain/repositories/attendance_repository.dart';
import '../domain/repositories/backup_repository.dart';
import '../domain/repositories/campus_update_repository.dart';
import '../domain/repositories/class_slot_repository.dart';
import '../domain/repositories/course_repository.dart';
import '../domain/repositories/course_file_repository.dart';
import '../domain/repositories/exam_repository.dart';
import '../domain/repositories/semester_repository.dart';
import '../domain/repositories/settings_repository.dart';
import '../domain/repositories/task_repository.dart';
import '../domain/repositories/timetable_repository.dart';
import '../domain/scheduler/reminder_scheduler.dart';
import '../domain/services/attendance_calculator.dart';
import '../domain/services/gpa_calculator.dart';
import '../domain/services/grade_calculator.dart';
import '../domain/services/local_date.dart';
import '../domain/services/reminder_planner.dart';
import '../domain/services/today_grouper.dart';
import '../domain/services/workload_checker.dart';

// ---------------------------------------------------------------------------
// Infrastructure
// ---------------------------------------------------------------------------

/// Overridden in `main.dart` after `SharedPreferences.getInstance()`.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider not overridden'),
);

/// Overridden in `main.dart` with the platform scheduler.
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

/// Converts a naive local wall-clock DateTime (fields correct, flagged UTC)
/// into a real UTC instant using the device's time zone.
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

/// Whether the OS allows notifications. Failures are treated as "allowed" so a
/// missing platform channel never blocks the UI.
final notificationPermissionProvider = FutureProvider<bool>((ref) async {
  try {
    return await ref.watch(reminderSchedulerProvider).hasPermission();
  } on Object {
    return true;
  }
});

// ---------------------------------------------------------------------------
// Repositories
// ---------------------------------------------------------------------------

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SharedPrefsSettingsRepository(ref.watch(sharedPreferencesProvider)),
);

final semesterRepositoryProvider = Provider<SemesterRepository>(
  (ref) => DriftSemesterRepository(ref.watch(databaseProvider)),
);

final courseRepositoryProvider = Provider<CourseRepository>(
  (ref) => DriftCourseRepository(ref.watch(databaseProvider)),
);

final gradingCategoryRepositoryProvider = Provider<GradingCategoryRepository>(
  (ref) => DriftGradingCategoryRepository(ref.watch(databaseProvider)),
);

final fileStorageProvider = Provider<FileStorage>(
  (ref) => LocalFileStorage(),
);

final courseFileRepositoryProvider = Provider<CourseFileRepository>((ref) {
  return DriftCourseFileRepository(
    ref.watch(databaseProvider),
    ref.watch(fileStorageProvider),
  );
});

final timetableRepositoryProvider = Provider<TimetableRepository>((ref) {
  return LocalTimetableRepository(ref.watch(fileStorageProvider));
});

final timetablePictureProvider = FutureProvider<Uint8List?>((ref) {
  return ref.watch(timetableRepositoryProvider).load();
});

final taskRepositoryProvider = Provider<TaskRepository>(
  (ref) => DriftTaskRepository(ref.watch(databaseProvider)),
);

final classSlotRepositoryProvider = Provider<ClassSlotRepository>(
  (ref) => DriftClassSlotRepository(ref.watch(databaseProvider)),
);

final attendanceRepositoryProvider = Provider<AttendanceRepository>(
  (ref) => DriftAttendanceRepository(ref.watch(databaseProvider)),
);

final campusUpdateRepositoryProvider = Provider<CampusUpdateRepository>(
  (ref) => DriftCampusUpdateRepository(ref.watch(databaseProvider)),
);

final examRepositoryProvider = Provider<ExamRepository>(
  (ref) => DriftExamRepository(ref.watch(databaseProvider)),
);

final backupRepositoryProvider = Provider<BackupRepository>(
  (ref) => DriftBackupRepository(
    ref.watch(databaseProvider),
    ref.watch(settingsRepositoryProvider),
  ),
);

// ---------------------------------------------------------------------------
// Settings
// ---------------------------------------------------------------------------

final settingsProvider =
    AsyncNotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);

class SettingsNotifier extends AsyncNotifier<AppSettings> {
  @override
  Future<AppSettings> build() =>
      ref.watch(settingsRepositoryProvider).load();

  Future<void> change(AppSettings Function(AppSettings current) update) async {
    final current = state.value ?? const AppSettings();
    final next = update(current);
    state = AsyncValue.data(next);
    await ref.read(settingsRepositoryProvider).save(next);
  }
}

// ---------------------------------------------------------------------------
// Data streams
// ---------------------------------------------------------------------------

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

final classSlotsProvider = StreamProvider<List<ClassSlot>>(
  (ref) => ref.watch(classSlotRepositoryProvider).watchAll(),
);

final attendanceRecordsProvider = StreamProvider<List<AttendanceRecord>>(
  (ref) => ref.watch(attendanceRepositoryProvider).watchAll(),
);

final campusUpdatesProvider = StreamProvider<List<CampusUpdate>>(
  (ref) => ref.watch(campusUpdateRepositoryProvider).watchAll(),
);

final examsProvider = StreamProvider<List<Exam>>(
  (ref) => ref.watch(examRepositoryProvider).watchAll(),
);

final categoriesProvider =
    StreamProvider.family<List<GradingCategory>, int>((ref, courseId) {
      return ref.watch(gradingCategoryRepositoryProvider).watchForCourse(
        courseId,
      );
    });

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

// ---------------------------------------------------------------------------
// Derived state
// ---------------------------------------------------------------------------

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

final attendanceSummaryProvider =
    Provider.family<AttendanceSummary, int>((ref, courseId) {
      final slots = (ref.watch(classSlotsProvider).value ?? const <ClassSlot>[])
          .where((slot) => slot.courseId == courseId)
          .map((slot) => slot.id)
          .toSet();
      final records =
          (ref.watch(attendanceRecordsProvider).value ??
                  const <AttendanceRecord>[])
              .where((record) => slots.contains(record.classSlotId))
              .toList();
      final course = ref.watch(coursesByIdProvider)[courseId];
      final settings =
          ref.watch(settingsProvider).value ?? const AppSettings();
      return summariseAttendance(
        records,
        threshold: course?.attendanceThreshold ?? 0.75,
        excusedCountsAsHeld: settings.excusedCountsAsHeld,
      );
    });

final gradeResultProvider = Provider.family<GradeResult, int>((ref, courseId) {
  final categories =
      ref.watch(categoriesProvider(courseId)).value ??
      const <GradingCategory>[];
  final tasks = (ref.watch(tasksProvider).value ?? const <Task>[])
      .where((task) => task.courseId == courseId)
      .toList();
  return runningGrade(categories, tasks);
});

final semesterGpaProvider = Provider<double?>((ref) {
  final courses = ref.watch(coursesProvider).value ?? const <Course>[];
  final scale =
      (ref.watch(settingsProvider).value ?? const AppSettings())
          .effectiveScale;
  final percentages = <CoursePercentage>[];
  for (final course in courses) {
    final result = ref.watch(gradeResultProvider(course.id));
    if (result is GradeOk) {
      percentages.add((
        percent: result.runningGrade,
        credits: course.creditHours,
      ));
    }
  }
  return semesterGpa(percentages, scale);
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

/// One concrete class occurrence today, including that date's update and
/// attendance record.
class TodaySession {
  const TodaySession({
    required this.slot,
    required this.course,
    required this.date,
    this.update,
    this.record,
  });

  final ClassSlot slot;
  final Course course;
  final String date;
  final CampusUpdate? update;
  final AttendanceRecord? record;

  int get startMinutes => update?.newStartMinutes ?? slot.startMinutes;
  int get endMinutes => update?.newEndMinutes ?? slot.endMinutes;
  bool get isCancelled =>
      update?.kind == CampusUpdateKind.cancelled ||
      record?.status == AttendanceStatus.cancelled;
  String? get displayRoom => update?.kind == CampusUpdateKind.roomChanged
      ? (update?.note ?? slot.room)
      : slot.room;
}

final todaySessionsProvider = Provider<List<TodaySession>>((ref) {
  final nowLocal = ref.watch(toLocalProvider)(ref.watch(clockProvider)());
  final date = encodeLocalDate(nowLocal);
  final courses = ref.watch(coursesByIdProvider);
  final slots = ref.watch(classSlotsProvider).value ?? const <ClassSlot>[];
  final updates =
      ref.watch(campusUpdatesProvider).value ?? const <CampusUpdate>[];
  final records =
      ref.watch(attendanceRecordsProvider).value ?? const <AttendanceRecord>[];

  final sessions = <TodaySession>[];
  for (final slot in slots) {
    if (slot.weekday != nowLocal.weekday) continue;
    final course = courses[slot.courseId];
    if (course == null) continue;

    CampusUpdate? update;
    for (final candidate in updates) {
      if (candidate.classSlotId == slot.id && candidate.date == date) {
        update = candidate;
        break;
      }
    }
    AttendanceRecord? record;
    for (final candidate in records) {
      if (candidate.classSlotId == slot.id && candidate.date == date) {
        record = candidate;
        break;
      }
    }
    sessions.add(
      TodaySession(
        slot: slot,
        course: course,
        date: date,
        update: update,
        record: record,
      ),
    );
  }
  sessions.sort((a, b) => a.startMinutes.compareTo(b.startMinutes));
  return sessions;
});

/// The configured attendance threshold as a friendly percentage string.
String thresholdLabel(double threshold) =>
    '${(threshold * 100).toStringAsFixed(0)}%';

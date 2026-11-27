# CampusPilot: Architecture

## 1. Layers and Dependency Direction

```
presentation (widgets, screens, providers)
      |  calls
      v
domain (models, services, repository interfaces)   <- pure Dart
      ^  implemented by
      |
data (drift database, repository implementations)
```

- `presentation` may import `domain` and Riverpod. It never imports `data` tables directly; it reaches storage only through repository providers.
- `domain` imports nothing from Flutter, drift or plugins.
- `data` imports `domain` (to implement its interfaces and map rows to domain models).
- `notifications` is a thin adapter implementing a domain interface `ReminderScheduler`.

## 2. Folder Structure

```
lib/
  main.dart
  app.dart                      # MaterialApp.router, theme, ProviderScope setup
  domain/
    models/
      semester.dart  course.dart  grading_category.dart  task.dart
      class_slot.dart  attendance_record.dart  campus_update.dart
      exam.dart  exam_topic.dart  app_settings.dart  grading_scale.dart
      enums.dart                # TaskType, TaskStatus, Priority, AttendanceStatus,
                                # ClassType, CampusUpdateKind, AttendanceLabel
    repositories/               # abstract classes only
      semester_repository.dart  course_repository.dart  task_repository.dart
      class_slot_repository.dart  attendance_repository.dart
      campus_update_repository.dart  exam_repository.dart
      settings_repository.dart  backup_repository.dart
    services/
      overdue_checker.dart
      today_grouper.dart
      task_filter.dart
      attendance_calculator.dart
      grade_calculator.dart
      gpa_calculator.dart
      workload_checker.dart
      reminder_planner.dart     # pure: task + settings + now -> list of ReminderPlan
      session_generator.dart    # class slots + dates -> concrete sessions
      task_validator.dart  course_validator.dart  backup_codec.dart
    scheduler/
      reminder_scheduler.dart   # abstract: schedule, cancel, cancelAll
  data/
    database.dart               # drift @DriftDatabase, tables, migrations
    tables.dart
    mappers.dart                # row <-> domain model
    repositories/               # drift implementations of every domain repository
    settings_store.dart         # shared_preferences implementation
  notifications/
    local_reminder_scheduler.dart   # flutter_local_notifications implementation
    notification_permission.dart
  presentation/
    strings.dart                # all UI text
    theme.dart
    router.dart
    providers.dart              # repository, service and state providers
    widgets/                    # shared widgets: StatusChip, EmptyState, ConfirmDialog
    today/  tasks/  courses/  attendance/  grades/  timetable/  exams/
    settings/  onboarding/  backup/
test/
  domain/                       # mirrors lib/domain/services
  data/                         # repository tests against in-memory drift
  presentation/                 # a few widget tests (quick add, today view)
  helpers/                      # fixtures and builders
```

## 3. Domain Models (immutable, with `copyWith`, `==`, `hashCode`)

All ids are `int` (drift auto-increment). All `DateTime` values are UTC.

| Model | Fields |
| --- | --- |
| Semester | id, name, startDate, endDate, isActive |
| Course | id, semesterId, name, code, creditHours (double), attendanceThreshold (double, default 0.75), targetGrade (double?, fraction), archived (bool) |
| GradingCategory | id, courseId, name, weight (double, percent 0-100) |
| Task | id, courseId, title, type, dueAt (UTC), priority, status, notes?, effortHours?, categoryId?, score?, maxScore?, reminderEnabled (bool, default true), createdAt, updatedAt, completedAt? |
| ClassSlot | id, courseId, weekday (1=Mon..7=Sun), startMinutes (from midnight), endMinutes, room?, type |
| AttendanceRecord | id, classSlotId, date (local calendar date as `YYYY-MM-DD` string), status (attended, absent, cancelled, excused). Unique on (classSlotId, date). |
| CampusUpdate | id, classSlotId?, taskId?, date, kind, note? |
| Exam | id, courseId, taskId, dueAt, room? |
| ExamTopic | id, examId, title, done |
| AppSettings | reminderTime (minutes from midnight), dailySummaryEnabled, dailySummaryMinutes, workloadCount, workloadWindowDays, excusedCountsAsHeld, gradingScale, onboardingDone |

A graded item score lives on `Task` (`categoryId`, `score`, `maxScore`). Tasks with no `categoryId` are not part of grade calculation.

## 4. Drift Schema Notes

- One table per model above, plus `grading_scale_entries` if the scale is stored in drift, or serialise it as JSON in `shared_preferences` (preferred, simpler).
- Foreign keys on with `ON DELETE CASCADE` from Semester to Course, Course to GradingCategory, Task, ClassSlot; ClassSlot to AttendanceRecord and CampusUpdate; Exam to ExamTopic. Enable with `PRAGMA foreign_keys = ON` in `beforeOpen`.
- Index `tasks(dueAt)`, `tasks(courseId)`, `tasks(status)`, and `attendance_records(classSlotId, date)` (unique).
- Dates: use drift `dateTime()` (stored as unix seconds); always write UTC.
- Set `schemaVersion = 1` and keep a `MigrationStrategy` ready.
- Use `NativeDatabase.memory()` in tests.

## 5. Domain Service Signatures

```dart
// All pure; "now" is always a parameter.
bool isOverdue(Task t, DateTime nowUtc);

class TodayGroups { List<Task> overdue, dueToday, next7Days; }
TodayGroups groupForToday(List<Task> tasks, DateTime nowUtc, {required Duration localOffsetOrZone});
// Prefer passing a function `DateTime toLocal(DateTime utc)` so tests control the zone.

List<Task> filterTasks(List<Task> tasks, TaskFilter f);   // course, type, priority, status, query

class AttendanceSummary { int attended, held; double? percentage; int allowedAbsences; AttendanceLabel label; }
AttendanceSummary summariseAttendance(List<AttendanceRecord> records,
    {required double threshold, required bool excusedCountsAsHeld});

sealed class GradeResult { ... }   // WeightsInvalid | NoData | Ok(runningGrade, earned, gradedWeight, remainingWeight)
GradeResult runningGrade(List<GradingCategory> cats, List<Task> gradedTasks);

sealed class RequiredScore { ... } // AlreadyAchieved | NotReachable | NoRemaining(met) | Needed(percent) | WeightsInvalid
RequiredScore requiredScore(GradeResult g, double targetFraction);

({String letter, double points}) gradeFor(double percent, GradingScale scale);
double? semesterGpa(List<({double percent, double credits})> courses, GradingScale scale);

List<Task>? workloadWarning(List<Task> tasks, int count, int windowDays, DateTime Function(DateTime) toLocal);

List<ReminderPlan> planReminders(Task t, AppSettings s, DateTime nowUtc, TimeZoneResolver tz);
// ReminderPlan { int notificationId; DateTime fireAtUtc; String title; String body; }

List<ClassSession> generateSessions(ClassSlot slot, DateTime semesterStartLocal, DateTime untilLocal);

ValidationResult validateTask(TaskDraft d);        // title non-empty, course chosen, dueAt present
ValidationResult validateCourse(CourseDraft d);    // name, code, credits > 0, threshold in (0,1]
String encodeBackup(BackupData d);  BackupData decodeBackup(String json);  // versioned, throws on bad data
```

Return typed results (sealed classes or records). Never return magic numbers or throw for expected states such as "weights invalid".

## 6. Providers (Riverpod)

- `databaseProvider`, then one `xRepositoryProvider` per repository (overridable in tests).
- `clockProvider` returning `DateTime Function()` for `now`.
- `activeSemesterProvider`, `coursesProvider`, `tasksProvider` (a stream from the repository).
- `todayGroupsProvider` combines `tasksProvider` + `clockProvider` + the domain grouper.
- `attendanceSummaryProvider.family(courseId)`.
- `gradeStateProvider.family(courseId)`.
- `settingsProvider` (AsyncNotifier).
- `reminderSchedulerProvider` and a `ReminderCoordinator` that, after any task create, update, complete or delete, calls `planReminders` and then schedules or cancels via the scheduler.

Rule of thumb: providers combine data and call domain services; they do not contain formulas.

## 7. Navigation and Screens

Bottom navigation with 4 destinations, plus a floating "+" on Today for quick add:

1. **Today**: banner for denied notifications, workload warning card, today's class sessions (with Attended / Absent / Cancelled buttons), then the three task groups. FAB opens the quick-add sheet.
2. **Courses**: list; course detail with tabs Tasks, Grades, Attendance, Settings (weights, threshold, target).
3. **Timetable**: day and week toggle; tap a session to mark attendance or add a campus update.
4. **More**: Exams, Completed tasks, All tasks with filters, Settings, Backup (export / import).

Quick-add sheet fields in order: title (autofocus), course (default: last used), due date and time (default: tomorrow 23:59 local), then an "More options" expander for type, priority, notes, effort, category, reminder switch. One Save button. Must be usable with 3 required inputs.

## 8. UI Guidelines

- Material 3, light and dark themes, seed colour teal.
- Every status uses a text label plus an icon plus a colour: Overdue, Warning, Shortage, Safe, No data.
- Empty states always say what to do next ("No tasks yet. Tap + to add your first.").
- Destructive actions use a confirm dialog, except task delete which uses Undo.
- Respect system text scale; test at 1.5x.
- All text from `strings.dart`.

## 9. Notifications

- Android: declare `POST_NOTIFICATIONS`, `RECEIVE_BOOT_COMPLETED`, and `SCHEDULE_EXACT_ALARM` (or use inexact scheduling with `AndroidScheduleMode.inexactAllowWhileIdle` if exact is not granted). Configure the boot receiver and scheduled receiver in `AndroidManifest.xml` as required by `flutter_local_notifications`.
- Initialise the `timezone` database and set the local location from `flutter_timezone` at startup.
- Ask for permission at the end of onboarding or on first reminder-worthy action, never on cold start.
- After device reboot, re-schedule reminders from the database on app launch (`ReminderCoordinator.rescheduleAll`).

## 10. Testing Seams

- `ReminderScheduler`, all repositories, `clockProvider` and the time-zone function are injectable and replaced by fakes in tests.
- Domain tests need no Flutter bindings. Repository tests use in-memory drift.

## 11. CI (GitHub Actions) at `.github/workflows/ci.yml`

```yaml
name: ci
on:
  push: { branches: [main] }
  pull_request:
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with: { channel: stable, cache: true }
      - run: flutter pub get
      - run: dart run build_runner build --delete-conflicting-outputs
      - run: flutter analyze
      - run: flutter test --coverage
```

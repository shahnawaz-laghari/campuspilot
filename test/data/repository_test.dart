import 'package:campuspilot_app/data/database.dart';
import 'package:campuspilot_app/data/repositories/attendance_repository.dart';
import 'package:campuspilot_app/data/repositories/backup_repository.dart';
import 'package:campuspilot_app/data/repositories/campus_update_repository.dart';
import 'package:campuspilot_app/data/repositories/course_file_repository.dart';
import 'package:campuspilot_app/data/repositories/course_repository.dart';
import 'package:campuspilot_app/data/repositories/exam_repository.dart';
import 'package:campuspilot_app/data/repositories/semester_repository.dart';
import 'package:campuspilot_app/data/repositories/task_repository.dart';
import 'package:campuspilot_app/domain/models/app_settings.dart';
import 'package:campuspilot_app/domain/models/course_folder.dart';
import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/repositories/settings_repository.dart';
import 'package:campuspilot_app/domain/services/attendance_calculator.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_file_storage.dart';
import '../helpers/fixtures.dart';

class _MemorySettings implements SettingsRepository {
  AppSettings settings = const AppSettings();

  @override
  Future<AppSettings> load() async => settings;

  @override
  Future<void> save(AppSettings value) async => settings = value;
}

void main() {
  // Each test opens its own isolated in-memory database; the warning is safe.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late DriftSemesterRepository semesters;
  late DriftCourseRepository courses;
  late DriftGradingCategoryRepository categories;
  late DriftTaskRepository tasks;
  late DriftClassSlotRepository slots;
  late DriftAttendanceRepository attendance;
  late DriftCampusUpdateRepository updates;
  late DriftExamRepository exams;

  setUp(() {
    db = AppDatabase.memory();
    semesters = DriftSemesterRepository(db);
    courses = DriftCourseRepository(db);
    categories = DriftGradingCategoryRepository(db);
    tasks = DriftTaskRepository(db);
    slots = DriftClassSlotRepository(db);
    attendance = DriftAttendanceRepository(db);
    updates = DriftCampusUpdateRepository(db);
    exams = DriftExamRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  Future<int> seedCourse() async {
    final semesterId = await semesters.create(buildSemester());
    return courses.create(
      buildCourse(semesterId: semesterId),
    );
  }

  test('semesters support CRUD and a single active row', () async {
    final id = await semesters.create(buildSemester(name: 'Spring'));
    final second = await semesters.create(
      buildSemester(id: 2, name: 'Fall', isActive: false),
    );

    expect((await semesters.getAll()).length, 2);
    expect((await semesters.getActive())?.name, 'Spring');

    await semesters.setActive(second);
    expect((await semesters.getActive())?.name, 'Fall');

    final active = await semesters.getActive();
    await semesters.update(active!.copyWith(name: 'Autumn'));
    expect((await semesters.getActive())?.name, 'Autumn');

    await semesters.delete(id);
    expect((await semesters.getAll()).length, 1);
  });

  test('courses and grading schemes are stored and read as domain models',
      () async {
    final courseId = await seedCourse();
    await categories.create(
      buildCategory(courseId: courseId, name: 'Quizzes', weight: 100),
    );

    final course = await courses.getById(courseId);
    expect(course, isNotNull);
    expect(course!.name, 'Algorithms');
    expect(course.attendanceThreshold, 0.75);

    final scheme = await categories.getForCourse(courseId);
    expect(scheme.single.name, 'Quizzes');

    await courses.update(course.copyWith(archived: true));
    expect((await courses.getById(courseId))!.archived, isTrue);

    await categories.replaceForCourse(courseId, [
      buildCategory(courseId: courseId, name: 'Final', weight: 60),
      buildCategory(courseId: courseId, name: 'Midterm', weight: 40),
    ]);
    expect((await categories.getForCourse(courseId)).length, 2);
  });

  test('deleting a course cascades to its related data', () async {
    final courseId = await seedCourse();
    final categoryId = await categories.create(
      buildCategory(courseId: courseId),
    );
    final taskId = await tasks.create(
      buildTask(courseId: courseId, categoryId: categoryId),
    );
    final slotId = await slots.create(buildSlot(courseId: courseId));
    await attendance.upsert(buildRecord(classSlotId: slotId));
    await updates.create(
      buildCampusUpdate(classSlotId: slotId, taskId: taskId),
    );
    await exams.create(buildExam(courseId: courseId, taskId: taskId));

    await courses.delete(courseId);

    expect(await courses.getById(courseId), isNull);
    expect(await categories.getForCourse(courseId), isEmpty);
    expect(await tasks.getAll(), isEmpty);
    expect(await slots.getAll(), isEmpty);
    expect(await attendance.getAll(), isEmpty);
    expect(await updates.getAll(), isEmpty);
    expect(await exams.getAll(), isEmpty);
  });

  test('deleteCounts reports related tasks and attendance', () async {
    final courseId = await seedCourse();
    final categoryId = await categories.create(
      buildCategory(courseId: courseId),
    );
    await tasks.create(buildTask(courseId: courseId, categoryId: categoryId));
    await tasks.create(buildTask(id: 2, courseId: courseId));
    final slotId = await slots.create(buildSlot(courseId: courseId));
    await attendance.upsert(buildRecord(classSlotId: slotId));

    final counts = await courses.deleteCounts(courseId);
    expect(counts.tasks, 2);
    expect(counts.gradedItems, 1);
    expect(counts.attendanceRecords, 1);
  });

  test('attendance is unique per (slot, date): a second mark updates', () async {
    final courseId = await seedCourse();
    final slotId = await slots.create(buildSlot(courseId: courseId));

    await attendance.upsert(
      buildRecord(classSlotId: slotId, status: AttendanceStatus.absent),
    );
    await attendance.upsert(
      buildRecord(classSlotId: slotId, status: AttendanceStatus.attended),
    );

    final records = await attendance.getForSlot(slotId);
    expect(records, hasLength(1));
    expect(records.single.status, AttendanceStatus.attended);
  });

  test('cancelled campus updates remove a session from attendance', () async {
    final courseId = await seedCourse();
    final slotId = await slots.create(buildSlot(courseId: courseId));
    await attendance.upsert(
      buildRecord(classSlotId: slotId, status: AttendanceStatus.attended),
    );
    await attendance.upsert(
      buildRecord(
        id: 2,
        classSlotId: slotId,
        date: '2025-03-17',
        status: AttendanceStatus.absent,
      ),
    );

    await attendance.upsert(
      buildRecord(
        id: 3,
        classSlotId: slotId,
        date: '2025-03-17',
        status: AttendanceStatus.cancelled,
      ),
    );

    final summary = summariseAttendance(
      await attendance.getForSlot(slotId),
      threshold: 0.75,
      excusedCountsAsHeld: false,
    );
    expect(summary.attended, 1);
    expect(summary.held, 1);
    expect(summary.percentage, 100);
  });

  test('the tasks stream emits when a task is added or changed', () async {
    final courseId = await seedCourse();
    final events = <List<dynamic>>[];
    final sub = tasks.watchAll().listen(events.add);
    await Future<void>.delayed(Duration.zero);

    final id = await tasks.create(buildTask(courseId: courseId));
    await Future<void>.delayed(Duration.zero);

    await tasks.update(
      (await tasks.getById(id))!.copyWith(status: TaskStatus.completed),
    );
    await Future<void>.delayed(Duration.zero);

    await sub.cancel();
    expect(events.isNotEmpty, isTrue);
    expect(events.last.single.status, TaskStatus.completed);
  });

  test('copying a semester copies only courses and grading schemes', () async {
    final fromId = await semesters.create(buildSemester());
    final courseId = await courses.create(
      buildCourse(semesterId: fromId),
    );
    await categories.create(
      buildCategory(courseId: courseId, name: 'Final', weight: 100),
    );
    await tasks.create(buildTask(courseId: courseId));

    final toId = await semesters.create(
      buildSemester(id: 2, name: 'Next', isActive: false),
    );
    final newIds = await courses.copyCoursesFrom(fromId, toId);

    expect(newIds, hasLength(1));
    final copied = await courses.getForSemester(toId);
    expect(copied.single.name, 'Algorithms');
    expect((await categories.getForCourse(copied.single.id)).single.weight, 100);
    expect(await tasks.getForCourse(copied.single.id), isEmpty);
  });

  test('exam topics are stored, updated and cascade with the exam', () async {
    final courseId = await seedCourse();
    final taskId = await tasks.create(
      buildTask(courseId: courseId, type: TaskType.exam),
    );
    final examId = await exams.create(
      buildExam(courseId: courseId, taskId: taskId),
    );
    await exams.addTopic(buildTopic(examId: examId, title: 'Graphs'));

    final topics = await exams.getTopics(examId);
    expect(topics.single.title, 'Graphs');

    await exams.updateTopic(topics.single.copyWith(done: true));
    expect((await exams.getTopics(examId)).single.done, isTrue);

    await exams.delete(examId);
    expect(await exams.getTopics(examId), isEmpty);
  });

  test('export then import into an empty database restores identical data',
      () async {
    final courseId = await seedCourse();
    final categoryId = await categories.create(
      buildCategory(courseId: courseId),
    );
    await tasks.create(
      buildTask(courseId: courseId, categoryId: categoryId),
    );
    final slotId = await slots.create(buildSlot(courseId: courseId));
    await attendance.upsert(buildRecord(classSlotId: slotId));
    await updates.create(buildCampusUpdate(classSlotId: slotId));
    final taskId = await tasks.create(
      buildTask(id: 2, courseId: courseId, type: TaskType.exam),
    );
    final examId = await exams.create(
      buildExam(courseId: courseId, taskId: taskId),
    );
    await exams.addTopic(buildTopic(examId: examId));

    final settings = _MemorySettings();
    final repository = DriftBackupRepository(db, settings);
    final json = await repository.exportJson();

    final freshDb = AppDatabase.memory();
    addTearDown(freshDb.close);
    final freshSettings = _MemorySettings();
    await DriftBackupRepository(freshDb, freshSettings).importJson(json);

    final freshSemesters = DriftSemesterRepository(freshDb);
    final freshCourses = DriftCourseRepository(freshDb);
    final freshTasks = DriftTaskRepository(freshDb);
    final freshSlots = DriftClassSlotRepository(freshDb);
    final freshAttendance = DriftAttendanceRepository(freshDb);
    final freshExams = DriftExamRepository(freshDb);

    expect(
      await freshSemesters.getAll(),
      await semesters.getAll(),
    );
    expect(
      (await freshCourses.getForSemester(1)).length,
      (await courses.getForSemester(1)).length,
    );
    expect((await freshTasks.getAll()).length, (await tasks.getAll()).length);
    expect((await freshSlots.getAll()).length, (await slots.getAll()).length);
    expect((await freshAttendance.getAll()).length, 1);
    expect((await freshExams.getAll()).length, 1);
    expect(
      (await freshExams.getTopics(1)).single.title,
      (await exams.getTopics(1)).single.title,
    );
  });

  test('CSV exports contain a header and one row per record', () async {
    final courseId = await seedCourse();
    final categoryId = await categories.create(
      buildCategory(courseId: courseId),
    );
    await tasks.create(
      buildTask(courseId: courseId, score: 8, maxScore: 10, categoryId: categoryId),
    );

    final repository = DriftBackupRepository(db, _MemorySettings());
    final tasksCsv = await repository.exportTasksCsv();
    final gradesCsv = await repository.exportGradesCsv();

    expect(tasksCsv.split('\r\n').first, startsWith('id,course,title'));
    expect(tasksCsv.trim().split('\r\n').length, 2);
    expect(gradesCsv.trim().split('\r\n').length, 2);
  });

  test('course folders hold files and deleting a folder removes its bytes', () async {
    final courseId = await seedCourse();
    final storage = FakeFileStorage();
    final files = DriftCourseFileRepository(db, storage);

    final folderId = await files.createFolder(
      CourseFolder(
        courseId: courseId,
        name: 'Lectures',
        createdAt: DateTime.utc(2025, 3, 1),
      ),
    );
    final nestedId = await files.createFolder(
      CourseFolder(
        courseId: courseId,
        parentId: folderId,
        name: 'Week 1',
        createdAt: DateTime.utc(2025, 3, 2),
      ),
    );

    final saved = await files.addFile(
      courseId: courseId,
      folderId: nestedId,
      name: 'lecture.pdf',
      bytes: Uint8List.fromList([1, 2, 3, 4]),
      mimeType: 'application/pdf',
      nowUtc: DateTime.utc(2025, 3, 3),
    );

    expect(saved.sizeBytes, 4);
    expect(saved.sizeLabel, '4 B');
    expect((await files.watchFiles(courseId).first).length, 1);
    expect(await files.readFile(saved.id), [1, 2, 3, 4]);
    expect(await files.localPath(saved.id), contains('lecture.pdf'));

    await files.deleteFolder(folderId);

    expect(await files.getFolders(courseId), isEmpty);
    expect(await files.getFiles(courseId), isEmpty);
    expect(storage.files, isEmpty);
  });
}

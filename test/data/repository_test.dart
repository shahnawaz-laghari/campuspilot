import 'package:campuspilot_app/data/database.dart';
import 'package:campuspilot_app/data/repositories/backup_repository.dart';
import 'package:campuspilot_app/data/repositories/course_file_repository.dart';
import 'package:campuspilot_app/data/repositories/course_repository.dart';
import 'package:campuspilot_app/data/repositories/exam_repository.dart';
import 'package:campuspilot_app/data/repositories/semester_repository.dart';
import 'package:campuspilot_app/data/repositories/task_repository.dart';
import 'package:campuspilot_app/domain/models/app_settings.dart';
import 'package:campuspilot_app/domain/models/course_folder.dart';
import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/repositories/course_repository.dart';
import 'package:campuspilot_app/domain/repositories/exam_repository.dart';
import 'package:campuspilot_app/domain/repositories/semester_repository.dart';
import 'package:campuspilot_app/domain/repositories/settings_repository.dart';
import 'package:campuspilot_app/domain/repositories/task_repository.dart';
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
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late SemesterRepository semesters;
  late CourseRepository courses;
  late TaskRepository tasks;
  late ExamRepository exams;

  setUp(() async {
    db = AppDatabase.memory();
    semesters = DriftSemesterRepository(db);
    courses = DriftCourseRepository(db);
    tasks = DriftTaskRepository(db);
    exams = DriftExamRepository(db);
    await semesters.create(buildSemester());
  });

  tearDown(() async {
    await db.close();
  });

  Future<int> seedCourse() =>
      courses.create(buildCourse(semesterId: 1));

  test('semesters support CRUD and a single active row', () async {
    final all = await semesters.getAll();
    expect(all.length, 1);
    expect(all.single.isActive, isTrue);

    final id = await semesters.create(
      buildSemester(id: 0, name: 'Summer', isActive: false),
    );
    await semesters.setActive(id);

    final updated = await semesters.getAll();
    expect(updated.where((s) => s.isActive).length, 1);
    expect(updated.firstWhere((s) => s.isActive).id, id);

    await semesters.delete(id);
    expect((await semesters.getAll()).length, 1);
  });

  test('courses are stored and read as domain models', () async {
    final id = await seedCourse();
    final course = await courses.getById(id);
    expect(course?.name, 'Algorithms');
    expect(course?.code, 'CS301');
    expect(course?.creditHours, 3);

    await courses.update(course!.copyWith(name: 'Systems'));
    expect((await courses.getById(id))?.name, 'Systems');
  });

  test('deleting a course cascades to its tasks', () async {
    final courseId = await seedCourse();
    await tasks.create(buildTask(courseId: courseId));
    final counts = await courses.deleteCounts(courseId);
    expect(counts.tasks, 1);

    await courses.delete(courseId);
    expect(await tasks.getAll(), isEmpty);
  });

  test('a copy creates courses without tasks', () async {
    final sourceId = await semesters.create(
      buildSemester(name: 'Old', isActive: false),
    );
    await courses.create(buildCourse(semesterId: sourceId));
    await tasks.create(buildTask(courseId: 1));

    final ids = await courses.copyCoursesFrom(sourceId, 1);
    expect(ids.length, 1);
    expect(await tasks.getAll(), hasLength(1));
    final copied = await courses.getById(ids.single);
    expect(copied?.semesterId, 1);
    expect(copied?.name, 'Algorithms');
  });

  test('tasks stream emits when a task is added or changed', () async {
    final courseId = await seedCourse();
    final emitted = <List<dynamic>>[];
    final sub = tasks.watchAll().listen(emitted.add);
    addTearDown(sub.cancel);

    await tasks.create(buildTask(courseId: courseId, title: 'A'));
    await Future<void>.delayed(Duration.zero);
    expect(emitted.isNotEmpty, isTrue);
  });

  test('backup export then import into an empty database restores data',
      () async {
    final courseId = await seedCourse();
    await tasks.create(buildTask(courseId: courseId));
    final taskId = await tasks.create(
      buildTask(id: 2, courseId: courseId, type: TaskType.exam),
    );
    await exams.create(buildExam(courseId: courseId, taskId: taskId));
    await exams.addTopic(buildTopic());
    final fileStore = DriftCourseFileRepository(db, FakeFileStorage());
    final folderId = await fileStore.createFolder(
      CourseFolder(
        courseId: courseId,
        name: 'Lectures',
        createdAt: DateTime.utc(2025, 3, 1),
      ),
    );
    await fileStore.addFile(
      courseId: courseId,
      folderId: folderId,
      name: 'lecture.pdf',
      bytes: Uint8List.fromList([1, 2, 3]),
      mimeType: 'application/pdf',
      nowUtc: DateTime.utc(2025, 3, 2),
    );

    final repository = DriftBackupRepository(db, _MemorySettings());
    final json = await repository.exportJson();

    final freshDb = AppDatabase.memory();
    addTearDown(freshDb.close);
    await DriftBackupRepository(freshDb, _MemorySettings()).importJson(json);

    expect(
      (await DriftCourseRepository(freshDb).getForSemester(1)).length,
      1,
    );
    expect((await DriftTaskRepository(freshDb).getAll()).length, 2);
    expect((await DriftExamRepository(freshDb).getAll()).length, 1);

    // The document library metadata must survive the restore; only bytes are
    // intentionally device-local and excluded from backups.
    final restoredFiles = DriftCourseFileRepository(freshDb, FakeFileStorage());
    expect(await restoredFiles.getFolders(courseId), hasLength(1));
    expect((await restoredFiles.getFiles(courseId)).single.name, 'lecture.pdf');
  });

  test('tasks CSV has a header and one row per record', () async {
    final courseId = await seedCourse();
    await tasks.create(buildTask(courseId: courseId));

    final csv = await DriftBackupRepository(
      db,
      _MemorySettings(),
    ).exportTasksCsv();

    expect(csv.split('\r\n').first, startsWith('id,course,title'));
    expect(csv.trim().split('\r\n').length, 2);
  });

  test('course folders hold files and deleting a folder removes its bytes',
      () async {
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
    expect(await files.readFile(saved.id), [1, 2, 3, 4]);
    expect(await files.localPath(saved.id), contains('lecture.pdf'));

    await files.deleteFolder(folderId);

    expect(await files.getFolders(courseId), isEmpty);
    expect(await files.getFiles(courseId), isEmpty);
    expect(storage.files, isEmpty);
  });
}

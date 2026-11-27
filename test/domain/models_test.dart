import 'package:campuspilot_app/domain/models/app_settings.dart';
import 'package:campuspilot_app/domain/models/course_file.dart';
import 'package:campuspilot_app/domain/models/course_folder.dart';
import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/services/mime_types.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  test('Semester supports copyWith and equality', () {
    final semester = buildSemester();
    expect(semester.copyWith(name: 'Spring'), isNot(semester));
    expect(semester.copyWith(name: 'Spring').name, 'Spring');
    expect(semester.copyWith(), semester);
  });

  test('Course supports copyWith and equality', () {
    final course = buildCourse();
    expect(course.copyWith(), course);
    expect(course.copyWith(name: 'Systems').name, 'Systems');
    expect(course.copyWith(archived: true).archived, isTrue);
  });

  test('Task supports copyWith and equality', () {
    final task = buildTask();
    expect(task.copyWith(), task);
    expect(task.copyWith(title: 'New').title, 'New');
    expect(task.isCompleted, isFalse);
    expect(buildTask(status: TaskStatus.completed).isCompleted, isTrue);
  });

  test('Task copyWith can clear optional fields', () {
    final task = buildTask(notes: 'note', effortHours: 2);
    final cleared = task.copyWith(clearNotes: true, clearEffort: true);
    expect(cleared.notes, isNull);
    expect(cleared.effortHours, isNull);
    expect(cleared.completedAt, isNull);
  });

  test('Exam and ExamTopic support copyWith and equality', () {
    final exam = buildExam();
    expect(exam.copyWith(), exam);
    expect(exam.copyWith(room: 'A1').room, 'A1');
    final topic = buildTopic();
    expect(topic.copyWith(), topic);
    expect(topic.copyWith(done: true).done, isTrue);
  });

  test('AppSettings exposes the documented defaults', () {
    const settings = AppSettings();
    expect(settings.reminderTime, 18 * 60);
    expect(settings.dailySummaryEnabled, isFalse);
    expect(settings.dailySummaryMinutes, 8 * 60);
    expect(settings.workloadCount, 3);
    expect(settings.workloadWindowDays, 3);
    expect(settings.onboardingDone, isFalse);
    expect(settings.copyWith(reminderTime: 60).reminderTime, 60);
  });

  test('CourseFolder and CourseFile support copyWith and equality', () {
    final folder = CourseFolder(
      id: 1,
      courseId: 2,
      name: 'Lectures',
      createdAt: DateTime.utc(2025, 3, 1),
    );
    expect(folder.copyWith(), folder);
    expect(folder.copyWith(name: 'Labs').name, 'Labs');

    final file = CourseFile(
      id: 1,
      courseId: 2,
      folderId: 3,
      name: 'notes.pdf',
      storedPath: 'courses/2/folders/3/notes.pdf',
      sizeBytes: 2048,
      mimeType: 'application/pdf',
      createdAt: DateTime.utc(2025, 3, 2),
    );
    expect(file.copyWith(), file);
    expect(file.sizeLabel, '2.0 KB');
    expect(file.copyWith(clearFolder: true).folderId, isNull);
    expect(file.copyWith(clearMime: true).mimeType, isNull);
  });

  test('mimeForFileName detects common study file formats', () {
    expect(mimeForFileName('lecture.PDF'), 'application/pdf');
    expect(
      mimeForFileName(' essay.docx '),
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    );
    expect(mimeForFileName('photo.jpg'), 'image/jpeg');
    expect(mimeForFileName('notes'), 'application/octet-stream');
  });
}

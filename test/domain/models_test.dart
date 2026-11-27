import 'package:campuspilot_app/domain/models/app_settings.dart';
import 'package:campuspilot_app/domain/models/course_file.dart';
import 'package:campuspilot_app/domain/models/course_folder.dart';
import 'package:campuspilot_app/domain/services/mime_types.dart';
import 'package:campuspilot_app/domain/models/enums.dart';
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
    expect(course.copyWith(creditHours: 4).creditHours, 4);
    expect(course.copyWith(), course);
    expect(course.copyWith(targetGrade: 0.8).targetGrade, 0.8);
    expect(course.copyWith(targetGrade: 0.8).copyWith(clearTargetGrade: true).targetGrade, isNull);
  });

  test('GradingCategory supports copyWith and equality', () {
    final category = buildCategory();
    expect(category.copyWith(weight: 40).weight, 40);
    expect(category.copyWith(), category);
  });

  test('Task supports copyWith, equality and percentage', () {
    final task = buildTask(score: 8, maxScore: 10);
    expect(task.percentage, 0.8);
    expect(task.copyWith(title: 'New').title, 'New');
    expect(task.copyWith(), task);
    expect(buildTask(maxScore: 10).percentage, isNull);
    expect(buildTask(score: 1, maxScore: 0).percentage, isNull);
  });

  test('Task copyWith can clear optional fields', () {
    final task = buildTask(notes: 'x', categoryId: 3, score: 1, maxScore: 2);
    final cleared = task.copyWith(
      clearNotes: true,
      clearCategory: true,
      clearScore: true,
    );
    expect(cleared.notes, isNull);
    expect(cleared.categoryId, isNull);
    expect(cleared.score, isNull);
    expect(cleared.maxScore, isNull);
  });

  test('ClassSlot supports copyWith and equality', () {
    final slot = buildSlot(room: 'A1');
    expect(slot.copyWith(room: 'A2').room, 'A2');
    expect(slot.copyWith(), slot);
  });

  test('AttendanceRecord supports copyWith and equality', () {
    final record = buildRecord(status: AttendanceStatus.attended);
    expect(record.copyWith(status: AttendanceStatus.absent).status,
        AttendanceStatus.absent);
    expect(record.copyWith(), record);
  });

  test('CampusUpdate supports copyWith and equality', () {
    final update = buildCampusUpdate(note: 'Room moved');
    expect(update.copyWith(kind: CampusUpdateKind.roomChanged).kind,
        CampusUpdateKind.roomChanged);
    expect(update.copyWith(), update);
  });

  test('Exam and ExamTopic support copyWith and equality', () {
    final exam = buildExam(room: 'A');
    expect(exam.copyWith(room: 'B').room, 'B');
    expect(exam.copyWith(), exam);

    final topic = buildTopic();
    expect(topic.copyWith(done: true).done, isTrue);
    expect(topic.copyWith(), topic);
  });

  test('AppSettings exposes the documented defaults', () {
    const settings = AppSettings();
    expect(settings.reminderTime, 18 * 60);
    expect(settings.dailySummaryEnabled, isFalse);
    expect(settings.dailySummaryMinutes, 8 * 60);
    expect(settings.workloadCount, 3);
    expect(settings.workloadWindowDays, 3);
    expect(settings.excusedCountsAsHeld, isFalse);
    expect(settings.onboardingDone, isFalse);
    expect(settings.effectiveScale.entries.first.letter, 'A');
    expect(settings.copyWith(reminderTime: 60).reminderTime, 60);
  });

  test('CourseFolder and CourseFile support copyWith and equality', () {
    final folder = CourseFolder(
      id: 1,
      courseId: 2,
      parentId: null,
      name: 'Lectures',
      createdAt: DateTime.utc(2025, 3, 1),
    );
    expect(folder.copyWith(), folder);
    expect(folder.copyWith(name: 'Labs').name, 'Labs');
    expect(
      folder.copyWith(parentId: 5, clearParent: true).parentId,
      isNull,
    );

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

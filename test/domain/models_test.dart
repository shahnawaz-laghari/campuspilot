import 'package:campuspilot_app/domain/models/app_settings.dart';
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
}

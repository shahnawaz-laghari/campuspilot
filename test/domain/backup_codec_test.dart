import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/services/backup_codec.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  BackupData sample() => BackupData(
    exportedAt: DateTime.utc(2025, 3, 10),
    semesters: [buildSemester()],
    courses: [buildCourse(targetGrade: 0.85)],
    categories: [buildCategory(weight: 100)],
    tasks: [
      buildTask(
        categoryId: 1,
        score: 8,
        maxScore: 10,
        notes: 'Bring calculator',
      ),
      buildTask(
        id: 2,
        type: TaskType.exam,
        status: TaskStatus.completed,
        dueAt: DateTime.utc(2025, 4, 1),
        score: 40,
        maxScore: 50,
      ),
    ],
    classSlots: [buildSlot(room: 'B-204')],
    attendance: [
      buildRecord(status: AttendanceStatus.attended),
      buildRecord(id: 2, date: '2025-03-11', status: AttendanceStatus.absent),
    ],
    campusUpdates: [
      buildCampusUpdate(kind: CampusUpdateKind.cancelled),
    ],
    exams: [buildExam(room: 'Hall A')],
    examTopics: [
      buildTopic(title: 'Graphs', done: true),
      buildTopic(id: 2, title: 'Sorting'),
    ],
    settings: defaultSettings.copyWith(
      reminderTime: 7 * 60,
      dailySummaryEnabled: true,
      excusedCountsAsHeld: true,
    ),
  );

  test('encode then decode returns equal data', () {
    final original = sample();
    final decoded = decodeBackup(encodeBackup(original));

    expect(decoded.semesters, original.semesters);
    expect(decoded.courses, original.courses);
    expect(decoded.categories, original.categories);
    expect(decoded.tasks, original.tasks);
    expect(decoded.classSlots, original.classSlots);
    expect(decoded.attendance, original.attendance);
    expect(decoded.campusUpdates, original.campusUpdates);
    expect(decoded.exams, original.exams);
    expect(decoded.examTopics, original.examTopics);
    expect(decoded.settings, original.settings);
  });

  test('a wrong version throws BackupFormatException', () {
    final json = encodeBackup(sample()).replaceFirst(
      '"version":1',
      '"version":99',
    );
    expect(
      () => decodeBackup(json),
      throwsA(isA<BackupFormatException>()),
    );
  });

  test('malformed JSON throws BackupFormatException', () {
    expect(
      () => decodeBackup('{not json'),
      throwsA(isA<BackupFormatException>()),
    );
  });

  test('a non-object document throws BackupFormatException', () {
    expect(() => decodeBackup('[]'), throwsA(isA<BackupFormatException>()));
  });
}

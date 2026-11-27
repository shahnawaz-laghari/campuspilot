import 'package:campuspilot_app/domain/models/app_settings.dart';
import 'package:campuspilot_app/domain/services/backup_codec.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  test('encode then decode returns equal data', () {
    final data = BackupData(
      semesters: [buildSemester()],
      courses: [buildCourse()],
      tasks: [buildTask()],
      exams: [buildExam()],
      examTopics: [buildTopic()],
      settings: const AppSettings(onboardingDone: true),
      exportedAt: DateTime.utc(2025, 3, 10, 12),
    );

    final decoded = decodeBackup(encodeBackup(data));

    expect(decoded.semesters, data.semesters);
    expect(decoded.courses, data.courses);
    expect(decoded.tasks, data.tasks);
    expect(decoded.exams, data.exams);
    expect(decoded.examTopics, data.examTopics);
    expect(decoded.settings.onboardingDone, isTrue);
    expect(decoded.totalRecords, 5);
  });

  test('a wrong version throws BackupFormatException', () {
    expect(
      () => decodeBackup('{"version": 99}'),
      throwsA(isA<BackupFormatException>()),
    );
  });

  test('malformed JSON throws BackupFormatException', () {
    expect(
      () => decodeBackup('not json'),
      throwsA(isA<BackupFormatException>()),
    );
  });
}

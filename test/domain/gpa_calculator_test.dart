import 'package:campuspilot_app/domain/models/grading_scale.dart';
import 'package:campuspilot_app/domain/services/gpa_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final scale = GradingScale.defaultScale();

  group('gradeFor', () {
    test('85.0 is A with 4.00', () {
      final grade = gradeFor(85.0, scale);
      expect(grade.letter, 'A');
      expect(grade.points, 4.00);
    });

    test('84.99 is A- with 3.67', () {
      final grade = gradeFor(84.99, scale);
      expect(grade.letter, 'A-');
      expect(grade.points, 3.67);
    });

    test('50.0 is D with 1.00', () {
      final grade = gradeFor(50.0, scale);
      expect(grade.letter, 'D');
      expect(grade.points, 1.00);
    });

    test('49.99 is F with 0.00', () {
      final grade = gradeFor(49.99, scale);
      expect(grade.letter, 'F');
      expect(grade.points, 0.00);
    });

    test('100 is A', () {
      expect(gradeFor(100, scale).letter, 'A');
    });
  });

  group('semesterGpa', () {
    test('weights points by credit hours', () {
      final gpa = semesterGpa(
        [(percent: 82.0, credits: 3), (percent: 72.0, credits: 4)],
        scale,
      );
      expect(gpa, closeTo((11.01 + 12.00) / 7, 1e-9));
      expect(gpa, closeTo(3.287142857, 1e-6));
    });

    test('courses without a running grade are excluded', () {
      final gpa = semesterGpa([(percent: 50.0, credits: 3)], scale);
      expect(gpa, closeTo(1.0, 1e-9));
    });

    test('no courses returns null', () {
      expect(semesterGpa(const [], scale), isNull);
    });

    test('zero credits returns null', () {
      expect(semesterGpa([(percent: 80, credits: 0)], scale), isNull);
    });
  });

  group('GradingScale', () {
    test('round-trips through JSON', () {
      final encoded = scale.toJsonString();
      final decoded = GradingScale.fromJsonString(encoded);
      expect(decoded, scale);
    });

    test('the default scale is sorted by minimum percentage descending', () {
      final mins = scale.entries.map((e) => e.minPercent).toList();
      final sorted = [...mins]..sort((a, b) => b.compareTo(a));
      expect(mins, sorted);
    });
  });
}

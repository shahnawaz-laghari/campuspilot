import 'package:campuspilot_app/domain/services/grade_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  group('runningGrade', () {
    test('weights totalling 100 are valid', () {
      final cats = [
        buildCategory(id: 1, weight: 10),
        buildCategory(id: 2, weight: 15),
        buildCategory(id: 3, weight: 25),
        buildCategory(id: 4, weight: 50),
      ];
      expect(runningGrade(cats, []), isA<GradeNoData>());
    });

    test('weights totalling 90 are invalid', () {
      final cats = [
        buildCategory(id: 1, weight: 10),
        buildCategory(id: 2, weight: 15),
        buildCategory(id: 3, weight: 25),
        buildCategory(id: 4, weight: 40),
      ];
      final result = runningGrade(cats, []);
      expect(result, isA<GradeWeightsInvalid>());
      expect((result as GradeWeightsInvalid).totalPercent, 90);
    });

    test('worked example yields E=0.41, W_g=0.50 and 82.0%', () {
      final cats = [
        buildCategory(id: 1, weight: 10),
        buildCategory(id: 2, weight: 15),
        buildCategory(id: 3, weight: 25),
        buildCategory(id: 4, weight: 50),
      ];
      final tasks = [
        buildTask(id: 1, categoryId: 1, score: 9, maxScore: 10),
        buildTask(id: 2, categoryId: 2, score: 8, maxScore: 10),
        buildTask(id: 3, categoryId: 3, score: 8, maxScore: 10),
      ];

      final result = runningGrade(cats, tasks) as GradeOk;
      expect(result.earned, closeTo(0.41, 1e-9));
      expect(result.gradedWeight, closeTo(0.50, 1e-9));
      expect(result.runningGrade, closeTo(82.0, 1e-9));

      final required = requiredScore(result, 0.80) as RequiredScoreNeeded;
      expect(required.percent, closeTo(78.0, 1e-9));
    });

    test('a category averages several items', () {
      final cats = [buildCategory(id: 1, weight: 100)];
      final tasks = [
        buildTask(id: 1, categoryId: 1, score: 8, maxScore: 10),
        buildTask(id: 2, categoryId: 1, score: 15, maxScore: 20),
      ];
      final result = runningGrade(cats, tasks) as GradeOk;
      // mean of 0.8 and 0.75 is 0.775
      expect(result.runningGrade, closeTo(77.5, 1e-9));
    });

    test('no scores at all returns NoData', () {
      final cats = [buildCategory(id: 1, weight: 100)];
      expect(runningGrade(cats, []), isA<GradeNoData>());
    });

    test('a max score of 0 is ignored, never divided', () {
      final cats = [buildCategory(id: 1, weight: 100)];
      final tasks = [buildTask(id: 1, categoryId: 1, score: 5, maxScore: 0)];
      expect(runningGrade(cats, tasks), isA<GradeNoData>());
    });
  });

  group('requiredScore', () {
    test('SPEC example: E=0.45, target 0.80, final 50% -> 70.0%', () {
      final cats = [
        buildCategory(id: 1, weight: 50),
        buildCategory(id: 2, weight: 50),
      ];
      final result = runningGrade(cats, [
        buildTask(id: 1, categoryId: 1, score: 90, maxScore: 100),
      ]);
      final required = requiredScore(result, 0.80) as RequiredScoreNeeded;
      expect(required.percent, 70.0);
    });

    test('target already achieved', () {
      const result = GradeOk(
        runningGrade: 120,
        earned: 0.60,
        gradedWeight: 0.50,
        remainingWeight: 0.50,
      );
      expect(
        requiredScore(result, 0.50),
        isA<RequiredScoreAlreadyAchieved>(),
      );
    });

    test('not reachable', () {
      const result = GradeOk(
        runningGrade: 28.57,
        earned: 0.20,
        gradedWeight: 0.70,
        remainingWeight: 0.30,
      );
      expect(requiredScore(result, 0.90), isA<RequiredScoreNotReachable>());
    });

    test('no remaining assessments reports whether the target is met', () {
      const met = GradeOk(
        runningGrade: 80,
        earned: 0.80,
        gradedWeight: 1,
        remainingWeight: 0,
      );
      expect(
        (requiredScore(met, 0.75) as RequiredScoreNoRemaining).met,
        isTrue,
      );

      const missed = GradeOk(
        runningGrade: 70,
        earned: 0.70,
        gradedWeight: 1,
        remainingWeight: 0,
      );
      expect(
        (requiredScore(missed, 0.75) as RequiredScoreNoRemaining).met,
        isFalse,
      );
    });

    test('invalid weights block the calculation', () {
      const invalid = GradeWeightsInvalid(totalPercent: 90);
      expect(
        requiredScore(invalid, 0.8),
        isA<RequiredScoreWeightsInvalid>(),
      );
    });

    test('required score rounds up to one decimal place', () {
      // No data: needed = 69.01% -> 69.1%
      final required = requiredScore(const GradeNoData(), 0.6901);
      expect((required as RequiredScoreNeeded).percent, 69.1);
    });
  });
}

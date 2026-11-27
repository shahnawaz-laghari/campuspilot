import '../models/grading_category.dart';
import '../models/task.dart';

/// Result of a running-grade computation.
sealed class GradeResult {
  const GradeResult();
}

/// The course's category weights do not total 100 (within tolerance).
class GradeWeightsInvalid extends GradeResult {
  const GradeWeightsInvalid({required this.totalPercent});

  final double totalPercent;

  @override
  String toString() => 'GradeWeightsInvalid(total: $totalPercent)';
}

/// No graded item has a score yet, so the running grade is undefined.
class GradeNoData extends GradeResult {
  const GradeNoData();
}

/// A valid running grade.
class GradeOk extends GradeResult {
  const GradeOk({
    required this.runningGrade,
    required this.earned,
    required this.gradedWeight,
    required this.remainingWeight,
  });

  /// Percentage, 0..100.
  final double runningGrade;

  /// Earned fraction of the final grade (`E`).
  final double earned;

  /// Fraction of the final grade that is already graded (`W_g`).
  final double gradedWeight;

  /// `1 - W_g`.
  final double remainingWeight;
}

/// Tolerance used for weight validation and equality checks.
const double _epsilon = 1e-9;

/// Computes the running grade for a course.
///
/// [categories] carry weights as percentages (10 means 10%). [gradedTasks]
/// are tasks carrying a `categoryId`, `score` and positive `maxScore`.
GradeResult runningGrade(
  List<GradingCategory> categories,
  List<Task> gradedTasks,
) {
  final totalPercent = categories.fold<double>(0, (sum, c) => sum + c.weight);
  if (categories.isNotEmpty && (totalPercent - 100).abs() > 0.001) {
    return GradeWeightsInvalid(totalPercent: totalPercent);
  }

  var earned = 0.0;
  var gradedWeight = 0.0;

  for (final category in categories) {
    final scores = <double>[];
    for (final task in gradedTasks) {
      if (task.categoryId != category.id) continue;
      final max = task.maxScore;
      final score = task.score;
      if (max == null || score == null || max <= 0) continue;
      scores.add(score / max);
    }
    if (scores.isEmpty) continue;

    final mean = scores.reduce((a, b) => a + b) / scores.length;
    final weight = category.weight / 100;
    earned += weight * mean;
    gradedWeight += weight;
  }

  if (gradedWeight <= _epsilon) {
    return const GradeNoData();
  }

  return GradeOk(
    runningGrade: earned / gradedWeight * 100,
    earned: earned,
    gradedWeight: gradedWeight,
    remainingWeight: 1 - gradedWeight,
  );
}

/// Result of a what-if target-grade calculation.
sealed class RequiredScore {
  const RequiredScore();
}

class RequiredScoreWeightsInvalid extends RequiredScore {
  const RequiredScoreWeightsInvalid();
}

/// The target is already met and cannot be lost.
class RequiredScoreAlreadyAchieved extends RequiredScore {
  const RequiredScoreAlreadyAchieved();
}

/// Even a perfect score on what remains cannot reach the target.
class RequiredScoreNotReachable extends RequiredScore {
  const RequiredScoreNotReachable();
}

/// Every category is graded; [met] says whether the target was reached.
class RequiredScoreNoRemaining extends RequiredScore {
  const RequiredScoreNoRemaining({required this.met});

  final bool met;
}

/// The percentage needed on the remaining categories, rounded up to 0.1.
class RequiredScoreNeeded extends RequiredScore {
  const RequiredScoreNeeded({required this.percent});

  final double percent;
}

/// Computes what is needed on the remaining categories to hit [targetFraction].
RequiredScore requiredScore(GradeResult result, double targetFraction) {
  final double earned;
  final double remaining;

  switch (result) {
    case GradeWeightsInvalid():
      return const RequiredScoreWeightsInvalid();
    case GradeNoData():
      earned = 0;
      remaining = 1;
    case GradeOk():
      earned = result.earned;
      remaining = result.remainingWeight;
  }

  if (remaining <= _epsilon) {
    return RequiredScoreNoRemaining(met: earned >= targetFraction);
  }

  final needed = (targetFraction - earned) / remaining;
  if (needed <= 0) {
    return const RequiredScoreAlreadyAchieved();
  }
  if (needed > 1) {
    return const RequiredScoreNotReachable();
  }

  return RequiredScoreNeeded(percent: _roundUpToOneDecimal(needed * 100));
}

double _roundUpToOneDecimal(double value) {
  // Subtract a tiny epsilon so exact values (70.0) do not round up to 70.1.
  return ((value * 10) - 1e-9).ceilToDouble() / 10;
}

import '../models/grading_scale.dart';

/// A course's running percentage paired with its credit hours.
typedef CoursePercentage = ({double percent, double credits});

/// Applies the grading scale to [percent] and returns the letter and points.
///
/// Boundaries are inclusive on the lower end: 85.0 is an A, 84.99 an A-.
({String letter, double points}) gradeFor(
  double percent,
  GradingScale scale,
) {
  final sorted = [...scale.entries]
    ..sort((a, b) => b.minPercent.compareTo(a.minPercent));
  for (final entry in sorted) {
    if (percent >= entry.minPercent - 1e-9) {
      return (letter: entry.letter, points: entry.points);
    }
  }
  final last = sorted.last;
  return (letter: last.letter, points: last.points);
}

/// Semester GPA weighted by credit hours.
///
/// Courses without a running grade are not passed in. Returns `null` when no
/// course with positive credits remains.
double? semesterGpa(
  Iterable<CoursePercentage> courses,
  GradingScale scale,
) {
  var totalPoints = 0.0;
  var totalCredits = 0.0;

  for (final course in courses) {
    if (course.credits <= 0) continue;
    if (course.percent.isNaN || course.percent.isInfinite) continue;
    final grade = gradeFor(course.percent, scale);
    totalPoints += grade.points * course.credits;
    totalCredits += course.credits;
  }

  if (totalCredits <= 0) return null;
  return totalPoints / totalCredits;
}

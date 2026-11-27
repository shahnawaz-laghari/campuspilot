import 'package:equatable/equatable.dart';

/// One weighted category in a course's grading scheme.
///
/// [weight] is a percentage (0-100). All categories of a course must total
/// 100 for grade calculation to run.
class GradingCategory extends Equatable {
  const GradingCategory({
    this.id = 0,
    required this.courseId,
    required this.name,
    required this.weight,
  });

  final int id;
  final int courseId;
  final String name;
  final double weight;

  GradingCategory copyWith({
    int? id,
    int? courseId,
    String? name,
    double? weight,
  }) {
    return GradingCategory(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      name: name ?? this.name,
      weight: weight ?? this.weight,
    );
  }

  @override
  List<Object?> get props => [id, courseId, name, weight];
}

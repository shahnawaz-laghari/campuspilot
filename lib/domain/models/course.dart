import 'package:equatable/equatable.dart';

/// A subject in one semester.
class Course extends Equatable {
  const Course({
    this.id = 0,
    required this.semesterId,
    required this.name,
    required this.code,
    required this.creditHours,
    this.attendanceThreshold = 0.75,
    this.targetGrade,
    this.archived = false,
  });

  final int id;
  final int semesterId;
  final String name;
  final String code;
  final double creditHours;

  /// Minimum attendance fraction, for example `0.75`.
  final double attendanceThreshold;

  /// Desired final grade as a fraction (0..1), or `null` when not set.
  final double? targetGrade;
  final bool archived;

  Course copyWith({
    int? id,
    int? semesterId,
    String? name,
    String? code,
    double? creditHours,
    double? attendanceThreshold,
    double? targetGrade,
    bool? archived,
    bool clearTargetGrade = false,
  }) {
    return Course(
      id: id ?? this.id,
      semesterId: semesterId ?? this.semesterId,
      name: name ?? this.name,
      code: code ?? this.code,
      creditHours: creditHours ?? this.creditHours,
      attendanceThreshold: attendanceThreshold ?? this.attendanceThreshold,
      targetGrade: clearTargetGrade ? null : (targetGrade ?? this.targetGrade),
      archived: archived ?? this.archived,
    );
  }

  @override
  List<Object?> get props => [
    id,
    semesterId,
    name,
    code,
    creditHours,
    attendanceThreshold,
    targetGrade,
    archived,
  ];
}

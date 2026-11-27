import 'package:equatable/equatable.dart';

/// A subject in one semester.
class Course extends Equatable {
  const Course({
    this.id = 0,
    required this.semesterId,
    required this.name,
    required this.code,
    required this.creditHours,
    this.archived = false,
  });

  final int id;
  final int semesterId;
  final String name;
  final String code;
  final double creditHours;
  final bool archived;

  Course copyWith({
    int? id,
    int? semesterId,
    String? name,
    String? code,
    double? creditHours,
    bool? archived,
  }) {
    return Course(
      id: id ?? this.id,
      semesterId: semesterId ?? this.semesterId,
      name: name ?? this.name,
      code: code ?? this.code,
      creditHours: creditHours ?? this.creditHours,
      archived: archived ?? this.archived,
    );
  }

  @override
  List<Object?> get props => [id, semesterId, name, code, creditHours, archived];
}

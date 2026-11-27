import 'package:equatable/equatable.dart';

/// A semester groups courses. Exactly one semester is active at a time.
class Semester extends Equatable {
  const Semester({
    this.id = 0,
    required this.name,
    required this.startDate,
    required this.endDate,
    this.isActive = false,
  });

  final int id;
  final String name;

  /// UTC midnight of the first day.
  final DateTime startDate;

  /// UTC midnight of the last day.
  final DateTime endDate;
  final bool isActive;

  Semester copyWith({
    int? id,
    String? name,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
  }) {
    return Semester(
      id: id ?? this.id,
      name: name ?? this.name,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [id, name, startDate, endDate, isActive];
}

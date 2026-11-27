import 'package:equatable/equatable.dart';

import 'enums.dart';

/// Attendance for one class slot on one local calendar date.
///
/// [date] is a local calendar date encoded as `YYYY-MM-DD`. Unmarked sessions
/// simply have no record.
class AttendanceRecord extends Equatable {
  const AttendanceRecord({
    this.id = 0,
    required this.classSlotId,
    required this.date,
    required this.status,
  });

  final int id;
  final int classSlotId;

  /// Local date, `YYYY-MM-DD`.
  final String date;
  final AttendanceStatus status;

  AttendanceRecord copyWith({
    int? id,
    int? classSlotId,
    String? date,
    AttendanceStatus? status,
  }) {
    return AttendanceRecord(
      id: id ?? this.id,
      classSlotId: classSlotId ?? this.classSlotId,
      date: date ?? this.date,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [id, classSlotId, date, status];
}

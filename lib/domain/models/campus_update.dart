import 'package:equatable/equatable.dart';

import 'enums.dart';

/// A one-off announcement for a specific date, affecting that occurrence only.
class CampusUpdate extends Equatable {
  const CampusUpdate({
    this.id = 0,
    this.classSlotId,
    this.taskId,
    required this.date,
    required this.kind,
    this.note,
    this.newStartMinutes,
    this.newEndMinutes,
  });

  final int id;
  final int? classSlotId;
  final int? taskId;

  /// Local date, `YYYY-MM-DD`.
  final String date;
  final CampusUpdateKind kind;
  final String? note;

  /// Set for a rescheduled class, in minutes from local midnight.
  final int? newStartMinutes;
  final int? newEndMinutes;

  CampusUpdate copyWith({
    int? id,
    int? classSlotId,
    int? taskId,
    String? date,
    CampusUpdateKind? kind,
    String? note,
    int? newStartMinutes,
    int? newEndMinutes,
    bool clearClassSlot = false,
    bool clearTask = false,
    bool clearNote = false,
  }) {
    return CampusUpdate(
      id: id ?? this.id,
      classSlotId: clearClassSlot ? null : (classSlotId ?? this.classSlotId),
      taskId: clearTask ? null : (taskId ?? this.taskId),
      date: date ?? this.date,
      kind: kind ?? this.kind,
      note: clearNote ? null : (note ?? this.note),
      newStartMinutes: newStartMinutes ?? this.newStartMinutes,
      newEndMinutes: newEndMinutes ?? this.newEndMinutes,
    );
  }

  @override
  List<Object?> get props => [
    id,
    classSlotId,
    taskId,
    date,
    kind,
    note,
    newStartMinutes,
    newEndMinutes,
  ];
}

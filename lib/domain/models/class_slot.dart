import 'package:equatable/equatable.dart';

import 'enums.dart';

/// A weekly recurring class slot.
class ClassSlot extends Equatable {
  const ClassSlot({
    this.id = 0,
    required this.courseId,
    required this.weekday,
    required this.startMinutes,
    required this.endMinutes,
    this.room,
    this.type = ClassType.lecture,
  });

  final int id;
  final int courseId;

  /// 1 = Monday .. 7 = Sunday (matches [DateTime.weekday]).
  final int weekday;

  /// Minutes from local midnight.
  final int startMinutes;
  final int endMinutes;
  final String? room;
  final ClassType type;

  ClassSlot copyWith({
    int? id,
    int? courseId,
    int? weekday,
    int? startMinutes,
    int? endMinutes,
    String? room,
    ClassType? type,
    bool clearRoom = false,
  }) {
    return ClassSlot(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      weekday: weekday ?? this.weekday,
      startMinutes: startMinutes ?? this.startMinutes,
      endMinutes: endMinutes ?? this.endMinutes,
      room: clearRoom ? null : (room ?? this.room),
      type: type ?? this.type,
    );
  }

  @override
  List<Object?> get props => [
    id,
    courseId,
    weekday,
    startMinutes,
    endMinutes,
    room,
    type,
  ];
}

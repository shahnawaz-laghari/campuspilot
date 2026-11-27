import 'package:equatable/equatable.dart';

/// An exam with a topic checklist. Saving an exam also creates an exam task.
class Exam extends Equatable {
  const Exam({
    this.id = 0,
    required this.courseId,
    required this.taskId,
    required this.dueAt,
    this.room,
  });

  final int id;
  final int courseId;

  /// The companion task of type [TaskType.exam].
  final int taskId;

  /// UTC instant.
  final DateTime dueAt;
  final String? room;

  Exam copyWith({
    int? id,
    int? courseId,
    int? taskId,
    DateTime? dueAt,
    String? room,
    bool clearRoom = false,
  }) {
    return Exam(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      taskId: taskId ?? this.taskId,
      dueAt: dueAt ?? this.dueAt,
      room: clearRoom ? null : (room ?? this.room),
    );
  }

  @override
  List<Object?> get props => [id, courseId, taskId, dueAt, room];
}

import 'package:equatable/equatable.dart';

import 'enums.dart';

/// Any work item with a due date.
class Task extends Equatable {
  const Task({
    this.id = 0,
    required this.courseId,
    required this.title,
    required this.type,
    required this.dueAt,
    this.priority = Priority.medium,
    this.status = TaskStatus.notStarted,
    this.notes,
    this.effortHours,
    this.reminderEnabled = true,
    required this.createdAt,
    required this.updatedAt,
    this.completedAt,
  });

  final int id;
  final int courseId;
  final String title;
  final TaskType type;

  /// UTC instant.
  final DateTime dueAt;
  final Priority priority;
  final TaskStatus status;
  final String? notes;
  final double? effortHours;
  final bool reminderEnabled;

  /// UTC instants.
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? completedAt;

  bool get isCompleted => status == TaskStatus.completed;

  Task copyWith({
    int? id,
    int? courseId,
    String? title,
    TaskType? type,
    DateTime? dueAt,
    Priority? priority,
    TaskStatus? status,
    String? notes,
    double? effortHours,
    bool? reminderEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt,
    bool clearNotes = false,
    bool clearEffort = false,
    bool clearCompletedAt = false,
  }) {
    return Task(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      title: title ?? this.title,
      type: type ?? this.type,
      dueAt: dueAt ?? this.dueAt,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      notes: clearNotes ? null : (notes ?? this.notes),
      effortHours: clearEffort ? null : (effortHours ?? this.effortHours),
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: clearCompletedAt ? null : (completedAt ?? this.completedAt),
    );
  }

  @override
  List<Object?> get props => [
    id,
    courseId,
    title,
    type,
    dueAt,
    priority,
    status,
    notes,
    effortHours,
    reminderEnabled,
    createdAt,
    updatedAt,
    completedAt,
  ];
}

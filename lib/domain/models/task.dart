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
    this.categoryId,
    this.score,
    this.maxScore,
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

  /// Links the task to a grading category, making it a graded item.
  final int? categoryId;
  final double? score;
  final double? maxScore;
  final bool reminderEnabled;

  /// UTC instants.
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? completedAt;

  bool get isCompleted => status == TaskStatus.completed;

  double? get percentage {
    final max = maxScore;
    final value = score;
    if (max == null || value == null || max <= 0) return null;
    return value / max;
  }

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
    int? categoryId,
    double? score,
    double? maxScore,
    bool? reminderEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt,
    bool clearNotes = false,
    bool clearEffort = false,
    bool clearCategory = false,
    bool clearScore = false,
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
      categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
      score: clearScore ? null : (score ?? this.score),
      maxScore: clearScore ? null : (maxScore ?? this.maxScore),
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
    categoryId,
    score,
    maxScore,
    reminderEnabled,
    createdAt,
    updatedAt,
    completedAt,
  ];
}

import 'package:equatable/equatable.dart';

/// A folder inside a course's document library.
///
/// [parentId] is null for a top-level folder. Folders may be nested to any
/// depth. [createdAt] is UTC.
class CourseFolder extends Equatable {
  const CourseFolder({
    this.id = 0,
    required this.courseId,
    this.parentId,
    required this.name,
    required this.createdAt,
  });

  final int id;
  final int courseId;
  final int? parentId;
  final String name;
  final DateTime createdAt;

  CourseFolder copyWith({
    int? id,
    int? courseId,
    int? parentId,
    String? name,
    DateTime? createdAt,
    bool clearParent = false,
  }) {
    return CourseFolder(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      parentId: clearParent ? null : (parentId ?? this.parentId),
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, courseId, parentId, name, createdAt];
}

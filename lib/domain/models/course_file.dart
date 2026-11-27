import 'package:equatable/equatable.dart';

/// Metadata for a document stored in the user's local storage.
///
/// The bytes live on disk; [storedPath] is the relative path used by the data
/// layer to read them. [createdAt] is UTC.
class CourseFile extends Equatable {
  const CourseFile({
    this.id = 0,
    required this.courseId,
    this.folderId,
    required this.name,
    required this.storedPath,
    required this.sizeBytes,
    this.mimeType,
    required this.createdAt,
  });

  final int id;
  final int courseId;

  /// Null means the file is at the course root.
  final int? folderId;
  final String name;
  final String storedPath;
  final int sizeBytes;
  final String? mimeType;
  final DateTime createdAt;

  CourseFile copyWith({
    int? id,
    int? courseId,
    int? folderId,
    String? name,
    String? storedPath,
    int? sizeBytes,
    String? mimeType,
    DateTime? createdAt,
    bool clearFolder = false,
    bool clearMime = false,
  }) {
    return CourseFile(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      folderId: clearFolder ? null : (folderId ?? this.folderId),
      name: name ?? this.name,
      storedPath: storedPath ?? this.storedPath,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      mimeType: clearMime ? null : (mimeType ?? this.mimeType),
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// A short human-readable size, calculated in the domain layer so widgets
  /// never contain formatting rules.
  String get sizeLabel {
    if (sizeBytes < 1024) return '$sizeBytes B';
    if (sizeBytes < 1024 * 1024) {
      return '${(sizeBytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(sizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  @override
  List<Object?> get props => [
    id,
    courseId,
    folderId,
    name,
    storedPath,
    sizeBytes,
    mimeType,
    createdAt,
  ];
}

import 'package:equatable/equatable.dart';

/// One revision topic of an exam.
class ExamTopic extends Equatable {
  const ExamTopic({
    this.id = 0,
    required this.examId,
    required this.title,
    this.done = false,
  });

  final int id;
  final int examId;
  final String title;
  final bool done;

  ExamTopic copyWith({int? id, int? examId, String? title, bool? done}) {
    return ExamTopic(
      id: id ?? this.id,
      examId: examId ?? this.examId,
      title: title ?? this.title,
      done: done ?? this.done,
    );
  }

  @override
  List<Object?> get props => [id, examId, title, done];
}

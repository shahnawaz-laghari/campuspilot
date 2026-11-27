import '../models/exam.dart';
import '../models/exam_topic.dart';

/// Storage for exams and their revision topics.
abstract class ExamRepository {
  Stream<List<Exam>> watchAll();

  Future<List<Exam>> getAll();

  Future<Exam?> getById(int id);

  Future<int> create(Exam exam);

  Future<void> update(Exam exam);

  Future<void> delete(int id);

  Stream<List<ExamTopic>> watchTopics(int examId);

  Future<List<ExamTopic>> getTopics(int examId);

  Future<int> addTopic(ExamTopic topic);

  Future<void> updateTopic(ExamTopic topic);

  Future<void> deleteTopic(int id);
}

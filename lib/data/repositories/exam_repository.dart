import 'package:drift/drift.dart';

import '../../domain/models/exam.dart';
import '../../domain/models/exam_topic.dart';
import '../../domain/repositories/exam_repository.dart';
import '../database.dart';
import '../mappers.dart';

class DriftExamRepository implements ExamRepository {
  DriftExamRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Exam>> watchAll() {
    final query = _db.select(_db.examRows)
      ..orderBy([(t) => OrderingTerm.asc(t.dueAt)]);
    return query.watch().map((rows) => rows.map((r) => r.toDomain()).toList());
  }

  @override
  Future<List<Exam>> getAll() async {
    final query = _db.select(_db.examRows)
      ..orderBy([(t) => OrderingTerm.asc(t.dueAt)]);
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<Exam?> getById(int id) async {
    final query = _db.select(_db.examRows)..where((t) => t.id.equals(id));
    final row = await query.getSingleOrNull();
    return row?.toDomain();
  }

  @override
  Future<int> create(Exam exam) {
    return _db.into(_db.examRows).insert(examToCompanion(exam));
  }

  @override
  Future<void> update(Exam exam) async {
    await (_db.update(
      _db.examRows,
    )..where((t) => t.id.equals(exam.id))).write(examToCompanion(exam));
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(_db.examRows)..where((t) => t.id.equals(id))).go();
  }

  @override
  Stream<List<ExamTopic>> watchTopics(int examId) {
    final query = _db.select(_db.examTopicRows)
      ..where((t) => t.examId.equals(examId))
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    return query.watch().map((rows) => rows.map((r) => r.toDomain()).toList());
  }

  @override
  Future<List<ExamTopic>> getTopics(int examId) async {
    final query = _db.select(_db.examTopicRows)
      ..where((t) => t.examId.equals(examId))
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<int> addTopic(ExamTopic topic) {
    return _db
        .into(_db.examTopicRows)
        .insert(examTopicToCompanion(topic));
  }

  @override
  Future<void> updateTopic(ExamTopic topic) async {
    await (_db.update(
      _db.examTopicRows,
    )..where((t) => t.id.equals(topic.id))).write(
      examTopicToCompanion(topic),
    );
  }

  @override
  Future<void> deleteTopic(int id) async {
    await (_db.delete(_db.examTopicRows)..where((t) => t.id.equals(id))).go();
  }
}

import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/services/task_filter.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  final tasks = [
    buildTask(
      id: 1,
      courseId: 1,
      title: 'Lab report 3',
      type: TaskType.lab,
      priority: Priority.high,
      status: TaskStatus.inProgress,
    ),
    buildTask(
      id: 2,
      courseId: 2,
      title: 'Read chapter 4',
      type: TaskType.reading,
      priority: Priority.low,
      status: TaskStatus.completed,
    ),
    buildTask(
      id: 3,
      courseId: 1,
      title: 'QUIZ on graphs',
      type: TaskType.quiz,
      priority: Priority.medium,
      status: TaskStatus.notStarted,
    ),
  ];

  test('no filters returns all', () {
    expect(filterTasks(tasks, const TaskFilter()).length, 3);
  });

  test('course filter', () {
    final result = filterTasks(tasks, const TaskFilter(courseId: 1));
    expect(result.map((t) => t.id), [1, 3]);
  });

  test('type filter', () {
    final result = filterTasks(tasks, const TaskFilter(type: TaskType.quiz));
    expect(result.map((t) => t.id), [3]);
  });

  test('priority filter', () {
    final result = filterTasks(tasks, const TaskFilter(priority: Priority.low));
    expect(result.map((t) => t.id), [2]);
  });

  test('status filter', () {
    final result = filterTasks(
      tasks,
      const TaskFilter(status: TaskStatus.completed),
    );
    expect(result.map((t) => t.id), [2]);
  });

  test('all filters combined', () {
    final result = filterTasks(
      tasks,
      const TaskFilter(
        courseId: 1,
        type: TaskType.quiz,
        priority: Priority.medium,
        status: TaskStatus.notStarted,
      ),
    );
    expect(result.map((t) => t.id), [3]);
  });

  test('text query is case-insensitive and matches the title', () {
    expect(
      filterTasks(tasks, const TaskFilter(query: 'quiz')).map((t) => t.id),
      [3],
    );
    expect(
      filterTasks(tasks, const TaskFilter(query: '  LAB  ')).map((t) => t.id),
      [1],
    );
  });

  test('no matches returns an empty list', () {
    expect(filterTasks(tasks, const TaskFilter(query: 'nope')), isEmpty);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../../domain/models/semester.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/empty_state.dart';

class CoursesScreen extends ConsumerWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesAsync = ref.watch(coursesProvider);
    final courses = coursesAsync.value ?? const <Course>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text(S.coursesTitle),
        actions: [
          IconButton(
            onPressed: () => _showCopyCourses(context, ref),
            icon: const Icon(Icons.copy_all_outlined),
            tooltip: S.copyCourses,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/courses/new'),
        icon: const Icon(Icons.add),
        label: const Text(S.addCourse),
      ),
      body: coursesAsync.hasError
          ? ErrorState(onRetry: () => ref.invalidate(coursesProvider))
          : courses.isEmpty
          ? const EmptyState(
              message: S.noCoursesYet,
              icon: Icons.menu_book_outlined,
            )
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 96),
              itemCount: courses.length,
              itemBuilder: (context, index) {
                final course = courses[index];

                return Card(
                  child: ListTile(
                    onTap: () => context.push('/courses/${course.id}'),
                    title: Text('${course.code} · ${course.name}'),
                    subtitle: Text(
                      '${course.creditHours.toStringAsFixed(1)} credits'
                      '${course.archived ? ' · ${S.archivedCourses}' : ''}',
                    ),
                  ),
                );
              },
            ),
    );
  }

  Future<void> _showCopyCourses(BuildContext context, WidgetRef ref) async {
    final semesters = ref.read(semestersProvider).value ?? const <Semester>[];
    final active = ref.read(activeSemesterProvider).value;
    final sources = semesters
        .where((semester) => semester.id != active?.id)
        .toList();

    if (active == null || sources.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(S.noSemestersToCopy)),
      );
      return;
    }

    final source = await showDialog<Semester>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text(S.copyCoursesTitle),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(S.copyCoursesBody),
          ),
          const SizedBox(height: 8),
          for (final semester in sources)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(semester),
              child: Text(semester.name),
            ),
        ],
      ),
    );
    if (source == null) return;

    await ref
        .read(courseRepositoryProvider)
        .copyCoursesFrom(source.id, active.id);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(S.copyCoursesDone)),
      );
    }
  }
}

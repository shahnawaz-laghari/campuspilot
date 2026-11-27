import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../../domain/models/semester.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/empty_state.dart';

class CoursesScreen extends ConsumerStatefulWidget {
  const CoursesScreen({super.key});

  @override
  ConsumerState<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends ConsumerState<CoursesScreen> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final coursesAsync = ref.watch(coursesProvider);
    final courses = coursesAsync.value ?? const <Course>[];
    final query = _query.trim().toLowerCase();
    final visible = query.isEmpty
        ? courses
        : courses
            .where(
              (course) =>
                  course.name.toLowerCase().contains(query) ||
                  course.code.toLowerCase().contains(query),
            )
            .toList();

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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: TextField(
              controller: _search,
              textInputAction: TextInputAction.search,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: S.searchCoursesHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        tooltip: S.clearFilters,
                        onPressed: () {
                          _search.clear();
                          setState(() => _query = '');
                        },
                      ),
              ),
            ),
          ),
          Expanded(
            child: coursesAsync.hasError
                ? ErrorState(onRetry: () => ref.invalidate(coursesProvider))
                : courses.isEmpty
                ? const EmptyState(
                    message: S.noCoursesYet,
                    icon: Icons.menu_book_outlined,
                  )
                : visible.isEmpty
                ? EmptyState(
                    message: S.noMatchingCourses,
                    icon: Icons.search_off_outlined,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 96),
                    itemCount: visible.length,
                    itemBuilder: (context, index) {
                      final course = visible[index];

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
          ),
        ],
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

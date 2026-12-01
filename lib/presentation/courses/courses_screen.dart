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
            icon: const Icon(Icons.copy_all_rounded),
            tooltip: S.copyCourses,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/courses/new'),
        icon: const Icon(Icons.add_rounded),
        label: const Text(S.addCourse),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _search,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: S.searchCoursesHint,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        tooltip: S.clearFilters,
                        onPressed: () {
                          _search.clear();
                          setState(() => _query = '');
                        },
                      ),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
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
                    icon: Icons.search_off_rounded,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(
                      left: 12,
                      right: 12,
                      top: 4,
                      bottom: 100,
                    ),
                    itemCount: visible.length,
                    itemBuilder: (context, index) {
                      final course = visible[index];
                      final scheme = Theme.of(context).colorScheme;

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          leading: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: scheme.primaryContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.book_rounded,
                              color: scheme.onPrimaryContainer,
                            ),
                          ),
                          title: Text(
                            '${course.code} - ${course.name}',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w500),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              '${course.creditHours.toStringAsFixed(1)} credits'
                              '${course.archived ? ' - ${S.archivedCourses}' : ''}',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                          ),
                          trailing: Icon(
                            Icons.chevron_right_rounded,
                            color: scheme.onSurfaceVariant,
                          ),
                          onTap: () => context.push('/courses/${course.id}'),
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
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text(S.noSemestersToCopy)));
      return;
    }

    final source = await showDialog<Semester>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(S.copyCoursesTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(S.copyCoursesBody),
            const SizedBox(height: 16),
            ...sources.map(
              (semester) => ListTile(
                leading: const Icon(Icons.calendar_today_rounded),
                title: Text(semester.name),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                onTap: () => Navigator.of(context).pop(semester),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(S.cancel),
          ),
        ],
      ),
    );
    if (source == null) return;

    await ref
        .read(courseRepositoryProvider)
        .copyCoursesFrom(source.id, active.id);
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text(S.copyCoursesDone)));
    }
  }
}

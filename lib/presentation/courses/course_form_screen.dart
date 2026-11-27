import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../../domain/services/task_validator.dart';
import '../providers.dart';
import '../semester_service.dart';
import '../strings.dart';

class CourseFormScreen extends ConsumerStatefulWidget {
  const CourseFormScreen({super.key, this.courseId});

  final int? courseId;

  @override
  ConsumerState<CourseFormScreen> createState() => _CourseFormScreenState();
}

class _CourseFormScreenState extends ConsumerState<CourseFormScreen> {
  final _name = TextEditingController();
  final _code = TextEditingController();
  final _credits = TextEditingController(text: '3');
  final _threshold = TextEditingController(text: '75');
  final _target = TextEditingController();

  Course? _existing;
  ValidationResult _validation = const ValidationResult.valid();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final courses = ref.read(coursesProvider).value ?? const <Course>[];
    for (final course in courses) {
      if (course.id == widget.courseId) {
        _existing = course;
        break;
      }
    }
    final existing = _existing;
    if (existing != null) {
      _name.text = existing.name;
      _code.text = existing.code;
      _credits.text = existing.creditHours.toString();
      _threshold.text = (existing.attendanceThreshold * 100).toStringAsFixed(0);
      _target.text = existing.targetGrade == null
          ? ''
          : (existing.targetGrade! * 100).toStringAsFixed(0);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _code.dispose();
    _credits.dispose();
    _threshold.dispose();
    _target.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final credits = double.tryParse(_credits.text.trim());
    final thresholdPercent = double.tryParse(_threshold.text.trim());
    final targetPercent = _target.text.trim().isEmpty
        ? null
        : double.tryParse(_target.text.trim());

    final result = validateCourse(
      CourseDraft(
        name: _name.text,
        code: _code.text,
        creditHours: credits,
        attendanceThreshold: thresholdPercent == null
            ? null
            : thresholdPercent / 100,
        targetGrade: targetPercent == null ? null : targetPercent / 100,
      ),
    );
    setState(() => _validation = result);
    if (!result.isValid || _saving) return;

    setState(() => _saving = true);
    try {
      final repository = ref.read(courseRepositoryProvider);
      final semesterId = _existing?.semesterId ??
          await ref.read(semesterServiceProvider).ensureActiveId();

      final draft = Course(
        id: _existing?.id ?? 0,
        semesterId: semesterId,
        name: _name.text.trim(),
        code: _code.text.trim(),
        creditHours: credits!,
        attendanceThreshold: thresholdPercent! / 100,
        targetGrade: targetPercent == null ? null : targetPercent / 100,
        archived: _existing?.archived ?? false,
      );

      if (_existing == null) {
        final id = await repository.create(draft);
        if (!mounted) return;
        context.pushReplacement('/courses/$id');
      } else {
        await repository.update(draft);
        if (!mounted) return;
        context.pop();
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_existing == null ? S.addCourse : S.editCourse),
        actions: [
          IconButton(
            onPressed: _saving ? null : _save,
            icon: const Icon(Icons.check),
            tooltip: S.save,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: S.courseName,
              errorText: _validation.messageFor(CourseFields.name),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _code,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              labelText: S.courseCode,
              errorText: _validation.messageFor(CourseFields.code),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _credits,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: S.creditHours,
              errorText: _validation.messageFor(CourseFields.credits),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _threshold,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: S.attendanceThreshold,
              errorText: _validation.messageFor(CourseFields.threshold),
              helperText: '75',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _target,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: S.targetGrade,
              errorText: _validation.messageFor(CourseFields.targetGrade),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(_saving ? S.loading : S.save),
          ),
        ],
      ),
    );
  }
}

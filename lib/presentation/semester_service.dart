import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/course.dart';
import '../domain/models/semester.dart';
import 'providers.dart';

/// Ensures there is an active semester so the app is usable immediately.
class SemesterService {
  SemesterService(this._ref);

  final Ref _ref;

  Future<Semester> ensureActive() async {
    final repository = _ref.read(semesterRepositoryProvider);
    final existing = await repository.getActive();
    if (existing != null) return existing;

    final now = _ref.read(clockProvider)().toLocal();
    final start = DateTime.utc(now.year, now.month, now.day);
    final id = await repository.create(
      Semester(
        name: 'My Semester',
        startDate: start,
        endDate: start.add(const Duration(days: 120)),
        isActive: true,
      ),
    );
    final all = await repository.getAll();
    for (final semester in all) {
      if (semester.id == id) return semester;
    }
    return all.first;
  }

  Future<int> ensureActiveId() async => (await ensureActive()).id;
}

final semesterServiceProvider = Provider<SemesterService>(
  (ref) => SemesterService(ref),
);

String courseDisplayName(Course course) => '${course.code} · ${course.name}';

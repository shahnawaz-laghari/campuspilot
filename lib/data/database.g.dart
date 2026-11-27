// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SemesterRowsTable extends SemesterRows
    with TableInfo<$SemesterRowsTable, SemesterRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SemesterRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    startDate,
    endDate,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'semester_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<SemesterRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SemesterRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SemesterRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $SemesterRowsTable createAlias(String alias) {
    return $SemesterRowsTable(attachedDatabase, alias);
  }
}

class SemesterRow extends DataClass implements Insertable<SemesterRow> {
  final int id;
  final String name;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;
  const SemesterRow({
    required this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  SemesterRowsCompanion toCompanion(bool nullToAbsent) {
    return SemesterRowsCompanion(
      id: Value(id),
      name: Value(name),
      startDate: Value(startDate),
      endDate: Value(endDate),
      isActive: Value(isActive),
    );
  }

  factory SemesterRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SemesterRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  SemesterRow copyWith({
    int? id,
    String? name,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
  }) => SemesterRow(
    id: id ?? this.id,
    name: name ?? this.name,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    isActive: isActive ?? this.isActive,
  );
  SemesterRow copyWithCompanion(SemesterRowsCompanion data) {
    return SemesterRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SemesterRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, startDate, endDate, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SemesterRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.isActive == this.isActive);
}

class SemesterRowsCompanion extends UpdateCompanion<SemesterRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<bool> isActive;
  const SemesterRowsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  SemesterRowsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime startDate,
    required DateTime endDate,
    this.isActive = const Value.absent(),
  }) : name = Value(name),
       startDate = Value(startDate),
       endDate = Value(endDate);
  static Insertable<SemesterRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (isActive != null) 'is_active': isActive,
    });
  }

  SemesterRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<bool>? isActive,
  }) {
    return SemesterRowsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SemesterRowsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $CourseRowsTable extends CourseRows
    with TableInfo<$CourseRowsTable, CourseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _semesterIdMeta = const VerificationMeta(
    'semesterId',
  );
  @override
  late final GeneratedColumn<int> semesterId = GeneratedColumn<int>(
    'semester_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES semester_rows (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creditHoursMeta = const VerificationMeta(
    'creditHours',
  );
  @override
  late final GeneratedColumn<double> creditHours = GeneratedColumn<double>(
    'credit_hours',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attendanceThresholdMeta =
      const VerificationMeta('attendanceThreshold');
  @override
  late final GeneratedColumn<double> attendanceThreshold =
      GeneratedColumn<double>(
        'attendance_threshold',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.75),
      );
  static const VerificationMeta _targetGradeMeta = const VerificationMeta(
    'targetGrade',
  );
  @override
  late final GeneratedColumn<double> targetGrade = GeneratedColumn<double>(
    'target_grade',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    semesterId,
    name,
    code,
    creditHours,
    attendanceThreshold,
    targetGrade,
    archived,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('semester_id')) {
      context.handle(
        _semesterIdMeta,
        semesterId.isAcceptableOrUnknown(data['semester_id']!, _semesterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('credit_hours')) {
      context.handle(
        _creditHoursMeta,
        creditHours.isAcceptableOrUnknown(
          data['credit_hours']!,
          _creditHoursMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_creditHoursMeta);
    }
    if (data.containsKey('attendance_threshold')) {
      context.handle(
        _attendanceThresholdMeta,
        attendanceThreshold.isAcceptableOrUnknown(
          data['attendance_threshold']!,
          _attendanceThresholdMeta,
        ),
      );
    }
    if (data.containsKey('target_grade')) {
      context.handle(
        _targetGradeMeta,
        targetGrade.isAcceptableOrUnknown(
          data['target_grade']!,
          _targetGradeMeta,
        ),
      );
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CourseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      semesterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}semester_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      creditHours: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_hours'],
      )!,
      attendanceThreshold: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}attendance_threshold'],
      )!,
      targetGrade: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_grade'],
      ),
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
    );
  }

  @override
  $CourseRowsTable createAlias(String alias) {
    return $CourseRowsTable(attachedDatabase, alias);
  }
}

class CourseRow extends DataClass implements Insertable<CourseRow> {
  final int id;
  final int semesterId;
  final String name;
  final String code;
  final double creditHours;
  final double attendanceThreshold;
  final double? targetGrade;
  final bool archived;
  const CourseRow({
    required this.id,
    required this.semesterId,
    required this.name,
    required this.code,
    required this.creditHours,
    required this.attendanceThreshold,
    this.targetGrade,
    required this.archived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['semester_id'] = Variable<int>(semesterId);
    map['name'] = Variable<String>(name);
    map['code'] = Variable<String>(code);
    map['credit_hours'] = Variable<double>(creditHours);
    map['attendance_threshold'] = Variable<double>(attendanceThreshold);
    if (!nullToAbsent || targetGrade != null) {
      map['target_grade'] = Variable<double>(targetGrade);
    }
    map['archived'] = Variable<bool>(archived);
    return map;
  }

  CourseRowsCompanion toCompanion(bool nullToAbsent) {
    return CourseRowsCompanion(
      id: Value(id),
      semesterId: Value(semesterId),
      name: Value(name),
      code: Value(code),
      creditHours: Value(creditHours),
      attendanceThreshold: Value(attendanceThreshold),
      targetGrade: targetGrade == null && nullToAbsent
          ? const Value.absent()
          : Value(targetGrade),
      archived: Value(archived),
    );
  }

  factory CourseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseRow(
      id: serializer.fromJson<int>(json['id']),
      semesterId: serializer.fromJson<int>(json['semesterId']),
      name: serializer.fromJson<String>(json['name']),
      code: serializer.fromJson<String>(json['code']),
      creditHours: serializer.fromJson<double>(json['creditHours']),
      attendanceThreshold: serializer.fromJson<double>(
        json['attendanceThreshold'],
      ),
      targetGrade: serializer.fromJson<double?>(json['targetGrade']),
      archived: serializer.fromJson<bool>(json['archived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'semesterId': serializer.toJson<int>(semesterId),
      'name': serializer.toJson<String>(name),
      'code': serializer.toJson<String>(code),
      'creditHours': serializer.toJson<double>(creditHours),
      'attendanceThreshold': serializer.toJson<double>(attendanceThreshold),
      'targetGrade': serializer.toJson<double?>(targetGrade),
      'archived': serializer.toJson<bool>(archived),
    };
  }

  CourseRow copyWith({
    int? id,
    int? semesterId,
    String? name,
    String? code,
    double? creditHours,
    double? attendanceThreshold,
    Value<double?> targetGrade = const Value.absent(),
    bool? archived,
  }) => CourseRow(
    id: id ?? this.id,
    semesterId: semesterId ?? this.semesterId,
    name: name ?? this.name,
    code: code ?? this.code,
    creditHours: creditHours ?? this.creditHours,
    attendanceThreshold: attendanceThreshold ?? this.attendanceThreshold,
    targetGrade: targetGrade.present ? targetGrade.value : this.targetGrade,
    archived: archived ?? this.archived,
  );
  CourseRow copyWithCompanion(CourseRowsCompanion data) {
    return CourseRow(
      id: data.id.present ? data.id.value : this.id,
      semesterId: data.semesterId.present
          ? data.semesterId.value
          : this.semesterId,
      name: data.name.present ? data.name.value : this.name,
      code: data.code.present ? data.code.value : this.code,
      creditHours: data.creditHours.present
          ? data.creditHours.value
          : this.creditHours,
      attendanceThreshold: data.attendanceThreshold.present
          ? data.attendanceThreshold.value
          : this.attendanceThreshold,
      targetGrade: data.targetGrade.present
          ? data.targetGrade.value
          : this.targetGrade,
      archived: data.archived.present ? data.archived.value : this.archived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseRow(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('creditHours: $creditHours, ')
          ..write('attendanceThreshold: $attendanceThreshold, ')
          ..write('targetGrade: $targetGrade, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    semesterId,
    name,
    code,
    creditHours,
    attendanceThreshold,
    targetGrade,
    archived,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseRow &&
          other.id == this.id &&
          other.semesterId == this.semesterId &&
          other.name == this.name &&
          other.code == this.code &&
          other.creditHours == this.creditHours &&
          other.attendanceThreshold == this.attendanceThreshold &&
          other.targetGrade == this.targetGrade &&
          other.archived == this.archived);
}

class CourseRowsCompanion extends UpdateCompanion<CourseRow> {
  final Value<int> id;
  final Value<int> semesterId;
  final Value<String> name;
  final Value<String> code;
  final Value<double> creditHours;
  final Value<double> attendanceThreshold;
  final Value<double?> targetGrade;
  final Value<bool> archived;
  const CourseRowsCompanion({
    this.id = const Value.absent(),
    this.semesterId = const Value.absent(),
    this.name = const Value.absent(),
    this.code = const Value.absent(),
    this.creditHours = const Value.absent(),
    this.attendanceThreshold = const Value.absent(),
    this.targetGrade = const Value.absent(),
    this.archived = const Value.absent(),
  });
  CourseRowsCompanion.insert({
    this.id = const Value.absent(),
    required int semesterId,
    required String name,
    required String code,
    required double creditHours,
    this.attendanceThreshold = const Value.absent(),
    this.targetGrade = const Value.absent(),
    this.archived = const Value.absent(),
  }) : semesterId = Value(semesterId),
       name = Value(name),
       code = Value(code),
       creditHours = Value(creditHours);
  static Insertable<CourseRow> custom({
    Expression<int>? id,
    Expression<int>? semesterId,
    Expression<String>? name,
    Expression<String>? code,
    Expression<double>? creditHours,
    Expression<double>? attendanceThreshold,
    Expression<double>? targetGrade,
    Expression<bool>? archived,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (semesterId != null) 'semester_id': semesterId,
      if (name != null) 'name': name,
      if (code != null) 'code': code,
      if (creditHours != null) 'credit_hours': creditHours,
      if (attendanceThreshold != null)
        'attendance_threshold': attendanceThreshold,
      if (targetGrade != null) 'target_grade': targetGrade,
      if (archived != null) 'archived': archived,
    });
  }

  CourseRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? semesterId,
    Value<String>? name,
    Value<String>? code,
    Value<double>? creditHours,
    Value<double>? attendanceThreshold,
    Value<double?>? targetGrade,
    Value<bool>? archived,
  }) {
    return CourseRowsCompanion(
      id: id ?? this.id,
      semesterId: semesterId ?? this.semesterId,
      name: name ?? this.name,
      code: code ?? this.code,
      creditHours: creditHours ?? this.creditHours,
      attendanceThreshold: attendanceThreshold ?? this.attendanceThreshold,
      targetGrade: targetGrade ?? this.targetGrade,
      archived: archived ?? this.archived,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (semesterId.present) {
      map['semester_id'] = Variable<int>(semesterId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (creditHours.present) {
      map['credit_hours'] = Variable<double>(creditHours.value);
    }
    if (attendanceThreshold.present) {
      map['attendance_threshold'] = Variable<double>(attendanceThreshold.value);
    }
    if (targetGrade.present) {
      map['target_grade'] = Variable<double>(targetGrade.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseRowsCompanion(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('creditHours: $creditHours, ')
          ..write('attendanceThreshold: $attendanceThreshold, ')
          ..write('targetGrade: $targetGrade, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }
}

class $GradingCategoryRowsTable extends GradingCategoryRows
    with TableInfo<$GradingCategoryRowsTable, GradingCategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GradingCategoryRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta(
    'courseId',
  );
  @override
  late final GeneratedColumn<int> courseId = GeneratedColumn<int>(
    'course_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES course_rows (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
    'weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, courseId, name, weight];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grading_category_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<GradingCategoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('weight')) {
      context.handle(
        _weightMeta,
        weight.isAcceptableOrUnknown(data['weight']!, _weightMeta),
      );
    } else if (isInserting) {
      context.missing(_weightMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GradingCategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GradingCategoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}course_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      weight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight'],
      )!,
    );
  }

  @override
  $GradingCategoryRowsTable createAlias(String alias) {
    return $GradingCategoryRowsTable(attachedDatabase, alias);
  }
}

class GradingCategoryRow extends DataClass
    implements Insertable<GradingCategoryRow> {
  final int id;
  final int courseId;
  final String name;
  final double weight;
  const GradingCategoryRow({
    required this.id,
    required this.courseId,
    required this.name,
    required this.weight,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['course_id'] = Variable<int>(courseId);
    map['name'] = Variable<String>(name);
    map['weight'] = Variable<double>(weight);
    return map;
  }

  GradingCategoryRowsCompanion toCompanion(bool nullToAbsent) {
    return GradingCategoryRowsCompanion(
      id: Value(id),
      courseId: Value(courseId),
      name: Value(name),
      weight: Value(weight),
    );
  }

  factory GradingCategoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GradingCategoryRow(
      id: serializer.fromJson<int>(json['id']),
      courseId: serializer.fromJson<int>(json['courseId']),
      name: serializer.fromJson<String>(json['name']),
      weight: serializer.fromJson<double>(json['weight']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'courseId': serializer.toJson<int>(courseId),
      'name': serializer.toJson<String>(name),
      'weight': serializer.toJson<double>(weight),
    };
  }

  GradingCategoryRow copyWith({
    int? id,
    int? courseId,
    String? name,
    double? weight,
  }) => GradingCategoryRow(
    id: id ?? this.id,
    courseId: courseId ?? this.courseId,
    name: name ?? this.name,
    weight: weight ?? this.weight,
  );
  GradingCategoryRow copyWithCompanion(GradingCategoryRowsCompanion data) {
    return GradingCategoryRow(
      id: data.id.present ? data.id.value : this.id,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      name: data.name.present ? data.name.value : this.name,
      weight: data.weight.present ? data.weight.value : this.weight,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GradingCategoryRow(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('name: $name, ')
          ..write('weight: $weight')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, courseId, name, weight);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GradingCategoryRow &&
          other.id == this.id &&
          other.courseId == this.courseId &&
          other.name == this.name &&
          other.weight == this.weight);
}

class GradingCategoryRowsCompanion extends UpdateCompanion<GradingCategoryRow> {
  final Value<int> id;
  final Value<int> courseId;
  final Value<String> name;
  final Value<double> weight;
  const GradingCategoryRowsCompanion({
    this.id = const Value.absent(),
    this.courseId = const Value.absent(),
    this.name = const Value.absent(),
    this.weight = const Value.absent(),
  });
  GradingCategoryRowsCompanion.insert({
    this.id = const Value.absent(),
    required int courseId,
    required String name,
    required double weight,
  }) : courseId = Value(courseId),
       name = Value(name),
       weight = Value(weight);
  static Insertable<GradingCategoryRow> custom({
    Expression<int>? id,
    Expression<int>? courseId,
    Expression<String>? name,
    Expression<double>? weight,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseId != null) 'course_id': courseId,
      if (name != null) 'name': name,
      if (weight != null) 'weight': weight,
    });
  }

  GradingCategoryRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? courseId,
    Value<String>? name,
    Value<double>? weight,
  }) {
    return GradingCategoryRowsCompanion(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      name: name ?? this.name,
      weight: weight ?? this.weight,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<int>(courseId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GradingCategoryRowsCompanion(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('name: $name, ')
          ..write('weight: $weight')
          ..write(')'))
        .toString();
  }
}

class $TaskRowsTable extends TaskRows with TableInfo<$TaskRowsTable, TaskRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaskRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta(
    'courseId',
  );
  @override
  late final GeneratedColumn<int> courseId = GeneratedColumn<int>(
    'course_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES course_rows (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _effortHoursMeta = const VerificationMeta(
    'effortHours',
  );
  @override
  late final GeneratedColumn<double> effortHours = GeneratedColumn<double>(
    'effort_hours',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES grading_category_rows (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<double> score = GeneratedColumn<double>(
    'score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxScoreMeta = const VerificationMeta(
    'maxScore',
  );
  @override
  late final GeneratedColumn<double> maxScore = GeneratedColumn<double>(
    'max_score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderEnabledMeta = const VerificationMeta(
    'reminderEnabled',
  );
  @override
  late final GeneratedColumn<bool> reminderEnabled = GeneratedColumn<bool>(
    'reminder_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reminder_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    courseId,
    title,
    type,
    dueAt,
    priority,
    status,
    notes,
    effortHours,
    categoryId,
    score,
    maxScore,
    reminderEnabled,
    createdAt,
    updatedAt,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'task_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<TaskRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('effort_hours')) {
      context.handle(
        _effortHoursMeta,
        effortHours.isAcceptableOrUnknown(
          data['effort_hours']!,
          _effortHoursMeta,
        ),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    }
    if (data.containsKey('max_score')) {
      context.handle(
        _maxScoreMeta,
        maxScore.isAcceptableOrUnknown(data['max_score']!, _maxScoreMeta),
      );
    }
    if (data.containsKey('reminder_enabled')) {
      context.handle(
        _reminderEnabledMeta,
        reminderEnabled.isAcceptableOrUnknown(
          data['reminder_enabled']!,
          _reminderEnabledMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TaskRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}course_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      effortHours: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}effort_hours'],
      ),
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      ),
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}score'],
      ),
      maxScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_score'],
      ),
      reminderEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reminder_enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $TaskRowsTable createAlias(String alias) {
    return $TaskRowsTable(attachedDatabase, alias);
  }
}

class TaskRow extends DataClass implements Insertable<TaskRow> {
  final int id;
  final int courseId;
  final String title;
  final String type;
  final DateTime dueAt;
  final String priority;
  final String status;
  final String? notes;
  final double? effortHours;
  final int? categoryId;
  final double? score;
  final double? maxScore;
  final bool reminderEnabled;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? completedAt;
  const TaskRow({
    required this.id,
    required this.courseId,
    required this.title,
    required this.type,
    required this.dueAt,
    required this.priority,
    required this.status,
    this.notes,
    this.effortHours,
    this.categoryId,
    this.score,
    this.maxScore,
    required this.reminderEnabled,
    required this.createdAt,
    required this.updatedAt,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['course_id'] = Variable<int>(courseId);
    map['title'] = Variable<String>(title);
    map['type'] = Variable<String>(type);
    map['due_at'] = Variable<DateTime>(dueAt);
    map['priority'] = Variable<String>(priority);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || effortHours != null) {
      map['effort_hours'] = Variable<double>(effortHours);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    if (!nullToAbsent || score != null) {
      map['score'] = Variable<double>(score);
    }
    if (!nullToAbsent || maxScore != null) {
      map['max_score'] = Variable<double>(maxScore);
    }
    map['reminder_enabled'] = Variable<bool>(reminderEnabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  TaskRowsCompanion toCompanion(bool nullToAbsent) {
    return TaskRowsCompanion(
      id: Value(id),
      courseId: Value(courseId),
      title: Value(title),
      type: Value(type),
      dueAt: Value(dueAt),
      priority: Value(priority),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      effortHours: effortHours == null && nullToAbsent
          ? const Value.absent()
          : Value(effortHours),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      score: score == null && nullToAbsent
          ? const Value.absent()
          : Value(score),
      maxScore: maxScore == null && nullToAbsent
          ? const Value.absent()
          : Value(maxScore),
      reminderEnabled: Value(reminderEnabled),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory TaskRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskRow(
      id: serializer.fromJson<int>(json['id']),
      courseId: serializer.fromJson<int>(json['courseId']),
      title: serializer.fromJson<String>(json['title']),
      type: serializer.fromJson<String>(json['type']),
      dueAt: serializer.fromJson<DateTime>(json['dueAt']),
      priority: serializer.fromJson<String>(json['priority']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
      effortHours: serializer.fromJson<double?>(json['effortHours']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      score: serializer.fromJson<double?>(json['score']),
      maxScore: serializer.fromJson<double?>(json['maxScore']),
      reminderEnabled: serializer.fromJson<bool>(json['reminderEnabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'courseId': serializer.toJson<int>(courseId),
      'title': serializer.toJson<String>(title),
      'type': serializer.toJson<String>(type),
      'dueAt': serializer.toJson<DateTime>(dueAt),
      'priority': serializer.toJson<String>(priority),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
      'effortHours': serializer.toJson<double?>(effortHours),
      'categoryId': serializer.toJson<int?>(categoryId),
      'score': serializer.toJson<double?>(score),
      'maxScore': serializer.toJson<double?>(maxScore),
      'reminderEnabled': serializer.toJson<bool>(reminderEnabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  TaskRow copyWith({
    int? id,
    int? courseId,
    String? title,
    String? type,
    DateTime? dueAt,
    String? priority,
    String? status,
    Value<String?> notes = const Value.absent(),
    Value<double?> effortHours = const Value.absent(),
    Value<int?> categoryId = const Value.absent(),
    Value<double?> score = const Value.absent(),
    Value<double?> maxScore = const Value.absent(),
    bool? reminderEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> completedAt = const Value.absent(),
  }) => TaskRow(
    id: id ?? this.id,
    courseId: courseId ?? this.courseId,
    title: title ?? this.title,
    type: type ?? this.type,
    dueAt: dueAt ?? this.dueAt,
    priority: priority ?? this.priority,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
    effortHours: effortHours.present ? effortHours.value : this.effortHours,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    score: score.present ? score.value : this.score,
    maxScore: maxScore.present ? maxScore.value : this.maxScore,
    reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  TaskRow copyWithCompanion(TaskRowsCompanion data) {
    return TaskRow(
      id: data.id.present ? data.id.value : this.id,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      title: data.title.present ? data.title.value : this.title,
      type: data.type.present ? data.type.value : this.type,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      priority: data.priority.present ? data.priority.value : this.priority,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      effortHours: data.effortHours.present
          ? data.effortHours.value
          : this.effortHours,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      score: data.score.present ? data.score.value : this.score,
      maxScore: data.maxScore.present ? data.maxScore.value : this.maxScore,
      reminderEnabled: data.reminderEnabled.present
          ? data.reminderEnabled.value
          : this.reminderEnabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaskRow(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('dueAt: $dueAt, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('effortHours: $effortHours, ')
          ..write('categoryId: $categoryId, ')
          ..write('score: $score, ')
          ..write('maxScore: $maxScore, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    courseId,
    title,
    type,
    dueAt,
    priority,
    status,
    notes,
    effortHours,
    categoryId,
    score,
    maxScore,
    reminderEnabled,
    createdAt,
    updatedAt,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskRow &&
          other.id == this.id &&
          other.courseId == this.courseId &&
          other.title == this.title &&
          other.type == this.type &&
          other.dueAt == this.dueAt &&
          other.priority == this.priority &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.effortHours == this.effortHours &&
          other.categoryId == this.categoryId &&
          other.score == this.score &&
          other.maxScore == this.maxScore &&
          other.reminderEnabled == this.reminderEnabled &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.completedAt == this.completedAt);
}

class TaskRowsCompanion extends UpdateCompanion<TaskRow> {
  final Value<int> id;
  final Value<int> courseId;
  final Value<String> title;
  final Value<String> type;
  final Value<DateTime> dueAt;
  final Value<String> priority;
  final Value<String> status;
  final Value<String?> notes;
  final Value<double?> effortHours;
  final Value<int?> categoryId;
  final Value<double?> score;
  final Value<double?> maxScore;
  final Value<bool> reminderEnabled;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> completedAt;
  const TaskRowsCompanion({
    this.id = const Value.absent(),
    this.courseId = const Value.absent(),
    this.title = const Value.absent(),
    this.type = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.priority = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.effortHours = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.score = const Value.absent(),
    this.maxScore = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  TaskRowsCompanion.insert({
    this.id = const Value.absent(),
    required int courseId,
    required String title,
    required String type,
    required DateTime dueAt,
    required String priority,
    required String status,
    this.notes = const Value.absent(),
    this.effortHours = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.score = const Value.absent(),
    this.maxScore = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.completedAt = const Value.absent(),
  }) : courseId = Value(courseId),
       title = Value(title),
       type = Value(type),
       dueAt = Value(dueAt),
       priority = Value(priority),
       status = Value(status),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TaskRow> custom({
    Expression<int>? id,
    Expression<int>? courseId,
    Expression<String>? title,
    Expression<String>? type,
    Expression<DateTime>? dueAt,
    Expression<String>? priority,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<double>? effortHours,
    Expression<int>? categoryId,
    Expression<double>? score,
    Expression<double>? maxScore,
    Expression<bool>? reminderEnabled,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseId != null) 'course_id': courseId,
      if (title != null) 'title': title,
      if (type != null) 'type': type,
      if (dueAt != null) 'due_at': dueAt,
      if (priority != null) 'priority': priority,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (effortHours != null) 'effort_hours': effortHours,
      if (categoryId != null) 'category_id': categoryId,
      if (score != null) 'score': score,
      if (maxScore != null) 'max_score': maxScore,
      if (reminderEnabled != null) 'reminder_enabled': reminderEnabled,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  TaskRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? courseId,
    Value<String>? title,
    Value<String>? type,
    Value<DateTime>? dueAt,
    Value<String>? priority,
    Value<String>? status,
    Value<String?>? notes,
    Value<double?>? effortHours,
    Value<int?>? categoryId,
    Value<double?>? score,
    Value<double?>? maxScore,
    Value<bool>? reminderEnabled,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? completedAt,
  }) {
    return TaskRowsCompanion(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      title: title ?? this.title,
      type: type ?? this.type,
      dueAt: dueAt ?? this.dueAt,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      effortHours: effortHours ?? this.effortHours,
      categoryId: categoryId ?? this.categoryId,
      score: score ?? this.score,
      maxScore: maxScore ?? this.maxScore,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<int>(courseId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (effortHours.present) {
      map['effort_hours'] = Variable<double>(effortHours.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (score.present) {
      map['score'] = Variable<double>(score.value);
    }
    if (maxScore.present) {
      map['max_score'] = Variable<double>(maxScore.value);
    }
    if (reminderEnabled.present) {
      map['reminder_enabled'] = Variable<bool>(reminderEnabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaskRowsCompanion(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('dueAt: $dueAt, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('effortHours: $effortHours, ')
          ..write('categoryId: $categoryId, ')
          ..write('score: $score, ')
          ..write('maxScore: $maxScore, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

class $ClassSlotRowsTable extends ClassSlotRows
    with TableInfo<$ClassSlotRowsTable, ClassSlotRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClassSlotRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta(
    'courseId',
  );
  @override
  late final GeneratedColumn<int> courseId = GeneratedColumn<int>(
    'course_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES course_rows (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMinutesMeta = const VerificationMeta(
    'startMinutes',
  );
  @override
  late final GeneratedColumn<int> startMinutes = GeneratedColumn<int>(
    'start_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMinutesMeta = const VerificationMeta(
    'endMinutes',
  );
  @override
  late final GeneratedColumn<int> endMinutes = GeneratedColumn<int>(
    'end_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomMeta = const VerificationMeta('room');
  @override
  late final GeneratedColumn<String> room = GeneratedColumn<String>(
    'room',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    courseId,
    weekday,
    startMinutes,
    endMinutes,
    room,
    type,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'class_slot_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClassSlotRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    } else if (isInserting) {
      context.missing(_weekdayMeta);
    }
    if (data.containsKey('start_minutes')) {
      context.handle(
        _startMinutesMeta,
        startMinutes.isAcceptableOrUnknown(
          data['start_minutes']!,
          _startMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startMinutesMeta);
    }
    if (data.containsKey('end_minutes')) {
      context.handle(
        _endMinutesMeta,
        endMinutes.isAcceptableOrUnknown(data['end_minutes']!, _endMinutesMeta),
      );
    } else if (isInserting) {
      context.missing(_endMinutesMeta);
    }
    if (data.containsKey('room')) {
      context.handle(
        _roomMeta,
        room.isAcceptableOrUnknown(data['room']!, _roomMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClassSlotRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClassSlotRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}course_id'],
      )!,
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      )!,
      startMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_minutes'],
      )!,
      endMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_minutes'],
      )!,
      room: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room'],
      ),
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
    );
  }

  @override
  $ClassSlotRowsTable createAlias(String alias) {
    return $ClassSlotRowsTable(attachedDatabase, alias);
  }
}

class ClassSlotRow extends DataClass implements Insertable<ClassSlotRow> {
  final int id;
  final int courseId;
  final int weekday;
  final int startMinutes;
  final int endMinutes;
  final String? room;
  final String type;
  const ClassSlotRow({
    required this.id,
    required this.courseId,
    required this.weekday,
    required this.startMinutes,
    required this.endMinutes,
    this.room,
    required this.type,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['course_id'] = Variable<int>(courseId);
    map['weekday'] = Variable<int>(weekday);
    map['start_minutes'] = Variable<int>(startMinutes);
    map['end_minutes'] = Variable<int>(endMinutes);
    if (!nullToAbsent || room != null) {
      map['room'] = Variable<String>(room);
    }
    map['type'] = Variable<String>(type);
    return map;
  }

  ClassSlotRowsCompanion toCompanion(bool nullToAbsent) {
    return ClassSlotRowsCompanion(
      id: Value(id),
      courseId: Value(courseId),
      weekday: Value(weekday),
      startMinutes: Value(startMinutes),
      endMinutes: Value(endMinutes),
      room: room == null && nullToAbsent ? const Value.absent() : Value(room),
      type: Value(type),
    );
  }

  factory ClassSlotRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClassSlotRow(
      id: serializer.fromJson<int>(json['id']),
      courseId: serializer.fromJson<int>(json['courseId']),
      weekday: serializer.fromJson<int>(json['weekday']),
      startMinutes: serializer.fromJson<int>(json['startMinutes']),
      endMinutes: serializer.fromJson<int>(json['endMinutes']),
      room: serializer.fromJson<String?>(json['room']),
      type: serializer.fromJson<String>(json['type']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'courseId': serializer.toJson<int>(courseId),
      'weekday': serializer.toJson<int>(weekday),
      'startMinutes': serializer.toJson<int>(startMinutes),
      'endMinutes': serializer.toJson<int>(endMinutes),
      'room': serializer.toJson<String?>(room),
      'type': serializer.toJson<String>(type),
    };
  }

  ClassSlotRow copyWith({
    int? id,
    int? courseId,
    int? weekday,
    int? startMinutes,
    int? endMinutes,
    Value<String?> room = const Value.absent(),
    String? type,
  }) => ClassSlotRow(
    id: id ?? this.id,
    courseId: courseId ?? this.courseId,
    weekday: weekday ?? this.weekday,
    startMinutes: startMinutes ?? this.startMinutes,
    endMinutes: endMinutes ?? this.endMinutes,
    room: room.present ? room.value : this.room,
    type: type ?? this.type,
  );
  ClassSlotRow copyWithCompanion(ClassSlotRowsCompanion data) {
    return ClassSlotRow(
      id: data.id.present ? data.id.value : this.id,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
      startMinutes: data.startMinutes.present
          ? data.startMinutes.value
          : this.startMinutes,
      endMinutes: data.endMinutes.present
          ? data.endMinutes.value
          : this.endMinutes,
      room: data.room.present ? data.room.value : this.room,
      type: data.type.present ? data.type.value : this.type,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClassSlotRow(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('weekday: $weekday, ')
          ..write('startMinutes: $startMinutes, ')
          ..write('endMinutes: $endMinutes, ')
          ..write('room: $room, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, courseId, weekday, startMinutes, endMinutes, room, type);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClassSlotRow &&
          other.id == this.id &&
          other.courseId == this.courseId &&
          other.weekday == this.weekday &&
          other.startMinutes == this.startMinutes &&
          other.endMinutes == this.endMinutes &&
          other.room == this.room &&
          other.type == this.type);
}

class ClassSlotRowsCompanion extends UpdateCompanion<ClassSlotRow> {
  final Value<int> id;
  final Value<int> courseId;
  final Value<int> weekday;
  final Value<int> startMinutes;
  final Value<int> endMinutes;
  final Value<String?> room;
  final Value<String> type;
  const ClassSlotRowsCompanion({
    this.id = const Value.absent(),
    this.courseId = const Value.absent(),
    this.weekday = const Value.absent(),
    this.startMinutes = const Value.absent(),
    this.endMinutes = const Value.absent(),
    this.room = const Value.absent(),
    this.type = const Value.absent(),
  });
  ClassSlotRowsCompanion.insert({
    this.id = const Value.absent(),
    required int courseId,
    required int weekday,
    required int startMinutes,
    required int endMinutes,
    this.room = const Value.absent(),
    required String type,
  }) : courseId = Value(courseId),
       weekday = Value(weekday),
       startMinutes = Value(startMinutes),
       endMinutes = Value(endMinutes),
       type = Value(type);
  static Insertable<ClassSlotRow> custom({
    Expression<int>? id,
    Expression<int>? courseId,
    Expression<int>? weekday,
    Expression<int>? startMinutes,
    Expression<int>? endMinutes,
    Expression<String>? room,
    Expression<String>? type,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseId != null) 'course_id': courseId,
      if (weekday != null) 'weekday': weekday,
      if (startMinutes != null) 'start_minutes': startMinutes,
      if (endMinutes != null) 'end_minutes': endMinutes,
      if (room != null) 'room': room,
      if (type != null) 'type': type,
    });
  }

  ClassSlotRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? courseId,
    Value<int>? weekday,
    Value<int>? startMinutes,
    Value<int>? endMinutes,
    Value<String?>? room,
    Value<String>? type,
  }) {
    return ClassSlotRowsCompanion(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      weekday: weekday ?? this.weekday,
      startMinutes: startMinutes ?? this.startMinutes,
      endMinutes: endMinutes ?? this.endMinutes,
      room: room ?? this.room,
      type: type ?? this.type,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<int>(courseId.value);
    }
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (startMinutes.present) {
      map['start_minutes'] = Variable<int>(startMinutes.value);
    }
    if (endMinutes.present) {
      map['end_minutes'] = Variable<int>(endMinutes.value);
    }
    if (room.present) {
      map['room'] = Variable<String>(room.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClassSlotRowsCompanion(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('weekday: $weekday, ')
          ..write('startMinutes: $startMinutes, ')
          ..write('endMinutes: $endMinutes, ')
          ..write('room: $room, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }
}

class $AttendanceRecordRowsTable extends AttendanceRecordRows
    with TableInfo<$AttendanceRecordRowsTable, AttendanceRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttendanceRecordRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _classSlotIdMeta = const VerificationMeta(
    'classSlotId',
  );
  @override
  late final GeneratedColumn<int> classSlotId = GeneratedColumn<int>(
    'class_slot_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES class_slot_rows (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, classSlotId, date, status];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attendance_record_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttendanceRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('class_slot_id')) {
      context.handle(
        _classSlotIdMeta,
        classSlotId.isAcceptableOrUnknown(
          data['class_slot_id']!,
          _classSlotIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_classSlotIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttendanceRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttendanceRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      classSlotId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}class_slot_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $AttendanceRecordRowsTable createAlias(String alias) {
    return $AttendanceRecordRowsTable(attachedDatabase, alias);
  }
}

class AttendanceRecordRow extends DataClass
    implements Insertable<AttendanceRecordRow> {
  final int id;
  final int classSlotId;
  final String date;
  final String status;
  const AttendanceRecordRow({
    required this.id,
    required this.classSlotId,
    required this.date,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['class_slot_id'] = Variable<int>(classSlotId);
    map['date'] = Variable<String>(date);
    map['status'] = Variable<String>(status);
    return map;
  }

  AttendanceRecordRowsCompanion toCompanion(bool nullToAbsent) {
    return AttendanceRecordRowsCompanion(
      id: Value(id),
      classSlotId: Value(classSlotId),
      date: Value(date),
      status: Value(status),
    );
  }

  factory AttendanceRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttendanceRecordRow(
      id: serializer.fromJson<int>(json['id']),
      classSlotId: serializer.fromJson<int>(json['classSlotId']),
      date: serializer.fromJson<String>(json['date']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'classSlotId': serializer.toJson<int>(classSlotId),
      'date': serializer.toJson<String>(date),
      'status': serializer.toJson<String>(status),
    };
  }

  AttendanceRecordRow copyWith({
    int? id,
    int? classSlotId,
    String? date,
    String? status,
  }) => AttendanceRecordRow(
    id: id ?? this.id,
    classSlotId: classSlotId ?? this.classSlotId,
    date: date ?? this.date,
    status: status ?? this.status,
  );
  AttendanceRecordRow copyWithCompanion(AttendanceRecordRowsCompanion data) {
    return AttendanceRecordRow(
      id: data.id.present ? data.id.value : this.id,
      classSlotId: data.classSlotId.present
          ? data.classSlotId.value
          : this.classSlotId,
      date: data.date.present ? data.date.value : this.date,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceRecordRow(')
          ..write('id: $id, ')
          ..write('classSlotId: $classSlotId, ')
          ..write('date: $date, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, classSlotId, date, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttendanceRecordRow &&
          other.id == this.id &&
          other.classSlotId == this.classSlotId &&
          other.date == this.date &&
          other.status == this.status);
}

class AttendanceRecordRowsCompanion
    extends UpdateCompanion<AttendanceRecordRow> {
  final Value<int> id;
  final Value<int> classSlotId;
  final Value<String> date;
  final Value<String> status;
  const AttendanceRecordRowsCompanion({
    this.id = const Value.absent(),
    this.classSlotId = const Value.absent(),
    this.date = const Value.absent(),
    this.status = const Value.absent(),
  });
  AttendanceRecordRowsCompanion.insert({
    this.id = const Value.absent(),
    required int classSlotId,
    required String date,
    required String status,
  }) : classSlotId = Value(classSlotId),
       date = Value(date),
       status = Value(status);
  static Insertable<AttendanceRecordRow> custom({
    Expression<int>? id,
    Expression<int>? classSlotId,
    Expression<String>? date,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (classSlotId != null) 'class_slot_id': classSlotId,
      if (date != null) 'date': date,
      if (status != null) 'status': status,
    });
  }

  AttendanceRecordRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? classSlotId,
    Value<String>? date,
    Value<String>? status,
  }) {
    return AttendanceRecordRowsCompanion(
      id: id ?? this.id,
      classSlotId: classSlotId ?? this.classSlotId,
      date: date ?? this.date,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (classSlotId.present) {
      map['class_slot_id'] = Variable<int>(classSlotId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceRecordRowsCompanion(')
          ..write('id: $id, ')
          ..write('classSlotId: $classSlotId, ')
          ..write('date: $date, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $CampusUpdateRowsTable extends CampusUpdateRows
    with TableInfo<$CampusUpdateRowsTable, CampusUpdateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CampusUpdateRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _classSlotIdMeta = const VerificationMeta(
    'classSlotId',
  );
  @override
  late final GeneratedColumn<int> classSlotId = GeneratedColumn<int>(
    'class_slot_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES class_slot_rows (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<int> taskId = GeneratedColumn<int>(
    'task_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES task_rows (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _newStartMinutesMeta = const VerificationMeta(
    'newStartMinutes',
  );
  @override
  late final GeneratedColumn<int> newStartMinutes = GeneratedColumn<int>(
    'new_start_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _newEndMinutesMeta = const VerificationMeta(
    'newEndMinutes',
  );
  @override
  late final GeneratedColumn<int> newEndMinutes = GeneratedColumn<int>(
    'new_end_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    classSlotId,
    taskId,
    date,
    kind,
    note,
    newStartMinutes,
    newEndMinutes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'campus_update_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<CampusUpdateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('class_slot_id')) {
      context.handle(
        _classSlotIdMeta,
        classSlotId.isAcceptableOrUnknown(
          data['class_slot_id']!,
          _classSlotIdMeta,
        ),
      );
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('new_start_minutes')) {
      context.handle(
        _newStartMinutesMeta,
        newStartMinutes.isAcceptableOrUnknown(
          data['new_start_minutes']!,
          _newStartMinutesMeta,
        ),
      );
    }
    if (data.containsKey('new_end_minutes')) {
      context.handle(
        _newEndMinutesMeta,
        newEndMinutes.isAcceptableOrUnknown(
          data['new_end_minutes']!,
          _newEndMinutesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CampusUpdateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CampusUpdateRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      classSlotId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}class_slot_id'],
      ),
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}task_id'],
      ),
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      newStartMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}new_start_minutes'],
      ),
      newEndMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}new_end_minutes'],
      ),
    );
  }

  @override
  $CampusUpdateRowsTable createAlias(String alias) {
    return $CampusUpdateRowsTable(attachedDatabase, alias);
  }
}

class CampusUpdateRow extends DataClass implements Insertable<CampusUpdateRow> {
  final int id;
  final int? classSlotId;
  final int? taskId;
  final String date;
  final String kind;
  final String? note;
  final int? newStartMinutes;
  final int? newEndMinutes;
  const CampusUpdateRow({
    required this.id,
    this.classSlotId,
    this.taskId,
    required this.date,
    required this.kind,
    this.note,
    this.newStartMinutes,
    this.newEndMinutes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || classSlotId != null) {
      map['class_slot_id'] = Variable<int>(classSlotId);
    }
    if (!nullToAbsent || taskId != null) {
      map['task_id'] = Variable<int>(taskId);
    }
    map['date'] = Variable<String>(date);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || newStartMinutes != null) {
      map['new_start_minutes'] = Variable<int>(newStartMinutes);
    }
    if (!nullToAbsent || newEndMinutes != null) {
      map['new_end_minutes'] = Variable<int>(newEndMinutes);
    }
    return map;
  }

  CampusUpdateRowsCompanion toCompanion(bool nullToAbsent) {
    return CampusUpdateRowsCompanion(
      id: Value(id),
      classSlotId: classSlotId == null && nullToAbsent
          ? const Value.absent()
          : Value(classSlotId),
      taskId: taskId == null && nullToAbsent
          ? const Value.absent()
          : Value(taskId),
      date: Value(date),
      kind: Value(kind),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      newStartMinutes: newStartMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(newStartMinutes),
      newEndMinutes: newEndMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(newEndMinutes),
    );
  }

  factory CampusUpdateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CampusUpdateRow(
      id: serializer.fromJson<int>(json['id']),
      classSlotId: serializer.fromJson<int?>(json['classSlotId']),
      taskId: serializer.fromJson<int?>(json['taskId']),
      date: serializer.fromJson<String>(json['date']),
      kind: serializer.fromJson<String>(json['kind']),
      note: serializer.fromJson<String?>(json['note']),
      newStartMinutes: serializer.fromJson<int?>(json['newStartMinutes']),
      newEndMinutes: serializer.fromJson<int?>(json['newEndMinutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'classSlotId': serializer.toJson<int?>(classSlotId),
      'taskId': serializer.toJson<int?>(taskId),
      'date': serializer.toJson<String>(date),
      'kind': serializer.toJson<String>(kind),
      'note': serializer.toJson<String?>(note),
      'newStartMinutes': serializer.toJson<int?>(newStartMinutes),
      'newEndMinutes': serializer.toJson<int?>(newEndMinutes),
    };
  }

  CampusUpdateRow copyWith({
    int? id,
    Value<int?> classSlotId = const Value.absent(),
    Value<int?> taskId = const Value.absent(),
    String? date,
    String? kind,
    Value<String?> note = const Value.absent(),
    Value<int?> newStartMinutes = const Value.absent(),
    Value<int?> newEndMinutes = const Value.absent(),
  }) => CampusUpdateRow(
    id: id ?? this.id,
    classSlotId: classSlotId.present ? classSlotId.value : this.classSlotId,
    taskId: taskId.present ? taskId.value : this.taskId,
    date: date ?? this.date,
    kind: kind ?? this.kind,
    note: note.present ? note.value : this.note,
    newStartMinutes: newStartMinutes.present
        ? newStartMinutes.value
        : this.newStartMinutes,
    newEndMinutes: newEndMinutes.present
        ? newEndMinutes.value
        : this.newEndMinutes,
  );
  CampusUpdateRow copyWithCompanion(CampusUpdateRowsCompanion data) {
    return CampusUpdateRow(
      id: data.id.present ? data.id.value : this.id,
      classSlotId: data.classSlotId.present
          ? data.classSlotId.value
          : this.classSlotId,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      date: data.date.present ? data.date.value : this.date,
      kind: data.kind.present ? data.kind.value : this.kind,
      note: data.note.present ? data.note.value : this.note,
      newStartMinutes: data.newStartMinutes.present
          ? data.newStartMinutes.value
          : this.newStartMinutes,
      newEndMinutes: data.newEndMinutes.present
          ? data.newEndMinutes.value
          : this.newEndMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CampusUpdateRow(')
          ..write('id: $id, ')
          ..write('classSlotId: $classSlotId, ')
          ..write('taskId: $taskId, ')
          ..write('date: $date, ')
          ..write('kind: $kind, ')
          ..write('note: $note, ')
          ..write('newStartMinutes: $newStartMinutes, ')
          ..write('newEndMinutes: $newEndMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    classSlotId,
    taskId,
    date,
    kind,
    note,
    newStartMinutes,
    newEndMinutes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CampusUpdateRow &&
          other.id == this.id &&
          other.classSlotId == this.classSlotId &&
          other.taskId == this.taskId &&
          other.date == this.date &&
          other.kind == this.kind &&
          other.note == this.note &&
          other.newStartMinutes == this.newStartMinutes &&
          other.newEndMinutes == this.newEndMinutes);
}

class CampusUpdateRowsCompanion extends UpdateCompanion<CampusUpdateRow> {
  final Value<int> id;
  final Value<int?> classSlotId;
  final Value<int?> taskId;
  final Value<String> date;
  final Value<String> kind;
  final Value<String?> note;
  final Value<int?> newStartMinutes;
  final Value<int?> newEndMinutes;
  const CampusUpdateRowsCompanion({
    this.id = const Value.absent(),
    this.classSlotId = const Value.absent(),
    this.taskId = const Value.absent(),
    this.date = const Value.absent(),
    this.kind = const Value.absent(),
    this.note = const Value.absent(),
    this.newStartMinutes = const Value.absent(),
    this.newEndMinutes = const Value.absent(),
  });
  CampusUpdateRowsCompanion.insert({
    this.id = const Value.absent(),
    this.classSlotId = const Value.absent(),
    this.taskId = const Value.absent(),
    required String date,
    required String kind,
    this.note = const Value.absent(),
    this.newStartMinutes = const Value.absent(),
    this.newEndMinutes = const Value.absent(),
  }) : date = Value(date),
       kind = Value(kind);
  static Insertable<CampusUpdateRow> custom({
    Expression<int>? id,
    Expression<int>? classSlotId,
    Expression<int>? taskId,
    Expression<String>? date,
    Expression<String>? kind,
    Expression<String>? note,
    Expression<int>? newStartMinutes,
    Expression<int>? newEndMinutes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (classSlotId != null) 'class_slot_id': classSlotId,
      if (taskId != null) 'task_id': taskId,
      if (date != null) 'date': date,
      if (kind != null) 'kind': kind,
      if (note != null) 'note': note,
      if (newStartMinutes != null) 'new_start_minutes': newStartMinutes,
      if (newEndMinutes != null) 'new_end_minutes': newEndMinutes,
    });
  }

  CampusUpdateRowsCompanion copyWith({
    Value<int>? id,
    Value<int?>? classSlotId,
    Value<int?>? taskId,
    Value<String>? date,
    Value<String>? kind,
    Value<String?>? note,
    Value<int?>? newStartMinutes,
    Value<int?>? newEndMinutes,
  }) {
    return CampusUpdateRowsCompanion(
      id: id ?? this.id,
      classSlotId: classSlotId ?? this.classSlotId,
      taskId: taskId ?? this.taskId,
      date: date ?? this.date,
      kind: kind ?? this.kind,
      note: note ?? this.note,
      newStartMinutes: newStartMinutes ?? this.newStartMinutes,
      newEndMinutes: newEndMinutes ?? this.newEndMinutes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (classSlotId.present) {
      map['class_slot_id'] = Variable<int>(classSlotId.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<int>(taskId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (newStartMinutes.present) {
      map['new_start_minutes'] = Variable<int>(newStartMinutes.value);
    }
    if (newEndMinutes.present) {
      map['new_end_minutes'] = Variable<int>(newEndMinutes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CampusUpdateRowsCompanion(')
          ..write('id: $id, ')
          ..write('classSlotId: $classSlotId, ')
          ..write('taskId: $taskId, ')
          ..write('date: $date, ')
          ..write('kind: $kind, ')
          ..write('note: $note, ')
          ..write('newStartMinutes: $newStartMinutes, ')
          ..write('newEndMinutes: $newEndMinutes')
          ..write(')'))
        .toString();
  }
}

class $ExamRowsTable extends ExamRows with TableInfo<$ExamRowsTable, ExamRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExamRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta(
    'courseId',
  );
  @override
  late final GeneratedColumn<int> courseId = GeneratedColumn<int>(
    'course_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES course_rows (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<int> taskId = GeneratedColumn<int>(
    'task_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES task_rows (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomMeta = const VerificationMeta('room');
  @override
  late final GeneratedColumn<String> room = GeneratedColumn<String>(
    'room',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, courseId, taskId, dueAt, room];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exam_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExamRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('room')) {
      context.handle(
        _roomMeta,
        room.isAcceptableOrUnknown(data['room']!, _roomMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExamRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExamRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}course_id'],
      )!,
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}task_id'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      )!,
      room: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room'],
      ),
    );
  }

  @override
  $ExamRowsTable createAlias(String alias) {
    return $ExamRowsTable(attachedDatabase, alias);
  }
}

class ExamRow extends DataClass implements Insertable<ExamRow> {
  final int id;
  final int courseId;
  final int taskId;
  final DateTime dueAt;
  final String? room;
  const ExamRow({
    required this.id,
    required this.courseId,
    required this.taskId,
    required this.dueAt,
    this.room,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['course_id'] = Variable<int>(courseId);
    map['task_id'] = Variable<int>(taskId);
    map['due_at'] = Variable<DateTime>(dueAt);
    if (!nullToAbsent || room != null) {
      map['room'] = Variable<String>(room);
    }
    return map;
  }

  ExamRowsCompanion toCompanion(bool nullToAbsent) {
    return ExamRowsCompanion(
      id: Value(id),
      courseId: Value(courseId),
      taskId: Value(taskId),
      dueAt: Value(dueAt),
      room: room == null && nullToAbsent ? const Value.absent() : Value(room),
    );
  }

  factory ExamRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExamRow(
      id: serializer.fromJson<int>(json['id']),
      courseId: serializer.fromJson<int>(json['courseId']),
      taskId: serializer.fromJson<int>(json['taskId']),
      dueAt: serializer.fromJson<DateTime>(json['dueAt']),
      room: serializer.fromJson<String?>(json['room']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'courseId': serializer.toJson<int>(courseId),
      'taskId': serializer.toJson<int>(taskId),
      'dueAt': serializer.toJson<DateTime>(dueAt),
      'room': serializer.toJson<String?>(room),
    };
  }

  ExamRow copyWith({
    int? id,
    int? courseId,
    int? taskId,
    DateTime? dueAt,
    Value<String?> room = const Value.absent(),
  }) => ExamRow(
    id: id ?? this.id,
    courseId: courseId ?? this.courseId,
    taskId: taskId ?? this.taskId,
    dueAt: dueAt ?? this.dueAt,
    room: room.present ? room.value : this.room,
  );
  ExamRow copyWithCompanion(ExamRowsCompanion data) {
    return ExamRow(
      id: data.id.present ? data.id.value : this.id,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      room: data.room.present ? data.room.value : this.room,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExamRow(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('taskId: $taskId, ')
          ..write('dueAt: $dueAt, ')
          ..write('room: $room')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, courseId, taskId, dueAt, room);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExamRow &&
          other.id == this.id &&
          other.courseId == this.courseId &&
          other.taskId == this.taskId &&
          other.dueAt == this.dueAt &&
          other.room == this.room);
}

class ExamRowsCompanion extends UpdateCompanion<ExamRow> {
  final Value<int> id;
  final Value<int> courseId;
  final Value<int> taskId;
  final Value<DateTime> dueAt;
  final Value<String?> room;
  const ExamRowsCompanion({
    this.id = const Value.absent(),
    this.courseId = const Value.absent(),
    this.taskId = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.room = const Value.absent(),
  });
  ExamRowsCompanion.insert({
    this.id = const Value.absent(),
    required int courseId,
    required int taskId,
    required DateTime dueAt,
    this.room = const Value.absent(),
  }) : courseId = Value(courseId),
       taskId = Value(taskId),
       dueAt = Value(dueAt);
  static Insertable<ExamRow> custom({
    Expression<int>? id,
    Expression<int>? courseId,
    Expression<int>? taskId,
    Expression<DateTime>? dueAt,
    Expression<String>? room,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseId != null) 'course_id': courseId,
      if (taskId != null) 'task_id': taskId,
      if (dueAt != null) 'due_at': dueAt,
      if (room != null) 'room': room,
    });
  }

  ExamRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? courseId,
    Value<int>? taskId,
    Value<DateTime>? dueAt,
    Value<String?>? room,
  }) {
    return ExamRowsCompanion(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      taskId: taskId ?? this.taskId,
      dueAt: dueAt ?? this.dueAt,
      room: room ?? this.room,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<int>(courseId.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<int>(taskId.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (room.present) {
      map['room'] = Variable<String>(room.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExamRowsCompanion(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('taskId: $taskId, ')
          ..write('dueAt: $dueAt, ')
          ..write('room: $room')
          ..write(')'))
        .toString();
  }
}

class $ExamTopicRowsTable extends ExamTopicRows
    with TableInfo<$ExamTopicRowsTable, ExamTopicRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExamTopicRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _examIdMeta = const VerificationMeta('examId');
  @override
  late final GeneratedColumn<int> examId = GeneratedColumn<int>(
    'exam_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exam_rows (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doneMeta = const VerificationMeta('done');
  @override
  late final GeneratedColumn<bool> done = GeneratedColumn<bool>(
    'done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, examId, title, done];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exam_topic_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExamTopicRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('exam_id')) {
      context.handle(
        _examIdMeta,
        examId.isAcceptableOrUnknown(data['exam_id']!, _examIdMeta),
      );
    } else if (isInserting) {
      context.missing(_examIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('done')) {
      context.handle(
        _doneMeta,
        done.isAcceptableOrUnknown(data['done']!, _doneMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExamTopicRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExamTopicRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      examId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exam_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      done: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}done'],
      )!,
    );
  }

  @override
  $ExamTopicRowsTable createAlias(String alias) {
    return $ExamTopicRowsTable(attachedDatabase, alias);
  }
}

class ExamTopicRow extends DataClass implements Insertable<ExamTopicRow> {
  final int id;
  final int examId;
  final String title;
  final bool done;
  const ExamTopicRow({
    required this.id,
    required this.examId,
    required this.title,
    required this.done,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['exam_id'] = Variable<int>(examId);
    map['title'] = Variable<String>(title);
    map['done'] = Variable<bool>(done);
    return map;
  }

  ExamTopicRowsCompanion toCompanion(bool nullToAbsent) {
    return ExamTopicRowsCompanion(
      id: Value(id),
      examId: Value(examId),
      title: Value(title),
      done: Value(done),
    );
  }

  factory ExamTopicRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExamTopicRow(
      id: serializer.fromJson<int>(json['id']),
      examId: serializer.fromJson<int>(json['examId']),
      title: serializer.fromJson<String>(json['title']),
      done: serializer.fromJson<bool>(json['done']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'examId': serializer.toJson<int>(examId),
      'title': serializer.toJson<String>(title),
      'done': serializer.toJson<bool>(done),
    };
  }

  ExamTopicRow copyWith({int? id, int? examId, String? title, bool? done}) =>
      ExamTopicRow(
        id: id ?? this.id,
        examId: examId ?? this.examId,
        title: title ?? this.title,
        done: done ?? this.done,
      );
  ExamTopicRow copyWithCompanion(ExamTopicRowsCompanion data) {
    return ExamTopicRow(
      id: data.id.present ? data.id.value : this.id,
      examId: data.examId.present ? data.examId.value : this.examId,
      title: data.title.present ? data.title.value : this.title,
      done: data.done.present ? data.done.value : this.done,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExamTopicRow(')
          ..write('id: $id, ')
          ..write('examId: $examId, ')
          ..write('title: $title, ')
          ..write('done: $done')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, examId, title, done);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExamTopicRow &&
          other.id == this.id &&
          other.examId == this.examId &&
          other.title == this.title &&
          other.done == this.done);
}

class ExamTopicRowsCompanion extends UpdateCompanion<ExamTopicRow> {
  final Value<int> id;
  final Value<int> examId;
  final Value<String> title;
  final Value<bool> done;
  const ExamTopicRowsCompanion({
    this.id = const Value.absent(),
    this.examId = const Value.absent(),
    this.title = const Value.absent(),
    this.done = const Value.absent(),
  });
  ExamTopicRowsCompanion.insert({
    this.id = const Value.absent(),
    required int examId,
    required String title,
    this.done = const Value.absent(),
  }) : examId = Value(examId),
       title = Value(title);
  static Insertable<ExamTopicRow> custom({
    Expression<int>? id,
    Expression<int>? examId,
    Expression<String>? title,
    Expression<bool>? done,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (examId != null) 'exam_id': examId,
      if (title != null) 'title': title,
      if (done != null) 'done': done,
    });
  }

  ExamTopicRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? examId,
    Value<String>? title,
    Value<bool>? done,
  }) {
    return ExamTopicRowsCompanion(
      id: id ?? this.id,
      examId: examId ?? this.examId,
      title: title ?? this.title,
      done: done ?? this.done,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (examId.present) {
      map['exam_id'] = Variable<int>(examId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (done.present) {
      map['done'] = Variable<bool>(done.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExamTopicRowsCompanion(')
          ..write('id: $id, ')
          ..write('examId: $examId, ')
          ..write('title: $title, ')
          ..write('done: $done')
          ..write(')'))
        .toString();
  }
}

class $CourseFolderRowsTable extends CourseFolderRows
    with TableInfo<$CourseFolderRowsTable, CourseFolderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseFolderRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta(
    'courseId',
  );
  @override
  late final GeneratedColumn<int> courseId = GeneratedColumn<int>(
    'course_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES course_rows (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<int> parentId = GeneratedColumn<int>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    courseId,
    parentId,
    name,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course_folder_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseFolderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CourseFolderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseFolderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}course_id'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parent_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CourseFolderRowsTable createAlias(String alias) {
    return $CourseFolderRowsTable(attachedDatabase, alias);
  }
}

class CourseFolderRow extends DataClass implements Insertable<CourseFolderRow> {
  final int id;
  final int courseId;

  /// Null for a top-level folder. Deletion of children is handled in the
  /// repository so stored bytes can be removed too.
  final int? parentId;
  final String name;
  final DateTime createdAt;
  const CourseFolderRow({
    required this.id,
    required this.courseId,
    this.parentId,
    required this.name,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['course_id'] = Variable<int>(courseId);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<int>(parentId);
    }
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CourseFolderRowsCompanion toCompanion(bool nullToAbsent) {
    return CourseFolderRowsCompanion(
      id: Value(id),
      courseId: Value(courseId),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      name: Value(name),
      createdAt: Value(createdAt),
    );
  }

  factory CourseFolderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseFolderRow(
      id: serializer.fromJson<int>(json['id']),
      courseId: serializer.fromJson<int>(json['courseId']),
      parentId: serializer.fromJson<int?>(json['parentId']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'courseId': serializer.toJson<int>(courseId),
      'parentId': serializer.toJson<int?>(parentId),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CourseFolderRow copyWith({
    int? id,
    int? courseId,
    Value<int?> parentId = const Value.absent(),
    String? name,
    DateTime? createdAt,
  }) => CourseFolderRow(
    id: id ?? this.id,
    courseId: courseId ?? this.courseId,
    parentId: parentId.present ? parentId.value : this.parentId,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
  );
  CourseFolderRow copyWithCompanion(CourseFolderRowsCompanion data) {
    return CourseFolderRow(
      id: data.id.present ? data.id.value : this.id,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseFolderRow(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('parentId: $parentId, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, courseId, parentId, name, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseFolderRow &&
          other.id == this.id &&
          other.courseId == this.courseId &&
          other.parentId == this.parentId &&
          other.name == this.name &&
          other.createdAt == this.createdAt);
}

class CourseFolderRowsCompanion extends UpdateCompanion<CourseFolderRow> {
  final Value<int> id;
  final Value<int> courseId;
  final Value<int?> parentId;
  final Value<String> name;
  final Value<DateTime> createdAt;
  const CourseFolderRowsCompanion({
    this.id = const Value.absent(),
    this.courseId = const Value.absent(),
    this.parentId = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CourseFolderRowsCompanion.insert({
    this.id = const Value.absent(),
    required int courseId,
    this.parentId = const Value.absent(),
    required String name,
    required DateTime createdAt,
  }) : courseId = Value(courseId),
       name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<CourseFolderRow> custom({
    Expression<int>? id,
    Expression<int>? courseId,
    Expression<int>? parentId,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseId != null) 'course_id': courseId,
      if (parentId != null) 'parent_id': parentId,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CourseFolderRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? courseId,
    Value<int?>? parentId,
    Value<String>? name,
    Value<DateTime>? createdAt,
  }) {
    return CourseFolderRowsCompanion(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      parentId: parentId ?? this.parentId,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<int>(courseId.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<int>(parentId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseFolderRowsCompanion(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('parentId: $parentId, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $CourseFileRowsTable extends CourseFileRows
    with TableInfo<$CourseFileRowsTable, CourseFileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseFileRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta(
    'courseId',
  );
  @override
  late final GeneratedColumn<int> courseId = GeneratedColumn<int>(
    'course_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES course_rows (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _folderIdMeta = const VerificationMeta(
    'folderId',
  );
  @override
  late final GeneratedColumn<int> folderId = GeneratedColumn<int>(
    'folder_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES course_folder_rows (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storedPathMeta = const VerificationMeta(
    'storedPath',
  );
  @override
  late final GeneratedColumn<String> storedPath = GeneratedColumn<String>(
    'stored_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    courseId,
    folderId,
    name,
    storedPath,
    sizeBytes,
    mimeType,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course_file_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseFileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('folder_id')) {
      context.handle(
        _folderIdMeta,
        folderId.isAcceptableOrUnknown(data['folder_id']!, _folderIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('stored_path')) {
      context.handle(
        _storedPathMeta,
        storedPath.isAcceptableOrUnknown(data['stored_path']!, _storedPathMeta),
      );
    } else if (isInserting) {
      context.missing(_storedPathMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CourseFileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseFileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}course_id'],
      )!,
      folderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}folder_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      storedPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stored_path'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CourseFileRowsTable createAlias(String alias) {
    return $CourseFileRowsTable(attachedDatabase, alias);
  }
}

class CourseFileRow extends DataClass implements Insertable<CourseFileRow> {
  final int id;
  final int courseId;
  final int? folderId;
  final String name;
  final String storedPath;
  final int sizeBytes;
  final String? mimeType;
  final DateTime createdAt;
  const CourseFileRow({
    required this.id,
    required this.courseId,
    this.folderId,
    required this.name,
    required this.storedPath,
    required this.sizeBytes,
    this.mimeType,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['course_id'] = Variable<int>(courseId);
    if (!nullToAbsent || folderId != null) {
      map['folder_id'] = Variable<int>(folderId);
    }
    map['name'] = Variable<String>(name);
    map['stored_path'] = Variable<String>(storedPath);
    map['size_bytes'] = Variable<int>(sizeBytes);
    if (!nullToAbsent || mimeType != null) {
      map['mime_type'] = Variable<String>(mimeType);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CourseFileRowsCompanion toCompanion(bool nullToAbsent) {
    return CourseFileRowsCompanion(
      id: Value(id),
      courseId: Value(courseId),
      folderId: folderId == null && nullToAbsent
          ? const Value.absent()
          : Value(folderId),
      name: Value(name),
      storedPath: Value(storedPath),
      sizeBytes: Value(sizeBytes),
      mimeType: mimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(mimeType),
      createdAt: Value(createdAt),
    );
  }

  factory CourseFileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseFileRow(
      id: serializer.fromJson<int>(json['id']),
      courseId: serializer.fromJson<int>(json['courseId']),
      folderId: serializer.fromJson<int?>(json['folderId']),
      name: serializer.fromJson<String>(json['name']),
      storedPath: serializer.fromJson<String>(json['storedPath']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      mimeType: serializer.fromJson<String?>(json['mimeType']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'courseId': serializer.toJson<int>(courseId),
      'folderId': serializer.toJson<int?>(folderId),
      'name': serializer.toJson<String>(name),
      'storedPath': serializer.toJson<String>(storedPath),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'mimeType': serializer.toJson<String?>(mimeType),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CourseFileRow copyWith({
    int? id,
    int? courseId,
    Value<int?> folderId = const Value.absent(),
    String? name,
    String? storedPath,
    int? sizeBytes,
    Value<String?> mimeType = const Value.absent(),
    DateTime? createdAt,
  }) => CourseFileRow(
    id: id ?? this.id,
    courseId: courseId ?? this.courseId,
    folderId: folderId.present ? folderId.value : this.folderId,
    name: name ?? this.name,
    storedPath: storedPath ?? this.storedPath,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    mimeType: mimeType.present ? mimeType.value : this.mimeType,
    createdAt: createdAt ?? this.createdAt,
  );
  CourseFileRow copyWithCompanion(CourseFileRowsCompanion data) {
    return CourseFileRow(
      id: data.id.present ? data.id.value : this.id,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      folderId: data.folderId.present ? data.folderId.value : this.folderId,
      name: data.name.present ? data.name.value : this.name,
      storedPath: data.storedPath.present
          ? data.storedPath.value
          : this.storedPath,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseFileRow(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('folderId: $folderId, ')
          ..write('name: $name, ')
          ..write('storedPath: $storedPath, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('mimeType: $mimeType, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    courseId,
    folderId,
    name,
    storedPath,
    sizeBytes,
    mimeType,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseFileRow &&
          other.id == this.id &&
          other.courseId == this.courseId &&
          other.folderId == this.folderId &&
          other.name == this.name &&
          other.storedPath == this.storedPath &&
          other.sizeBytes == this.sizeBytes &&
          other.mimeType == this.mimeType &&
          other.createdAt == this.createdAt);
}

class CourseFileRowsCompanion extends UpdateCompanion<CourseFileRow> {
  final Value<int> id;
  final Value<int> courseId;
  final Value<int?> folderId;
  final Value<String> name;
  final Value<String> storedPath;
  final Value<int> sizeBytes;
  final Value<String?> mimeType;
  final Value<DateTime> createdAt;
  const CourseFileRowsCompanion({
    this.id = const Value.absent(),
    this.courseId = const Value.absent(),
    this.folderId = const Value.absent(),
    this.name = const Value.absent(),
    this.storedPath = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CourseFileRowsCompanion.insert({
    this.id = const Value.absent(),
    required int courseId,
    this.folderId = const Value.absent(),
    required String name,
    required String storedPath,
    required int sizeBytes,
    this.mimeType = const Value.absent(),
    required DateTime createdAt,
  }) : courseId = Value(courseId),
       name = Value(name),
       storedPath = Value(storedPath),
       sizeBytes = Value(sizeBytes),
       createdAt = Value(createdAt);
  static Insertable<CourseFileRow> custom({
    Expression<int>? id,
    Expression<int>? courseId,
    Expression<int>? folderId,
    Expression<String>? name,
    Expression<String>? storedPath,
    Expression<int>? sizeBytes,
    Expression<String>? mimeType,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseId != null) 'course_id': courseId,
      if (folderId != null) 'folder_id': folderId,
      if (name != null) 'name': name,
      if (storedPath != null) 'stored_path': storedPath,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (mimeType != null) 'mime_type': mimeType,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CourseFileRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? courseId,
    Value<int?>? folderId,
    Value<String>? name,
    Value<String>? storedPath,
    Value<int>? sizeBytes,
    Value<String?>? mimeType,
    Value<DateTime>? createdAt,
  }) {
    return CourseFileRowsCompanion(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      folderId: folderId ?? this.folderId,
      name: name ?? this.name,
      storedPath: storedPath ?? this.storedPath,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      mimeType: mimeType ?? this.mimeType,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<int>(courseId.value);
    }
    if (folderId.present) {
      map['folder_id'] = Variable<int>(folderId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (storedPath.present) {
      map['stored_path'] = Variable<String>(storedPath.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseFileRowsCompanion(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('folderId: $folderId, ')
          ..write('name: $name, ')
          ..write('storedPath: $storedPath, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('mimeType: $mimeType, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SemesterRowsTable semesterRows = $SemesterRowsTable(this);
  late final $CourseRowsTable courseRows = $CourseRowsTable(this);
  late final $GradingCategoryRowsTable gradingCategoryRows =
      $GradingCategoryRowsTable(this);
  late final $TaskRowsTable taskRows = $TaskRowsTable(this);
  late final $ClassSlotRowsTable classSlotRows = $ClassSlotRowsTable(this);
  late final $AttendanceRecordRowsTable attendanceRecordRows =
      $AttendanceRecordRowsTable(this);
  late final $CampusUpdateRowsTable campusUpdateRows = $CampusUpdateRowsTable(
    this,
  );
  late final $ExamRowsTable examRows = $ExamRowsTable(this);
  late final $ExamTopicRowsTable examTopicRows = $ExamTopicRowsTable(this);
  late final $CourseFolderRowsTable courseFolderRows = $CourseFolderRowsTable(
    this,
  );
  late final $CourseFileRowsTable courseFileRows = $CourseFileRowsTable(this);
  late final Index idxTasksDue = Index(
    'idx_tasks_due',
    'CREATE INDEX idx_tasks_due ON task_rows (due_at)',
  );
  late final Index idxTasksCourse = Index(
    'idx_tasks_course',
    'CREATE INDEX idx_tasks_course ON task_rows (course_id)',
  );
  late final Index idxTasksStatus = Index(
    'idx_tasks_status',
    'CREATE INDEX idx_tasks_status ON task_rows (status)',
  );
  late final Index idxAttendanceSlotDate = Index(
    'idx_attendance_slot_date',
    'CREATE UNIQUE INDEX idx_attendance_slot_date ON attendance_record_rows (class_slot_id, date)',
  );
  late final Index idxFoldersCourse = Index(
    'idx_folders_course',
    'CREATE INDEX idx_folders_course ON course_folder_rows (course_id)',
  );
  late final Index idxFilesCourse = Index(
    'idx_files_course',
    'CREATE INDEX idx_files_course ON course_file_rows (course_id)',
  );
  late final Index idxFilesFolder = Index(
    'idx_files_folder',
    'CREATE INDEX idx_files_folder ON course_file_rows (folder_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    semesterRows,
    courseRows,
    gradingCategoryRows,
    taskRows,
    classSlotRows,
    attendanceRecordRows,
    campusUpdateRows,
    examRows,
    examTopicRows,
    courseFolderRows,
    courseFileRows,
    idxTasksDue,
    idxTasksCourse,
    idxTasksStatus,
    idxAttendanceSlotDate,
    idxFoldersCourse,
    idxFilesCourse,
    idxFilesFolder,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'semester_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('course_rows', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('grading_category_rows', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('task_rows', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'grading_category_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('task_rows', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('class_slot_rows', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'class_slot_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('attendance_record_rows', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'class_slot_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('campus_update_rows', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'task_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('campus_update_rows', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('exam_rows', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'task_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('exam_rows', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'exam_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('exam_topic_rows', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('course_folder_rows', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('course_file_rows', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_folder_rows',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('course_file_rows', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$SemesterRowsTableCreateCompanionBuilder =
    SemesterRowsCompanion Function({
      Value<int> id,
      required String name,
      required DateTime startDate,
      required DateTime endDate,
      Value<bool> isActive,
    });
typedef $$SemesterRowsTableUpdateCompanionBuilder =
    SemesterRowsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<bool> isActive,
    });

final class $$SemesterRowsTableReferences
    extends BaseReferences<_$AppDatabase, $SemesterRowsTable, SemesterRow> {
  $$SemesterRowsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CourseRowsTable, List<CourseRow>>
  _courseRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.courseRows,
    aliasName: 'semester_rows__id__course_rows__semester_id',
  );

  $$CourseRowsTableProcessedTableManager get courseRowsRefs {
    final manager = $$CourseRowsTableTableManager(
      $_db,
      $_db.courseRows,
    ).filter((f) => f.semesterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_courseRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SemesterRowsTableFilterComposer
    extends Composer<_$AppDatabase, $SemesterRowsTable> {
  $$SemesterRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> courseRowsRefs(
    Expression<bool> Function($$CourseRowsTableFilterComposer f) f,
  ) {
    final $$CourseRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.semesterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableFilterComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SemesterRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $SemesterRowsTable> {
  $$SemesterRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SemesterRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SemesterRowsTable> {
  $$SemesterRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> courseRowsRefs<T extends Object>(
    Expression<T> Function($$CourseRowsTableAnnotationComposer a) f,
  ) {
    final $$CourseRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.semesterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SemesterRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SemesterRowsTable,
          SemesterRow,
          $$SemesterRowsTableFilterComposer,
          $$SemesterRowsTableOrderingComposer,
          $$SemesterRowsTableAnnotationComposer,
          $$SemesterRowsTableCreateCompanionBuilder,
          $$SemesterRowsTableUpdateCompanionBuilder,
          (SemesterRow, $$SemesterRowsTableReferences),
          SemesterRow,
          PrefetchHooks Function({bool courseRowsRefs})
        > {
  $$SemesterRowsTableTableManager(_$AppDatabase db, $SemesterRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SemesterRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SemesterRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SemesterRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => SemesterRowsCompanion(
                id: id,
                name: name,
                startDate: startDate,
                endDate: endDate,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime startDate,
                required DateTime endDate,
                Value<bool> isActive = const Value.absent(),
              }) => SemesterRowsCompanion.insert(
                id: id,
                name: name,
                startDate: startDate,
                endDate: endDate,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SemesterRowsTable, SemesterRow>(table),
                  $$SemesterRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({courseRowsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (courseRowsRefs) db.courseRows],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (courseRowsRefs)
                    await $_getPrefetchedDataByColumns<
                      SemesterRow,
                      $SemesterRowsTable,
                      CourseRow,
                      $CourseRowsTable
                    >(
                      currentTable: table,
                      referencedTable: $$SemesterRowsTableReferences
                          ._courseRowsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SemesterRowsTableReferences(
                            db,
                            table,
                            p0,
                          ).courseRowsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'semester_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SemesterRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SemesterRowsTable,
      SemesterRow,
      $$SemesterRowsTableFilterComposer,
      $$SemesterRowsTableOrderingComposer,
      $$SemesterRowsTableAnnotationComposer,
      $$SemesterRowsTableCreateCompanionBuilder,
      $$SemesterRowsTableUpdateCompanionBuilder,
      (SemesterRow, $$SemesterRowsTableReferences),
      SemesterRow,
      PrefetchHooks Function({bool courseRowsRefs})
    >;
typedef $$CourseRowsTableCreateCompanionBuilder = CourseRowsCompanion Function({
  Value<int> id,
  required int semesterId,
  required String name,
  required String code,
  required double creditHours,
  Value<double> attendanceThreshold,
  Value<double?> targetGrade,
  Value<bool> archived,
});
typedef $$CourseRowsTableUpdateCompanionBuilder = CourseRowsCompanion Function({
  Value<int> id,
  Value<int> semesterId,
  Value<String> name,
  Value<String> code,
  Value<double> creditHours,
  Value<double> attendanceThreshold,
  Value<double?> targetGrade,
  Value<bool> archived,
});

final class $$CourseRowsTableReferences
    extends BaseReferences<_$AppDatabase, $CourseRowsTable, CourseRow> {
  $$CourseRowsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SemesterRowsTable _semesterIdTable(_$AppDatabase db) => db
      .semesterRows
      .createAlias('course_rows__semester_id__semester_rows__id');

  $$SemesterRowsTableProcessedTableManager get semesterId {
    final $_column = $_itemColumn<int>('semester_id')!;

    final manager = $$SemesterRowsTableTableManager(
      $_db,
      $_db.semesterRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_semesterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $GradingCategoryRowsTable,
    List<GradingCategoryRow>
  >
  _gradingCategoryRowsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.gradingCategoryRows,
        aliasName: 'course_rows__id__grading_category_rows__course_id',
      );

  $$GradingCategoryRowsTableProcessedTableManager get gradingCategoryRowsRefs {
    final manager = $$GradingCategoryRowsTableTableManager(
      $_db,
      $_db.gradingCategoryRows,
    ).filter((f) => f.courseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _gradingCategoryRowsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TaskRowsTable, List<TaskRow>> _taskRowsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.taskRows,
    aliasName: 'course_rows__id__task_rows__course_id',
  );

  $$TaskRowsTableProcessedTableManager get taskRowsRefs {
    final manager = $$TaskRowsTableTableManager(
      $_db,
      $_db.taskRows,
    ).filter((f) => f.courseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_taskRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ClassSlotRowsTable, List<ClassSlotRow>>
  _classSlotRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.classSlotRows,
    aliasName: 'course_rows__id__class_slot_rows__course_id',
  );

  $$ClassSlotRowsTableProcessedTableManager get classSlotRowsRefs {
    final manager = $$ClassSlotRowsTableTableManager(
      $_db,
      $_db.classSlotRows,
    ).filter((f) => f.courseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_classSlotRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExamRowsTable, List<ExamRow>> _examRowsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.examRows,
    aliasName: 'course_rows__id__exam_rows__course_id',
  );

  $$ExamRowsTableProcessedTableManager get examRowsRefs {
    final manager = $$ExamRowsTableTableManager(
      $_db,
      $_db.examRows,
    ).filter((f) => f.courseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_examRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CourseFolderRowsTable, List<CourseFolderRow>>
  _courseFolderRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.courseFolderRows,
    aliasName: 'course_rows__id__course_folder_rows__course_id',
  );

  $$CourseFolderRowsTableProcessedTableManager get courseFolderRowsRefs {
    final manager = $$CourseFolderRowsTableTableManager(
      $_db,
      $_db.courseFolderRows,
    ).filter((f) => f.courseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _courseFolderRowsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CourseFileRowsTable, List<CourseFileRow>>
  _courseFileRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.courseFileRows,
    aliasName: 'course_rows__id__course_file_rows__course_id',
  );

  $$CourseFileRowsTableProcessedTableManager get courseFileRowsRefs {
    final manager = $$CourseFileRowsTableTableManager(
      $_db,
      $_db.courseFileRows,
    ).filter((f) => f.courseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_courseFileRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CourseRowsTableFilterComposer
    extends Composer<_$AppDatabase, $CourseRowsTable> {
  $$CourseRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditHours => $composableBuilder(
    column: $table.creditHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get attendanceThreshold => $composableBuilder(
    column: $table.attendanceThreshold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetGrade => $composableBuilder(
    column: $table.targetGrade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  $$SemesterRowsTableFilterComposer get semesterId {
    final $$SemesterRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.semesterId,
      referencedTable: $db.semesterRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SemesterRowsTableFilterComposer(
            $db: $db,
            $table: $db.semesterRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> gradingCategoryRowsRefs(
    Expression<bool> Function($$GradingCategoryRowsTableFilterComposer f) f,
  ) {
    final $$GradingCategoryRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gradingCategoryRows,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GradingCategoryRowsTableFilterComposer(
            $db: $db,
            $table: $db.gradingCategoryRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> taskRowsRefs(
    Expression<bool> Function($$TaskRowsTableFilterComposer f) f,
  ) {
    final $$TaskRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskRows,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskRowsTableFilterComposer(
            $db: $db,
            $table: $db.taskRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> classSlotRowsRefs(
    Expression<bool> Function($$ClassSlotRowsTableFilterComposer f) f,
  ) {
    final $$ClassSlotRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.classSlotRows,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassSlotRowsTableFilterComposer(
            $db: $db,
            $table: $db.classSlotRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> examRowsRefs(
    Expression<bool> Function($$ExamRowsTableFilterComposer f) f,
  ) {
    final $$ExamRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examRows,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamRowsTableFilterComposer(
            $db: $db,
            $table: $db.examRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> courseFolderRowsRefs(
    Expression<bool> Function($$CourseFolderRowsTableFilterComposer f) f,
  ) {
    final $$CourseFolderRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseFolderRows,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseFolderRowsTableFilterComposer(
            $db: $db,
            $table: $db.courseFolderRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> courseFileRowsRefs(
    Expression<bool> Function($$CourseFileRowsTableFilterComposer f) f,
  ) {
    final $$CourseFileRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseFileRows,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseFileRowsTableFilterComposer(
            $db: $db,
            $table: $db.courseFileRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CourseRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $CourseRowsTable> {
  $$CourseRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditHours => $composableBuilder(
    column: $table.creditHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get attendanceThreshold => $composableBuilder(
    column: $table.attendanceThreshold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetGrade => $composableBuilder(
    column: $table.targetGrade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );

  $$SemesterRowsTableOrderingComposer get semesterId {
    final $$SemesterRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.semesterId,
      referencedTable: $db.semesterRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SemesterRowsTableOrderingComposer(
            $db: $db,
            $table: $db.semesterRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CourseRowsTable> {
  $$CourseRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<double> get creditHours => $composableBuilder(
    column: $table.creditHours,
    builder: (column) => column,
  );

  GeneratedColumn<double> get attendanceThreshold => $composableBuilder(
    column: $table.attendanceThreshold,
    builder: (column) => column,
  );

  GeneratedColumn<double> get targetGrade => $composableBuilder(
    column: $table.targetGrade,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  $$SemesterRowsTableAnnotationComposer get semesterId {
    final $$SemesterRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.semesterId,
      referencedTable: $db.semesterRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SemesterRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.semesterRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> gradingCategoryRowsRefs<T extends Object>(
    Expression<T> Function($$GradingCategoryRowsTableAnnotationComposer a) f,
  ) {
    final $$GradingCategoryRowsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.gradingCategoryRows,
          getReferencedColumn: (t) => t.courseId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GradingCategoryRowsTableAnnotationComposer(
                $db: $db,
                $table: $db.gradingCategoryRows,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> taskRowsRefs<T extends Object>(
    Expression<T> Function($$TaskRowsTableAnnotationComposer a) f,
  ) {
    final $$TaskRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskRows,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.taskRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> classSlotRowsRefs<T extends Object>(
    Expression<T> Function($$ClassSlotRowsTableAnnotationComposer a) f,
  ) {
    final $$ClassSlotRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.classSlotRows,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassSlotRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.classSlotRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> examRowsRefs<T extends Object>(
    Expression<T> Function($$ExamRowsTableAnnotationComposer a) f,
  ) {
    final $$ExamRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examRows,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.examRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> courseFolderRowsRefs<T extends Object>(
    Expression<T> Function($$CourseFolderRowsTableAnnotationComposer a) f,
  ) {
    final $$CourseFolderRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseFolderRows,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseFolderRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.courseFolderRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> courseFileRowsRefs<T extends Object>(
    Expression<T> Function($$CourseFileRowsTableAnnotationComposer a) f,
  ) {
    final $$CourseFileRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseFileRows,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseFileRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.courseFileRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CourseRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CourseRowsTable,
          CourseRow,
          $$CourseRowsTableFilterComposer,
          $$CourseRowsTableOrderingComposer,
          $$CourseRowsTableAnnotationComposer,
          $$CourseRowsTableCreateCompanionBuilder,
          $$CourseRowsTableUpdateCompanionBuilder,
          (CourseRow, $$CourseRowsTableReferences),
          CourseRow,
          PrefetchHooks Function({
            bool semesterId,
            bool gradingCategoryRowsRefs,
            bool taskRowsRefs,
            bool classSlotRowsRefs,
            bool examRowsRefs,
            bool courseFolderRowsRefs,
            bool courseFileRowsRefs,
          })
        > {
  $$CourseRowsTableTableManager(_$AppDatabase db, $CourseRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CourseRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CourseRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CourseRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> semesterId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<double> creditHours = const Value.absent(),
                Value<double> attendanceThreshold = const Value.absent(),
                Value<double?> targetGrade = const Value.absent(),
                Value<bool> archived = const Value.absent(),
              }) => CourseRowsCompanion(
                id: id,
                semesterId: semesterId,
                name: name,
                code: code,
                creditHours: creditHours,
                attendanceThreshold: attendanceThreshold,
                targetGrade: targetGrade,
                archived: archived,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int semesterId,
                required String name,
                required String code,
                required double creditHours,
                Value<double> attendanceThreshold = const Value.absent(),
                Value<double?> targetGrade = const Value.absent(),
                Value<bool> archived = const Value.absent(),
              }) => CourseRowsCompanion.insert(
                id: id,
                semesterId: semesterId,
                name: name,
                code: code,
                creditHours: creditHours,
                attendanceThreshold: attendanceThreshold,
                targetGrade: targetGrade,
                archived: archived,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CourseRowsTable, CourseRow>(table),
                  $$CourseRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                semesterId = false,
                gradingCategoryRowsRefs = false,
                taskRowsRefs = false,
                classSlotRowsRefs = false,
                examRowsRefs = false,
                courseFolderRowsRefs = false,
                courseFileRowsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (gradingCategoryRowsRefs) db.gradingCategoryRows,
                    if (taskRowsRefs) db.taskRows,
                    if (classSlotRowsRefs) db.classSlotRows,
                    if (examRowsRefs) db.examRows,
                    if (courseFolderRowsRefs) db.courseFolderRows,
                    if (courseFileRowsRefs) db.courseFileRows,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (semesterId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.semesterId,
                            referencedTable: $$CourseRowsTableReferences
                                ._semesterIdTable(db),
                            referencedColumn: $$CourseRowsTableReferences
                                ._semesterIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (gradingCategoryRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          CourseRow,
                          $CourseRowsTable,
                          GradingCategoryRow,
                          $GradingCategoryRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CourseRowsTableReferences
                              ._gradingCategoryRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CourseRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).gradingCategoryRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'course_id',
                          typedResults: items,
                        ),
                      if (taskRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          CourseRow,
                          $CourseRowsTable,
                          TaskRow,
                          $TaskRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CourseRowsTableReferences
                              ._taskRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CourseRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).taskRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'course_id',
                          typedResults: items,
                        ),
                      if (classSlotRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          CourseRow,
                          $CourseRowsTable,
                          ClassSlotRow,
                          $ClassSlotRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CourseRowsTableReferences
                              ._classSlotRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CourseRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).classSlotRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'course_id',
                          typedResults: items,
                        ),
                      if (examRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          CourseRow,
                          $CourseRowsTable,
                          ExamRow,
                          $ExamRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CourseRowsTableReferences
                              ._examRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CourseRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).examRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'course_id',
                          typedResults: items,
                        ),
                      if (courseFolderRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          CourseRow,
                          $CourseRowsTable,
                          CourseFolderRow,
                          $CourseFolderRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CourseRowsTableReferences
                              ._courseFolderRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CourseRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).courseFolderRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'course_id',
                          typedResults: items,
                        ),
                      if (courseFileRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          CourseRow,
                          $CourseRowsTable,
                          CourseFileRow,
                          $CourseFileRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CourseRowsTableReferences
                              ._courseFileRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CourseRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).courseFileRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'course_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CourseRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CourseRowsTable,
      CourseRow,
      $$CourseRowsTableFilterComposer,
      $$CourseRowsTableOrderingComposer,
      $$CourseRowsTableAnnotationComposer,
      $$CourseRowsTableCreateCompanionBuilder,
      $$CourseRowsTableUpdateCompanionBuilder,
      (CourseRow, $$CourseRowsTableReferences),
      CourseRow,
      PrefetchHooks Function({
        bool semesterId,
        bool gradingCategoryRowsRefs,
        bool taskRowsRefs,
        bool classSlotRowsRefs,
        bool examRowsRefs,
        bool courseFolderRowsRefs,
        bool courseFileRowsRefs,
      })
    >;
typedef $$GradingCategoryRowsTableCreateCompanionBuilder =
    GradingCategoryRowsCompanion Function({
      Value<int> id,
      required int courseId,
      required String name,
      required double weight,
    });
typedef $$GradingCategoryRowsTableUpdateCompanionBuilder =
    GradingCategoryRowsCompanion Function({
      Value<int> id,
      Value<int> courseId,
      Value<String> name,
      Value<double> weight,
    });

final class $$GradingCategoryRowsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $GradingCategoryRowsTable,
          GradingCategoryRow
        > {
  $$GradingCategoryRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CourseRowsTable _courseIdTable(_$AppDatabase db) => db.courseRows
      .createAlias('grading_category_rows__course_id__course_rows__id');

  $$CourseRowsTableProcessedTableManager get courseId {
    final $_column = $_itemColumn<int>('course_id')!;

    final manager = $$CourseRowsTableTableManager(
      $_db,
      $_db.courseRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TaskRowsTable, List<TaskRow>> _taskRowsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.taskRows,
    aliasName: 'grading_category_rows__id__task_rows__category_id',
  );

  $$TaskRowsTableProcessedTableManager get taskRowsRefs {
    final manager = $$TaskRowsTableTableManager(
      $_db,
      $_db.taskRows,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_taskRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GradingCategoryRowsTableFilterComposer
    extends Composer<_$AppDatabase, $GradingCategoryRowsTable> {
  $$GradingCategoryRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnFilters(column),
  );

  $$CourseRowsTableFilterComposer get courseId {
    final $$CourseRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableFilterComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> taskRowsRefs(
    Expression<bool> Function($$TaskRowsTableFilterComposer f) f,
  ) {
    final $$TaskRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskRows,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskRowsTableFilterComposer(
            $db: $db,
            $table: $db.taskRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GradingCategoryRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $GradingCategoryRowsTable> {
  $$GradingCategoryRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnOrderings(column),
  );

  $$CourseRowsTableOrderingComposer get courseId {
    final $$CourseRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableOrderingComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GradingCategoryRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GradingCategoryRowsTable> {
  $$GradingCategoryRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  $$CourseRowsTableAnnotationComposer get courseId {
    final $$CourseRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> taskRowsRefs<T extends Object>(
    Expression<T> Function($$TaskRowsTableAnnotationComposer a) f,
  ) {
    final $$TaskRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskRows,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.taskRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GradingCategoryRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GradingCategoryRowsTable,
          GradingCategoryRow,
          $$GradingCategoryRowsTableFilterComposer,
          $$GradingCategoryRowsTableOrderingComposer,
          $$GradingCategoryRowsTableAnnotationComposer,
          $$GradingCategoryRowsTableCreateCompanionBuilder,
          $$GradingCategoryRowsTableUpdateCompanionBuilder,
          (GradingCategoryRow, $$GradingCategoryRowsTableReferences),
          GradingCategoryRow,
          PrefetchHooks Function({bool courseId, bool taskRowsRefs})
        > {
  $$GradingCategoryRowsTableTableManager(
    _$AppDatabase db,
    $GradingCategoryRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GradingCategoryRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GradingCategoryRowsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$GradingCategoryRowsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> courseId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> weight = const Value.absent(),
              }) => GradingCategoryRowsCompanion(
                id: id,
                courseId: courseId,
                name: name,
                weight: weight,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int courseId,
                required String name,
                required double weight,
              }) => GradingCategoryRowsCompanion.insert(
                id: id,
                courseId: courseId,
                name: name,
                weight: weight,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GradingCategoryRowsTable, GradingCategoryRow>(
                    table,
                  ),
                  $$GradingCategoryRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({courseId = false, taskRowsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (taskRowsRefs) db.taskRows],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (courseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.courseId,
                        referencedTable: $$GradingCategoryRowsTableReferences
                            ._courseIdTable(db),
                        referencedColumn: $$GradingCategoryRowsTableReferences
                            ._courseIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (taskRowsRefs)
                    await $_getPrefetchedDataByColumns<
                      GradingCategoryRow,
                      $GradingCategoryRowsTable,
                      TaskRow,
                      $TaskRowsTable
                    >(
                      currentTable: table,
                      referencedTable: $$GradingCategoryRowsTableReferences
                          ._taskRowsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$GradingCategoryRowsTableReferences(
                            db,
                            table,
                            p0,
                          ).taskRowsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'category_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$GradingCategoryRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GradingCategoryRowsTable,
      GradingCategoryRow,
      $$GradingCategoryRowsTableFilterComposer,
      $$GradingCategoryRowsTableOrderingComposer,
      $$GradingCategoryRowsTableAnnotationComposer,
      $$GradingCategoryRowsTableCreateCompanionBuilder,
      $$GradingCategoryRowsTableUpdateCompanionBuilder,
      (GradingCategoryRow, $$GradingCategoryRowsTableReferences),
      GradingCategoryRow,
      PrefetchHooks Function({bool courseId, bool taskRowsRefs})
    >;
typedef $$TaskRowsTableCreateCompanionBuilder = TaskRowsCompanion Function({
  Value<int> id,
  required int courseId,
  required String title,
  required String type,
  required DateTime dueAt,
  required String priority,
  required String status,
  Value<String?> notes,
  Value<double?> effortHours,
  Value<int?> categoryId,
  Value<double?> score,
  Value<double?> maxScore,
  Value<bool> reminderEnabled,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> completedAt,
});
typedef $$TaskRowsTableUpdateCompanionBuilder = TaskRowsCompanion Function({
  Value<int> id,
  Value<int> courseId,
  Value<String> title,
  Value<String> type,
  Value<DateTime> dueAt,
  Value<String> priority,
  Value<String> status,
  Value<String?> notes,
  Value<double?> effortHours,
  Value<int?> categoryId,
  Value<double?> score,
  Value<double?> maxScore,
  Value<bool> reminderEnabled,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> completedAt,
});

final class $$TaskRowsTableReferences
    extends BaseReferences<_$AppDatabase, $TaskRowsTable, TaskRow> {
  $$TaskRowsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CourseRowsTable _courseIdTable(_$AppDatabase db) =>
      db.courseRows.createAlias('task_rows__course_id__course_rows__id');

  $$CourseRowsTableProcessedTableManager get courseId {
    final $_column = $_itemColumn<int>('course_id')!;

    final manager = $$CourseRowsTableTableManager(
      $_db,
      $_db.courseRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $GradingCategoryRowsTable _categoryIdTable(_$AppDatabase db) => db
      .gradingCategoryRows
      .createAlias('task_rows__category_id__grading_category_rows__id');

  $$GradingCategoryRowsTableProcessedTableManager? get categoryId {
    final $_column = $_itemColumn<int>('category_id');
    if ($_column == null) return null;
    final manager = $$GradingCategoryRowsTableTableManager(
      $_db,
      $_db.gradingCategoryRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CampusUpdateRowsTable, List<CampusUpdateRow>>
  _campusUpdateRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.campusUpdateRows,
    aliasName: 'task_rows__id__campus_update_rows__task_id',
  );

  $$CampusUpdateRowsTableProcessedTableManager get campusUpdateRowsRefs {
    final manager = $$CampusUpdateRowsTableTableManager(
      $_db,
      $_db.campusUpdateRows,
    ).filter((f) => f.taskId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _campusUpdateRowsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExamRowsTable, List<ExamRow>> _examRowsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.examRows,
    aliasName: 'task_rows__id__exam_rows__task_id',
  );

  $$ExamRowsTableProcessedTableManager get examRowsRefs {
    final manager = $$ExamRowsTableTableManager(
      $_db,
      $_db.examRows,
    ).filter((f) => f.taskId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_examRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TaskRowsTableFilterComposer
    extends Composer<_$AppDatabase, $TaskRowsTable> {
  $$TaskRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get effortHours => $composableBuilder(
    column: $table.effortHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxScore => $composableBuilder(
    column: $table.maxScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CourseRowsTableFilterComposer get courseId {
    final $$CourseRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableFilterComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$GradingCategoryRowsTableFilterComposer get categoryId {
    final $$GradingCategoryRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.gradingCategoryRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GradingCategoryRowsTableFilterComposer(
            $db: $db,
            $table: $db.gradingCategoryRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> campusUpdateRowsRefs(
    Expression<bool> Function($$CampusUpdateRowsTableFilterComposer f) f,
  ) {
    final $$CampusUpdateRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.campusUpdateRows,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampusUpdateRowsTableFilterComposer(
            $db: $db,
            $table: $db.campusUpdateRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> examRowsRefs(
    Expression<bool> Function($$ExamRowsTableFilterComposer f) f,
  ) {
    final $$ExamRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examRows,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamRowsTableFilterComposer(
            $db: $db,
            $table: $db.examRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TaskRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $TaskRowsTable> {
  $$TaskRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get effortHours => $composableBuilder(
    column: $table.effortHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxScore => $composableBuilder(
    column: $table.maxScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CourseRowsTableOrderingComposer get courseId {
    final $$CourseRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableOrderingComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$GradingCategoryRowsTableOrderingComposer get categoryId {
    final $$GradingCategoryRowsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.gradingCategoryRows,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GradingCategoryRowsTableOrderingComposer(
                $db: $db,
                $table: $db.gradingCategoryRows,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TaskRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaskRowsTable> {
  $$TaskRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<double> get effortHours => $composableBuilder(
    column: $table.effortHours,
    builder: (column) => column,
  );

  GeneratedColumn<double> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<double> get maxScore =>
      $composableBuilder(column: $table.maxScore, builder: (column) => column);

  GeneratedColumn<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  $$CourseRowsTableAnnotationComposer get courseId {
    final $$CourseRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$GradingCategoryRowsTableAnnotationComposer get categoryId {
    final $$GradingCategoryRowsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.gradingCategoryRows,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GradingCategoryRowsTableAnnotationComposer(
                $db: $db,
                $table: $db.gradingCategoryRows,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> campusUpdateRowsRefs<T extends Object>(
    Expression<T> Function($$CampusUpdateRowsTableAnnotationComposer a) f,
  ) {
    final $$CampusUpdateRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.campusUpdateRows,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampusUpdateRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.campusUpdateRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> examRowsRefs<T extends Object>(
    Expression<T> Function($$ExamRowsTableAnnotationComposer a) f,
  ) {
    final $$ExamRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examRows,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.examRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TaskRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TaskRowsTable,
          TaskRow,
          $$TaskRowsTableFilterComposer,
          $$TaskRowsTableOrderingComposer,
          $$TaskRowsTableAnnotationComposer,
          $$TaskRowsTableCreateCompanionBuilder,
          $$TaskRowsTableUpdateCompanionBuilder,
          (TaskRow, $$TaskRowsTableReferences),
          TaskRow,
          PrefetchHooks Function({
            bool courseId,
            bool categoryId,
            bool campusUpdateRowsRefs,
            bool examRowsRefs,
          })
        > {
  $$TaskRowsTableTableManager(_$AppDatabase db, $TaskRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaskRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaskRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaskRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> courseId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> dueAt = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<double?> effortHours = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                Value<double?> score = const Value.absent(),
                Value<double?> maxScore = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => TaskRowsCompanion(
                id: id,
                courseId: courseId,
                title: title,
                type: type,
                dueAt: dueAt,
                priority: priority,
                status: status,
                notes: notes,
                effortHours: effortHours,
                categoryId: categoryId,
                score: score,
                maxScore: maxScore,
                reminderEnabled: reminderEnabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                completedAt: completedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int courseId,
                required String title,
                required String type,
                required DateTime dueAt,
                required String priority,
                required String status,
                Value<String?> notes = const Value.absent(),
                Value<double?> effortHours = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                Value<double?> score = const Value.absent(),
                Value<double?> maxScore = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> completedAt = const Value.absent(),
              }) => TaskRowsCompanion.insert(
                id: id,
                courseId: courseId,
                title: title,
                type: type,
                dueAt: dueAt,
                priority: priority,
                status: status,
                notes: notes,
                effortHours: effortHours,
                categoryId: categoryId,
                score: score,
                maxScore: maxScore,
                reminderEnabled: reminderEnabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                completedAt: completedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TaskRowsTable, TaskRow>(table),
                  $$TaskRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                courseId = false,
                categoryId = false,
                campusUpdateRowsRefs = false,
                examRowsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (campusUpdateRowsRefs) db.campusUpdateRows,
                    if (examRowsRefs) db.examRows,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (courseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.courseId,
                            referencedTable: $$TaskRowsTableReferences
                                ._courseIdTable(db),
                            referencedColumn: $$TaskRowsTableReferences
                                ._courseIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (categoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$TaskRowsTableReferences
                                ._categoryIdTable(db),
                            referencedColumn: $$TaskRowsTableReferences
                                ._categoryIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (campusUpdateRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          TaskRow,
                          $TaskRowsTable,
                          CampusUpdateRow,
                          $CampusUpdateRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TaskRowsTableReferences
                              ._campusUpdateRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TaskRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).campusUpdateRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'task_id',
                          typedResults: items,
                        ),
                      if (examRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          TaskRow,
                          $TaskRowsTable,
                          ExamRow,
                          $ExamRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TaskRowsTableReferences
                              ._examRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TaskRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).examRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'task_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TaskRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TaskRowsTable,
      TaskRow,
      $$TaskRowsTableFilterComposer,
      $$TaskRowsTableOrderingComposer,
      $$TaskRowsTableAnnotationComposer,
      $$TaskRowsTableCreateCompanionBuilder,
      $$TaskRowsTableUpdateCompanionBuilder,
      (TaskRow, $$TaskRowsTableReferences),
      TaskRow,
      PrefetchHooks Function({
        bool courseId,
        bool categoryId,
        bool campusUpdateRowsRefs,
        bool examRowsRefs,
      })
    >;
typedef $$ClassSlotRowsTableCreateCompanionBuilder =
    ClassSlotRowsCompanion Function({
      Value<int> id,
      required int courseId,
      required int weekday,
      required int startMinutes,
      required int endMinutes,
      Value<String?> room,
      required String type,
    });
typedef $$ClassSlotRowsTableUpdateCompanionBuilder =
    ClassSlotRowsCompanion Function({
      Value<int> id,
      Value<int> courseId,
      Value<int> weekday,
      Value<int> startMinutes,
      Value<int> endMinutes,
      Value<String?> room,
      Value<String> type,
    });

final class $$ClassSlotRowsTableReferences
    extends BaseReferences<_$AppDatabase, $ClassSlotRowsTable, ClassSlotRow> {
  $$ClassSlotRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CourseRowsTable _courseIdTable(_$AppDatabase db) =>
      db.courseRows.createAlias('class_slot_rows__course_id__course_rows__id');

  $$CourseRowsTableProcessedTableManager get courseId {
    final $_column = $_itemColumn<int>('course_id')!;

    final manager = $$CourseRowsTableTableManager(
      $_db,
      $_db.courseRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $AttendanceRecordRowsTable,
    List<AttendanceRecordRow>
  >
  _attendanceRecordRowsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.attendanceRecordRows,
        aliasName: 'class_slot_rows__id__attendance_record_rows__class_slot_id',
      );

  $$AttendanceRecordRowsTableProcessedTableManager
  get attendanceRecordRowsRefs {
    final manager = $$AttendanceRecordRowsTableTableManager(
      $_db,
      $_db.attendanceRecordRows,
    ).filter((f) => f.classSlotId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _attendanceRecordRowsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CampusUpdateRowsTable, List<CampusUpdateRow>>
  _campusUpdateRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.campusUpdateRows,
    aliasName: 'class_slot_rows__id__campus_update_rows__class_slot_id',
  );

  $$CampusUpdateRowsTableProcessedTableManager get campusUpdateRowsRefs {
    final manager = $$CampusUpdateRowsTableTableManager(
      $_db,
      $_db.campusUpdateRows,
    ).filter((f) => f.classSlotId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _campusUpdateRowsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClassSlotRowsTableFilterComposer
    extends Composer<_$AppDatabase, $ClassSlotRowsTable> {
  $$ClassSlotRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endMinutes => $composableBuilder(
    column: $table.endMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  $$CourseRowsTableFilterComposer get courseId {
    final $$CourseRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableFilterComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> attendanceRecordRowsRefs(
    Expression<bool> Function($$AttendanceRecordRowsTableFilterComposer f) f,
  ) {
    final $$AttendanceRecordRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attendanceRecordRows,
      getReferencedColumn: (t) => t.classSlotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttendanceRecordRowsTableFilterComposer(
            $db: $db,
            $table: $db.attendanceRecordRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> campusUpdateRowsRefs(
    Expression<bool> Function($$CampusUpdateRowsTableFilterComposer f) f,
  ) {
    final $$CampusUpdateRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.campusUpdateRows,
      getReferencedColumn: (t) => t.classSlotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampusUpdateRowsTableFilterComposer(
            $db: $db,
            $table: $db.campusUpdateRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClassSlotRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClassSlotRowsTable> {
  $$ClassSlotRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endMinutes => $composableBuilder(
    column: $table.endMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  $$CourseRowsTableOrderingComposer get courseId {
    final $$CourseRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableOrderingComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClassSlotRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClassSlotRowsTable> {
  $$ClassSlotRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  GeneratedColumn<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endMinutes => $composableBuilder(
    column: $table.endMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get room =>
      $composableBuilder(column: $table.room, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  $$CourseRowsTableAnnotationComposer get courseId {
    final $$CourseRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> attendanceRecordRowsRefs<T extends Object>(
    Expression<T> Function($$AttendanceRecordRowsTableAnnotationComposer a) f,
  ) {
    final $$AttendanceRecordRowsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.attendanceRecordRows,
          getReferencedColumn: (t) => t.classSlotId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AttendanceRecordRowsTableAnnotationComposer(
                $db: $db,
                $table: $db.attendanceRecordRows,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> campusUpdateRowsRefs<T extends Object>(
    Expression<T> Function($$CampusUpdateRowsTableAnnotationComposer a) f,
  ) {
    final $$CampusUpdateRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.campusUpdateRows,
      getReferencedColumn: (t) => t.classSlotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampusUpdateRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.campusUpdateRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClassSlotRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClassSlotRowsTable,
          ClassSlotRow,
          $$ClassSlotRowsTableFilterComposer,
          $$ClassSlotRowsTableOrderingComposer,
          $$ClassSlotRowsTableAnnotationComposer,
          $$ClassSlotRowsTableCreateCompanionBuilder,
          $$ClassSlotRowsTableUpdateCompanionBuilder,
          (ClassSlotRow, $$ClassSlotRowsTableReferences),
          ClassSlotRow,
          PrefetchHooks Function({
            bool courseId,
            bool attendanceRecordRowsRefs,
            bool campusUpdateRowsRefs,
          })
        > {
  $$ClassSlotRowsTableTableManager(_$AppDatabase db, $ClassSlotRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClassSlotRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClassSlotRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClassSlotRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> courseId = const Value.absent(),
                Value<int> weekday = const Value.absent(),
                Value<int> startMinutes = const Value.absent(),
                Value<int> endMinutes = const Value.absent(),
                Value<String?> room = const Value.absent(),
                Value<String> type = const Value.absent(),
              }) => ClassSlotRowsCompanion(
                id: id,
                courseId: courseId,
                weekday: weekday,
                startMinutes: startMinutes,
                endMinutes: endMinutes,
                room: room,
                type: type,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int courseId,
                required int weekday,
                required int startMinutes,
                required int endMinutes,
                Value<String?> room = const Value.absent(),
                required String type,
              }) => ClassSlotRowsCompanion.insert(
                id: id,
                courseId: courseId,
                weekday: weekday,
                startMinutes: startMinutes,
                endMinutes: endMinutes,
                room: room,
                type: type,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClassSlotRowsTable, ClassSlotRow>(table),
                  $$ClassSlotRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                courseId = false,
                attendanceRecordRowsRefs = false,
                campusUpdateRowsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (attendanceRecordRowsRefs) db.attendanceRecordRows,
                    if (campusUpdateRowsRefs) db.campusUpdateRows,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (courseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.courseId,
                            referencedTable: $$ClassSlotRowsTableReferences
                                ._courseIdTable(db),
                            referencedColumn: $$ClassSlotRowsTableReferences
                                ._courseIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (attendanceRecordRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          ClassSlotRow,
                          $ClassSlotRowsTable,
                          AttendanceRecordRow,
                          $AttendanceRecordRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ClassSlotRowsTableReferences
                              ._attendanceRecordRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClassSlotRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).attendanceRecordRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'class_slot_id',
                          typedResults: items,
                        ),
                      if (campusUpdateRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          ClassSlotRow,
                          $ClassSlotRowsTable,
                          CampusUpdateRow,
                          $CampusUpdateRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ClassSlotRowsTableReferences
                              ._campusUpdateRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClassSlotRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).campusUpdateRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'class_slot_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ClassSlotRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClassSlotRowsTable,
      ClassSlotRow,
      $$ClassSlotRowsTableFilterComposer,
      $$ClassSlotRowsTableOrderingComposer,
      $$ClassSlotRowsTableAnnotationComposer,
      $$ClassSlotRowsTableCreateCompanionBuilder,
      $$ClassSlotRowsTableUpdateCompanionBuilder,
      (ClassSlotRow, $$ClassSlotRowsTableReferences),
      ClassSlotRow,
      PrefetchHooks Function({
        bool courseId,
        bool attendanceRecordRowsRefs,
        bool campusUpdateRowsRefs,
      })
    >;
typedef $$AttendanceRecordRowsTableCreateCompanionBuilder =
    AttendanceRecordRowsCompanion Function({
      Value<int> id,
      required int classSlotId,
      required String date,
      required String status,
    });
typedef $$AttendanceRecordRowsTableUpdateCompanionBuilder =
    AttendanceRecordRowsCompanion Function({
      Value<int> id,
      Value<int> classSlotId,
      Value<String> date,
      Value<String> status,
    });

final class $$AttendanceRecordRowsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AttendanceRecordRowsTable,
          AttendanceRecordRow
        > {
  $$AttendanceRecordRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClassSlotRowsTable _classSlotIdTable(_$AppDatabase db) =>
      db.classSlotRows.createAlias(
        'attendance_record_rows__class_slot_id__class_slot_rows__id',
      );

  $$ClassSlotRowsTableProcessedTableManager get classSlotId {
    final $_column = $_itemColumn<int>('class_slot_id')!;

    final manager = $$ClassSlotRowsTableTableManager(
      $_db,
      $_db.classSlotRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_classSlotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AttendanceRecordRowsTableFilterComposer
    extends Composer<_$AppDatabase, $AttendanceRecordRowsTable> {
  $$AttendanceRecordRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$ClassSlotRowsTableFilterComposer get classSlotId {
    final $$ClassSlotRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classSlotId,
      referencedTable: $db.classSlotRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassSlotRowsTableFilterComposer(
            $db: $db,
            $table: $db.classSlotRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttendanceRecordRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttendanceRecordRowsTable> {
  $$AttendanceRecordRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClassSlotRowsTableOrderingComposer get classSlotId {
    final $$ClassSlotRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classSlotId,
      referencedTable: $db.classSlotRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassSlotRowsTableOrderingComposer(
            $db: $db,
            $table: $db.classSlotRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttendanceRecordRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttendanceRecordRowsTable> {
  $$AttendanceRecordRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$ClassSlotRowsTableAnnotationComposer get classSlotId {
    final $$ClassSlotRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classSlotId,
      referencedTable: $db.classSlotRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassSlotRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.classSlotRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttendanceRecordRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttendanceRecordRowsTable,
          AttendanceRecordRow,
          $$AttendanceRecordRowsTableFilterComposer,
          $$AttendanceRecordRowsTableOrderingComposer,
          $$AttendanceRecordRowsTableAnnotationComposer,
          $$AttendanceRecordRowsTableCreateCompanionBuilder,
          $$AttendanceRecordRowsTableUpdateCompanionBuilder,
          (AttendanceRecordRow, $$AttendanceRecordRowsTableReferences),
          AttendanceRecordRow,
          PrefetchHooks Function({bool classSlotId})
        > {
  $$AttendanceRecordRowsTableTableManager(
    _$AppDatabase db,
    $AttendanceRecordRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttendanceRecordRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttendanceRecordRowsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AttendanceRecordRowsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> classSlotId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => AttendanceRecordRowsCompanion(
                id: id,
                classSlotId: classSlotId,
                date: date,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int classSlotId,
                required String date,
                required String status,
              }) => AttendanceRecordRowsCompanion.insert(
                id: id,
                classSlotId: classSlotId,
                date: date,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AttendanceRecordRowsTable, AttendanceRecordRow>(
                    table,
                  ),
                  $$AttendanceRecordRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({classSlotId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (classSlotId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.classSlotId,
                        referencedTable: $$AttendanceRecordRowsTableReferences
                            ._classSlotIdTable(db),
                        referencedColumn: $$AttendanceRecordRowsTableReferences
                            ._classSlotIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AttendanceRecordRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttendanceRecordRowsTable,
      AttendanceRecordRow,
      $$AttendanceRecordRowsTableFilterComposer,
      $$AttendanceRecordRowsTableOrderingComposer,
      $$AttendanceRecordRowsTableAnnotationComposer,
      $$AttendanceRecordRowsTableCreateCompanionBuilder,
      $$AttendanceRecordRowsTableUpdateCompanionBuilder,
      (AttendanceRecordRow, $$AttendanceRecordRowsTableReferences),
      AttendanceRecordRow,
      PrefetchHooks Function({bool classSlotId})
    >;
typedef $$CampusUpdateRowsTableCreateCompanionBuilder =
    CampusUpdateRowsCompanion Function({
      Value<int> id,
      Value<int?> classSlotId,
      Value<int?> taskId,
      required String date,
      required String kind,
      Value<String?> note,
      Value<int?> newStartMinutes,
      Value<int?> newEndMinutes,
    });
typedef $$CampusUpdateRowsTableUpdateCompanionBuilder =
    CampusUpdateRowsCompanion Function({
      Value<int> id,
      Value<int?> classSlotId,
      Value<int?> taskId,
      Value<String> date,
      Value<String> kind,
      Value<String?> note,
      Value<int?> newStartMinutes,
      Value<int?> newEndMinutes,
    });

final class $$CampusUpdateRowsTableReferences
    extends
        BaseReferences<_$AppDatabase, $CampusUpdateRowsTable, CampusUpdateRow> {
  $$CampusUpdateRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClassSlotRowsTable _classSlotIdTable(_$AppDatabase db) => db
      .classSlotRows
      .createAlias('campus_update_rows__class_slot_id__class_slot_rows__id');

  $$ClassSlotRowsTableProcessedTableManager? get classSlotId {
    final $_column = $_itemColumn<int>('class_slot_id');
    if ($_column == null) return null;
    final manager = $$ClassSlotRowsTableTableManager(
      $_db,
      $_db.classSlotRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_classSlotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TaskRowsTable _taskIdTable(_$AppDatabase db) =>
      db.taskRows.createAlias('campus_update_rows__task_id__task_rows__id');

  $$TaskRowsTableProcessedTableManager? get taskId {
    final $_column = $_itemColumn<int>('task_id');
    if ($_column == null) return null;
    final manager = $$TaskRowsTableTableManager(
      $_db,
      $_db.taskRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_taskIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CampusUpdateRowsTableFilterComposer
    extends Composer<_$AppDatabase, $CampusUpdateRowsTable> {
  $$CampusUpdateRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get newStartMinutes => $composableBuilder(
    column: $table.newStartMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get newEndMinutes => $composableBuilder(
    column: $table.newEndMinutes,
    builder: (column) => ColumnFilters(column),
  );

  $$ClassSlotRowsTableFilterComposer get classSlotId {
    final $$ClassSlotRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classSlotId,
      referencedTable: $db.classSlotRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassSlotRowsTableFilterComposer(
            $db: $db,
            $table: $db.classSlotRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TaskRowsTableFilterComposer get taskId {
    final $$TaskRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.taskRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskRowsTableFilterComposer(
            $db: $db,
            $table: $db.taskRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CampusUpdateRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $CampusUpdateRowsTable> {
  $$CampusUpdateRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get newStartMinutes => $composableBuilder(
    column: $table.newStartMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get newEndMinutes => $composableBuilder(
    column: $table.newEndMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClassSlotRowsTableOrderingComposer get classSlotId {
    final $$ClassSlotRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classSlotId,
      referencedTable: $db.classSlotRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassSlotRowsTableOrderingComposer(
            $db: $db,
            $table: $db.classSlotRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TaskRowsTableOrderingComposer get taskId {
    final $$TaskRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.taskRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskRowsTableOrderingComposer(
            $db: $db,
            $table: $db.taskRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CampusUpdateRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CampusUpdateRowsTable> {
  $$CampusUpdateRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get newStartMinutes => $composableBuilder(
    column: $table.newStartMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get newEndMinutes => $composableBuilder(
    column: $table.newEndMinutes,
    builder: (column) => column,
  );

  $$ClassSlotRowsTableAnnotationComposer get classSlotId {
    final $$ClassSlotRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classSlotId,
      referencedTable: $db.classSlotRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassSlotRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.classSlotRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TaskRowsTableAnnotationComposer get taskId {
    final $$TaskRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.taskRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.taskRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CampusUpdateRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CampusUpdateRowsTable,
          CampusUpdateRow,
          $$CampusUpdateRowsTableFilterComposer,
          $$CampusUpdateRowsTableOrderingComposer,
          $$CampusUpdateRowsTableAnnotationComposer,
          $$CampusUpdateRowsTableCreateCompanionBuilder,
          $$CampusUpdateRowsTableUpdateCompanionBuilder,
          (CampusUpdateRow, $$CampusUpdateRowsTableReferences),
          CampusUpdateRow,
          PrefetchHooks Function({bool classSlotId, bool taskId})
        > {
  $$CampusUpdateRowsTableTableManager(
    _$AppDatabase db,
    $CampusUpdateRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CampusUpdateRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CampusUpdateRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CampusUpdateRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> classSlotId = const Value.absent(),
                Value<int?> taskId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> newStartMinutes = const Value.absent(),
                Value<int?> newEndMinutes = const Value.absent(),
              }) => CampusUpdateRowsCompanion(
                id: id,
                classSlotId: classSlotId,
                taskId: taskId,
                date: date,
                kind: kind,
                note: note,
                newStartMinutes: newStartMinutes,
                newEndMinutes: newEndMinutes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> classSlotId = const Value.absent(),
                Value<int?> taskId = const Value.absent(),
                required String date,
                required String kind,
                Value<String?> note = const Value.absent(),
                Value<int?> newStartMinutes = const Value.absent(),
                Value<int?> newEndMinutes = const Value.absent(),
              }) => CampusUpdateRowsCompanion.insert(
                id: id,
                classSlotId: classSlotId,
                taskId: taskId,
                date: date,
                kind: kind,
                note: note,
                newStartMinutes: newStartMinutes,
                newEndMinutes: newEndMinutes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CampusUpdateRowsTable, CampusUpdateRow>(table),
                  $$CampusUpdateRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({classSlotId = false, taskId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (classSlotId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.classSlotId,
                        referencedTable: $$CampusUpdateRowsTableReferences
                            ._classSlotIdTable(db),
                        referencedColumn: $$CampusUpdateRowsTableReferences
                            ._classSlotIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (taskId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.taskId,
                        referencedTable: $$CampusUpdateRowsTableReferences
                            ._taskIdTable(db),
                        referencedColumn: $$CampusUpdateRowsTableReferences
                            ._taskIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CampusUpdateRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CampusUpdateRowsTable,
      CampusUpdateRow,
      $$CampusUpdateRowsTableFilterComposer,
      $$CampusUpdateRowsTableOrderingComposer,
      $$CampusUpdateRowsTableAnnotationComposer,
      $$CampusUpdateRowsTableCreateCompanionBuilder,
      $$CampusUpdateRowsTableUpdateCompanionBuilder,
      (CampusUpdateRow, $$CampusUpdateRowsTableReferences),
      CampusUpdateRow,
      PrefetchHooks Function({bool classSlotId, bool taskId})
    >;
typedef $$ExamRowsTableCreateCompanionBuilder = ExamRowsCompanion Function({
  Value<int> id,
  required int courseId,
  required int taskId,
  required DateTime dueAt,
  Value<String?> room,
});
typedef $$ExamRowsTableUpdateCompanionBuilder = ExamRowsCompanion Function({
  Value<int> id,
  Value<int> courseId,
  Value<int> taskId,
  Value<DateTime> dueAt,
  Value<String?> room,
});

final class $$ExamRowsTableReferences
    extends BaseReferences<_$AppDatabase, $ExamRowsTable, ExamRow> {
  $$ExamRowsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CourseRowsTable _courseIdTable(_$AppDatabase db) =>
      db.courseRows.createAlias('exam_rows__course_id__course_rows__id');

  $$CourseRowsTableProcessedTableManager get courseId {
    final $_column = $_itemColumn<int>('course_id')!;

    final manager = $$CourseRowsTableTableManager(
      $_db,
      $_db.courseRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TaskRowsTable _taskIdTable(_$AppDatabase db) =>
      db.taskRows.createAlias('exam_rows__task_id__task_rows__id');

  $$TaskRowsTableProcessedTableManager get taskId {
    final $_column = $_itemColumn<int>('task_id')!;

    final manager = $$TaskRowsTableTableManager(
      $_db,
      $_db.taskRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_taskIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ExamTopicRowsTable, List<ExamTopicRow>>
  _examTopicRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.examTopicRows,
    aliasName: 'exam_rows__id__exam_topic_rows__exam_id',
  );

  $$ExamTopicRowsTableProcessedTableManager get examTopicRowsRefs {
    final manager = $$ExamTopicRowsTableTableManager(
      $_db,
      $_db.examTopicRows,
    ).filter((f) => f.examId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_examTopicRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExamRowsTableFilterComposer
    extends Composer<_$AppDatabase, $ExamRowsTable> {
  $$ExamRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnFilters(column),
  );

  $$CourseRowsTableFilterComposer get courseId {
    final $$CourseRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableFilterComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TaskRowsTableFilterComposer get taskId {
    final $$TaskRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.taskRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskRowsTableFilterComposer(
            $db: $db,
            $table: $db.taskRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> examTopicRowsRefs(
    Expression<bool> Function($$ExamTopicRowsTableFilterComposer f) f,
  ) {
    final $$ExamTopicRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examTopicRows,
      getReferencedColumn: (t) => t.examId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamTopicRowsTableFilterComposer(
            $db: $db,
            $table: $db.examTopicRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExamRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExamRowsTable> {
  $$ExamRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnOrderings(column),
  );

  $$CourseRowsTableOrderingComposer get courseId {
    final $$CourseRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableOrderingComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TaskRowsTableOrderingComposer get taskId {
    final $$TaskRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.taskRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskRowsTableOrderingComposer(
            $db: $db,
            $table: $db.taskRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExamRowsTable> {
  $$ExamRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<String> get room =>
      $composableBuilder(column: $table.room, builder: (column) => column);

  $$CourseRowsTableAnnotationComposer get courseId {
    final $$CourseRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TaskRowsTableAnnotationComposer get taskId {
    final $$TaskRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.taskRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.taskRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> examTopicRowsRefs<T extends Object>(
    Expression<T> Function($$ExamTopicRowsTableAnnotationComposer a) f,
  ) {
    final $$ExamTopicRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examTopicRows,
      getReferencedColumn: (t) => t.examId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamTopicRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.examTopicRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExamRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExamRowsTable,
          ExamRow,
          $$ExamRowsTableFilterComposer,
          $$ExamRowsTableOrderingComposer,
          $$ExamRowsTableAnnotationComposer,
          $$ExamRowsTableCreateCompanionBuilder,
          $$ExamRowsTableUpdateCompanionBuilder,
          (ExamRow, $$ExamRowsTableReferences),
          ExamRow,
          PrefetchHooks Function({
            bool courseId,
            bool taskId,
            bool examTopicRowsRefs,
          })
        > {
  $$ExamRowsTableTableManager(_$AppDatabase db, $ExamRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExamRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExamRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExamRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> courseId = const Value.absent(),
                Value<int> taskId = const Value.absent(),
                Value<DateTime> dueAt = const Value.absent(),
                Value<String?> room = const Value.absent(),
              }) => ExamRowsCompanion(
                id: id,
                courseId: courseId,
                taskId: taskId,
                dueAt: dueAt,
                room: room,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int courseId,
                required int taskId,
                required DateTime dueAt,
                Value<String?> room = const Value.absent(),
              }) => ExamRowsCompanion.insert(
                id: id,
                courseId: courseId,
                taskId: taskId,
                dueAt: dueAt,
                room: room,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExamRowsTable, ExamRow>(table),
                  $$ExamRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({courseId = false, taskId = false, examTopicRowsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (examTopicRowsRefs) db.examTopicRows,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (courseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.courseId,
                            referencedTable: $$ExamRowsTableReferences
                                ._courseIdTable(db),
                            referencedColumn: $$ExamRowsTableReferences
                                ._courseIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (taskId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.taskId,
                            referencedTable: $$ExamRowsTableReferences
                                ._taskIdTable(db),
                            referencedColumn: $$ExamRowsTableReferences
                                ._taskIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (examTopicRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          ExamRow,
                          $ExamRowsTable,
                          ExamTopicRow,
                          $ExamTopicRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExamRowsTableReferences
                              ._examTopicRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExamRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).examTopicRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exam_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExamRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExamRowsTable,
      ExamRow,
      $$ExamRowsTableFilterComposer,
      $$ExamRowsTableOrderingComposer,
      $$ExamRowsTableAnnotationComposer,
      $$ExamRowsTableCreateCompanionBuilder,
      $$ExamRowsTableUpdateCompanionBuilder,
      (ExamRow, $$ExamRowsTableReferences),
      ExamRow,
      PrefetchHooks Function({
        bool courseId,
        bool taskId,
        bool examTopicRowsRefs,
      })
    >;
typedef $$ExamTopicRowsTableCreateCompanionBuilder =
    ExamTopicRowsCompanion Function({
      Value<int> id,
      required int examId,
      required String title,
      Value<bool> done,
    });
typedef $$ExamTopicRowsTableUpdateCompanionBuilder =
    ExamTopicRowsCompanion Function({
      Value<int> id,
      Value<int> examId,
      Value<String> title,
      Value<bool> done,
    });

final class $$ExamTopicRowsTableReferences
    extends BaseReferences<_$AppDatabase, $ExamTopicRowsTable, ExamTopicRow> {
  $$ExamTopicRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExamRowsTable _examIdTable(_$AppDatabase db) =>
      db.examRows.createAlias('exam_topic_rows__exam_id__exam_rows__id');

  $$ExamRowsTableProcessedTableManager get examId {
    final $_column = $_itemColumn<int>('exam_id')!;

    final manager = $$ExamRowsTableTableManager(
      $_db,
      $_db.examRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_examIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExamTopicRowsTableFilterComposer
    extends Composer<_$AppDatabase, $ExamTopicRowsTable> {
  $$ExamTopicRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnFilters(column),
  );

  $$ExamRowsTableFilterComposer get examId {
    final $$ExamRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examId,
      referencedTable: $db.examRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamRowsTableFilterComposer(
            $db: $db,
            $table: $db.examRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamTopicRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExamTopicRowsTable> {
  $$ExamTopicRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExamRowsTableOrderingComposer get examId {
    final $$ExamRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examId,
      referencedTable: $db.examRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamRowsTableOrderingComposer(
            $db: $db,
            $table: $db.examRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamTopicRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExamTopicRowsTable> {
  $$ExamTopicRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<bool> get done =>
      $composableBuilder(column: $table.done, builder: (column) => column);

  $$ExamRowsTableAnnotationComposer get examId {
    final $$ExamRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examId,
      referencedTable: $db.examRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.examRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamTopicRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExamTopicRowsTable,
          ExamTopicRow,
          $$ExamTopicRowsTableFilterComposer,
          $$ExamTopicRowsTableOrderingComposer,
          $$ExamTopicRowsTableAnnotationComposer,
          $$ExamTopicRowsTableCreateCompanionBuilder,
          $$ExamTopicRowsTableUpdateCompanionBuilder,
          (ExamTopicRow, $$ExamTopicRowsTableReferences),
          ExamTopicRow,
          PrefetchHooks Function({bool examId})
        > {
  $$ExamTopicRowsTableTableManager(_$AppDatabase db, $ExamTopicRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExamTopicRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExamTopicRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExamTopicRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> examId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<bool> done = const Value.absent(),
              }) => ExamTopicRowsCompanion(
                id: id,
                examId: examId,
                title: title,
                done: done,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int examId,
                required String title,
                Value<bool> done = const Value.absent(),
              }) => ExamTopicRowsCompanion.insert(
                id: id,
                examId: examId,
                title: title,
                done: done,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExamTopicRowsTable, ExamTopicRow>(table),
                  $$ExamTopicRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({examId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (examId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.examId,
                        referencedTable: $$ExamTopicRowsTableReferences
                            ._examIdTable(db),
                        referencedColumn: $$ExamTopicRowsTableReferences
                            ._examIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ExamTopicRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExamTopicRowsTable,
      ExamTopicRow,
      $$ExamTopicRowsTableFilterComposer,
      $$ExamTopicRowsTableOrderingComposer,
      $$ExamTopicRowsTableAnnotationComposer,
      $$ExamTopicRowsTableCreateCompanionBuilder,
      $$ExamTopicRowsTableUpdateCompanionBuilder,
      (ExamTopicRow, $$ExamTopicRowsTableReferences),
      ExamTopicRow,
      PrefetchHooks Function({bool examId})
    >;
typedef $$CourseFolderRowsTableCreateCompanionBuilder =
    CourseFolderRowsCompanion Function({
      Value<int> id,
      required int courseId,
      Value<int?> parentId,
      required String name,
      required DateTime createdAt,
    });
typedef $$CourseFolderRowsTableUpdateCompanionBuilder =
    CourseFolderRowsCompanion Function({
      Value<int> id,
      Value<int> courseId,
      Value<int?> parentId,
      Value<String> name,
      Value<DateTime> createdAt,
    });

final class $$CourseFolderRowsTableReferences
    extends
        BaseReferences<_$AppDatabase, $CourseFolderRowsTable, CourseFolderRow> {
  $$CourseFolderRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CourseRowsTable _courseIdTable(_$AppDatabase db) => db.courseRows
      .createAlias('course_folder_rows__course_id__course_rows__id');

  $$CourseRowsTableProcessedTableManager get courseId {
    final $_column = $_itemColumn<int>('course_id')!;

    final manager = $$CourseRowsTableTableManager(
      $_db,
      $_db.courseRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CourseFileRowsTable, List<CourseFileRow>>
  _courseFileRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.courseFileRows,
    aliasName: 'course_folder_rows__id__course_file_rows__folder_id',
  );

  $$CourseFileRowsTableProcessedTableManager get courseFileRowsRefs {
    final manager = $$CourseFileRowsTableTableManager(
      $_db,
      $_db.courseFileRows,
    ).filter((f) => f.folderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_courseFileRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CourseFolderRowsTableFilterComposer
    extends Composer<_$AppDatabase, $CourseFolderRowsTable> {
  $$CourseFolderRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CourseRowsTableFilterComposer get courseId {
    final $$CourseRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableFilterComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> courseFileRowsRefs(
    Expression<bool> Function($$CourseFileRowsTableFilterComposer f) f,
  ) {
    final $$CourseFileRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseFileRows,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseFileRowsTableFilterComposer(
            $db: $db,
            $table: $db.courseFileRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CourseFolderRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $CourseFolderRowsTable> {
  $$CourseFolderRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CourseRowsTableOrderingComposer get courseId {
    final $$CourseRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableOrderingComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseFolderRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CourseFolderRowsTable> {
  $$CourseFolderRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CourseRowsTableAnnotationComposer get courseId {
    final $$CourseRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> courseFileRowsRefs<T extends Object>(
    Expression<T> Function($$CourseFileRowsTableAnnotationComposer a) f,
  ) {
    final $$CourseFileRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseFileRows,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseFileRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.courseFileRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CourseFolderRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CourseFolderRowsTable,
          CourseFolderRow,
          $$CourseFolderRowsTableFilterComposer,
          $$CourseFolderRowsTableOrderingComposer,
          $$CourseFolderRowsTableAnnotationComposer,
          $$CourseFolderRowsTableCreateCompanionBuilder,
          $$CourseFolderRowsTableUpdateCompanionBuilder,
          (CourseFolderRow, $$CourseFolderRowsTableReferences),
          CourseFolderRow,
          PrefetchHooks Function({bool courseId, bool courseFileRowsRefs})
        > {
  $$CourseFolderRowsTableTableManager(
    _$AppDatabase db,
    $CourseFolderRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CourseFolderRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CourseFolderRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CourseFolderRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> courseId = const Value.absent(),
                Value<int?> parentId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => CourseFolderRowsCompanion(
                id: id,
                courseId: courseId,
                parentId: parentId,
                name: name,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int courseId,
                Value<int?> parentId = const Value.absent(),
                required String name,
                required DateTime createdAt,
              }) => CourseFolderRowsCompanion.insert(
                id: id,
                courseId: courseId,
                parentId: parentId,
                name: name,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CourseFolderRowsTable, CourseFolderRow>(table),
                  $$CourseFolderRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({courseId = false, courseFileRowsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (courseFileRowsRefs) db.courseFileRows,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (courseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.courseId,
                            referencedTable: $$CourseFolderRowsTableReferences
                                ._courseIdTable(db),
                            referencedColumn: $$CourseFolderRowsTableReferences
                                ._courseIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (courseFileRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          CourseFolderRow,
                          $CourseFolderRowsTable,
                          CourseFileRow,
                          $CourseFileRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CourseFolderRowsTableReferences
                              ._courseFileRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CourseFolderRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).courseFileRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'folder_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CourseFolderRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CourseFolderRowsTable,
      CourseFolderRow,
      $$CourseFolderRowsTableFilterComposer,
      $$CourseFolderRowsTableOrderingComposer,
      $$CourseFolderRowsTableAnnotationComposer,
      $$CourseFolderRowsTableCreateCompanionBuilder,
      $$CourseFolderRowsTableUpdateCompanionBuilder,
      (CourseFolderRow, $$CourseFolderRowsTableReferences),
      CourseFolderRow,
      PrefetchHooks Function({bool courseId, bool courseFileRowsRefs})
    >;
typedef $$CourseFileRowsTableCreateCompanionBuilder =
    CourseFileRowsCompanion Function({
      Value<int> id,
      required int courseId,
      Value<int?> folderId,
      required String name,
      required String storedPath,
      required int sizeBytes,
      Value<String?> mimeType,
      required DateTime createdAt,
    });
typedef $$CourseFileRowsTableUpdateCompanionBuilder =
    CourseFileRowsCompanion Function({
      Value<int> id,
      Value<int> courseId,
      Value<int?> folderId,
      Value<String> name,
      Value<String> storedPath,
      Value<int> sizeBytes,
      Value<String?> mimeType,
      Value<DateTime> createdAt,
    });

final class $$CourseFileRowsTableReferences
    extends BaseReferences<_$AppDatabase, $CourseFileRowsTable, CourseFileRow> {
  $$CourseFileRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CourseRowsTable _courseIdTable(_$AppDatabase db) =>
      db.courseRows.createAlias('course_file_rows__course_id__course_rows__id');

  $$CourseRowsTableProcessedTableManager get courseId {
    final $_column = $_itemColumn<int>('course_id')!;

    final manager = $$CourseRowsTableTableManager(
      $_db,
      $_db.courseRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CourseFolderRowsTable _folderIdTable(_$AppDatabase db) => db
      .courseFolderRows
      .createAlias('course_file_rows__folder_id__course_folder_rows__id');

  $$CourseFolderRowsTableProcessedTableManager? get folderId {
    final $_column = $_itemColumn<int>('folder_id');
    if ($_column == null) return null;
    final manager = $$CourseFolderRowsTableTableManager(
      $_db,
      $_db.courseFolderRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_folderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CourseFileRowsTableFilterComposer
    extends Composer<_$AppDatabase, $CourseFileRowsTable> {
  $$CourseFileRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storedPath => $composableBuilder(
    column: $table.storedPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CourseRowsTableFilterComposer get courseId {
    final $$CourseRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableFilterComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CourseFolderRowsTableFilterComposer get folderId {
    final $$CourseFolderRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.courseFolderRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseFolderRowsTableFilterComposer(
            $db: $db,
            $table: $db.courseFolderRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseFileRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $CourseFileRowsTable> {
  $$CourseFileRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storedPath => $composableBuilder(
    column: $table.storedPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CourseRowsTableOrderingComposer get courseId {
    final $$CourseRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableOrderingComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CourseFolderRowsTableOrderingComposer get folderId {
    final $$CourseFolderRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.courseFolderRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseFolderRowsTableOrderingComposer(
            $db: $db,
            $table: $db.courseFolderRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseFileRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CourseFileRowsTable> {
  $$CourseFileRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get storedPath => $composableBuilder(
    column: $table.storedPath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CourseRowsTableAnnotationComposer get courseId {
    final $$CourseRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courseRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.courseRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CourseFolderRowsTableAnnotationComposer get folderId {
    final $$CourseFolderRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.courseFolderRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseFolderRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.courseFolderRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseFileRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CourseFileRowsTable,
          CourseFileRow,
          $$CourseFileRowsTableFilterComposer,
          $$CourseFileRowsTableOrderingComposer,
          $$CourseFileRowsTableAnnotationComposer,
          $$CourseFileRowsTableCreateCompanionBuilder,
          $$CourseFileRowsTableUpdateCompanionBuilder,
          (CourseFileRow, $$CourseFileRowsTableReferences),
          CourseFileRow,
          PrefetchHooks Function({bool courseId, bool folderId})
        > {
  $$CourseFileRowsTableTableManager(
    _$AppDatabase db,
    $CourseFileRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CourseFileRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CourseFileRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CourseFileRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> courseId = const Value.absent(),
                Value<int?> folderId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> storedPath = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => CourseFileRowsCompanion(
                id: id,
                courseId: courseId,
                folderId: folderId,
                name: name,
                storedPath: storedPath,
                sizeBytes: sizeBytes,
                mimeType: mimeType,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int courseId,
                Value<int?> folderId = const Value.absent(),
                required String name,
                required String storedPath,
                required int sizeBytes,
                Value<String?> mimeType = const Value.absent(),
                required DateTime createdAt,
              }) => CourseFileRowsCompanion.insert(
                id: id,
                courseId: courseId,
                folderId: folderId,
                name: name,
                storedPath: storedPath,
                sizeBytes: sizeBytes,
                mimeType: mimeType,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CourseFileRowsTable, CourseFileRow>(table),
                  $$CourseFileRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({courseId = false, folderId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (courseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.courseId,
                        referencedTable: $$CourseFileRowsTableReferences
                            ._courseIdTable(db),
                        referencedColumn: $$CourseFileRowsTableReferences
                            ._courseIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (folderId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.folderId,
                        referencedTable: $$CourseFileRowsTableReferences
                            ._folderIdTable(db),
                        referencedColumn: $$CourseFileRowsTableReferences
                            ._folderIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CourseFileRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CourseFileRowsTable,
      CourseFileRow,
      $$CourseFileRowsTableFilterComposer,
      $$CourseFileRowsTableOrderingComposer,
      $$CourseFileRowsTableAnnotationComposer,
      $$CourseFileRowsTableCreateCompanionBuilder,
      $$CourseFileRowsTableUpdateCompanionBuilder,
      (CourseFileRow, $$CourseFileRowsTableReferences),
      CourseFileRow,
      PrefetchHooks Function({bool courseId, bool folderId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SemesterRowsTableTableManager get semesterRows =>
      $$SemesterRowsTableTableManager(_db, _db.semesterRows);
  $$CourseRowsTableTableManager get courseRows =>
      $$CourseRowsTableTableManager(_db, _db.courseRows);
  $$GradingCategoryRowsTableTableManager get gradingCategoryRows =>
      $$GradingCategoryRowsTableTableManager(_db, _db.gradingCategoryRows);
  $$TaskRowsTableTableManager get taskRows =>
      $$TaskRowsTableTableManager(_db, _db.taskRows);
  $$ClassSlotRowsTableTableManager get classSlotRows =>
      $$ClassSlotRowsTableTableManager(_db, _db.classSlotRows);
  $$AttendanceRecordRowsTableTableManager get attendanceRecordRows =>
      $$AttendanceRecordRowsTableTableManager(_db, _db.attendanceRecordRows);
  $$CampusUpdateRowsTableTableManager get campusUpdateRows =>
      $$CampusUpdateRowsTableTableManager(_db, _db.campusUpdateRows);
  $$ExamRowsTableTableManager get examRows =>
      $$ExamRowsTableTableManager(_db, _db.examRows);
  $$ExamTopicRowsTableTableManager get examTopicRows =>
      $$ExamTopicRowsTableTableManager(_db, _db.examTopicRows);
  $$CourseFolderRowsTableTableManager get courseFolderRows =>
      $$CourseFolderRowsTableTableManager(_db, _db.courseFolderRows);
  $$CourseFileRowsTableTableManager get courseFileRows =>
      $$CourseFileRowsTableTableManager(_db, _db.courseFileRows);
}

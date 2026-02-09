// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TasksTable extends Tasks with TableInfo<$TasksTable, Task> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
      'color', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
      'icon', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetCountMeta =
      const VerificationMeta('targetCount');
  @override
  late final GeneratedColumn<int> targetCount = GeneratedColumn<int>(
      'target_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<int> type = GeneratedColumn<int>(
      'type', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _specificDateMeta =
      const VerificationMeta('specificDate');
  @override
  late final GeneratedColumn<DateTime> specificDate = GeneratedColumn<DateTime>(
      'specific_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, title, color, icon, targetCount, type, isArchived, specificDate];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tasks';
  @override
  VerificationContext validateIntegrity(Insertable<Task> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
          _iconMeta, icon.isAcceptableOrUnknown(data['icon']!, _iconMeta));
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('target_count')) {
      context.handle(
          _targetCountMeta,
          targetCount.isAcceptableOrUnknown(
              data['target_count']!, _targetCountMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    if (data.containsKey('specific_date')) {
      context.handle(
          _specificDateMeta,
          specificDate.isAcceptableOrUnknown(
              data['specific_date']!, _specificDateMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Task map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Task(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color'])!,
      icon: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon'])!,
      targetCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_count'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}type'])!,
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
      specificDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}specific_date']),
    );
  }

  @override
  $TasksTable createAlias(String alias) {
    return $TasksTable(attachedDatabase, alias);
  }
}

class Task extends DataClass implements Insertable<Task> {
  final int id;
  final String title;
  final int color;
  final String icon;
  final int targetCount;
  final int type;
  final bool isArchived;
  final DateTime? specificDate;
  const Task(
      {required this.id,
      required this.title,
      required this.color,
      required this.icon,
      required this.targetCount,
      required this.type,
      required this.isArchived,
      this.specificDate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['color'] = Variable<int>(color);
    map['icon'] = Variable<String>(icon);
    map['target_count'] = Variable<int>(targetCount);
    map['type'] = Variable<int>(type);
    map['is_archived'] = Variable<bool>(isArchived);
    if (!nullToAbsent || specificDate != null) {
      map['specific_date'] = Variable<DateTime>(specificDate);
    }
    return map;
  }

  TasksCompanion toCompanion(bool nullToAbsent) {
    return TasksCompanion(
      id: Value(id),
      title: Value(title),
      color: Value(color),
      icon: Value(icon),
      targetCount: Value(targetCount),
      type: Value(type),
      isArchived: Value(isArchived),
      specificDate: specificDate == null && nullToAbsent
          ? const Value.absent()
          : Value(specificDate),
    );
  }

  factory Task.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Task(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      color: serializer.fromJson<int>(json['color']),
      icon: serializer.fromJson<String>(json['icon']),
      targetCount: serializer.fromJson<int>(json['targetCount']),
      type: serializer.fromJson<int>(json['type']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      specificDate: serializer.fromJson<DateTime?>(json['specificDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'color': serializer.toJson<int>(color),
      'icon': serializer.toJson<String>(icon),
      'targetCount': serializer.toJson<int>(targetCount),
      'type': serializer.toJson<int>(type),
      'isArchived': serializer.toJson<bool>(isArchived),
      'specificDate': serializer.toJson<DateTime?>(specificDate),
    };
  }

  Task copyWith(
          {int? id,
          String? title,
          int? color,
          String? icon,
          int? targetCount,
          int? type,
          bool? isArchived,
          Value<DateTime?> specificDate = const Value.absent()}) =>
      Task(
        id: id ?? this.id,
        title: title ?? this.title,
        color: color ?? this.color,
        icon: icon ?? this.icon,
        targetCount: targetCount ?? this.targetCount,
        type: type ?? this.type,
        isArchived: isArchived ?? this.isArchived,
        specificDate:
            specificDate.present ? specificDate.value : this.specificDate,
      );
  Task copyWithCompanion(TasksCompanion data) {
    return Task(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      color: data.color.present ? data.color.value : this.color,
      icon: data.icon.present ? data.icon.value : this.icon,
      targetCount:
          data.targetCount.present ? data.targetCount.value : this.targetCount,
      type: data.type.present ? data.type.value : this.type,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
      specificDate: data.specificDate.present
          ? data.specificDate.value
          : this.specificDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Task(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('color: $color, ')
          ..write('icon: $icon, ')
          ..write('targetCount: $targetCount, ')
          ..write('type: $type, ')
          ..write('isArchived: $isArchived, ')
          ..write('specificDate: $specificDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, title, color, icon, targetCount, type, isArchived, specificDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Task &&
          other.id == this.id &&
          other.title == this.title &&
          other.color == this.color &&
          other.icon == this.icon &&
          other.targetCount == this.targetCount &&
          other.type == this.type &&
          other.isArchived == this.isArchived &&
          other.specificDate == this.specificDate);
}

class TasksCompanion extends UpdateCompanion<Task> {
  final Value<int> id;
  final Value<String> title;
  final Value<int> color;
  final Value<String> icon;
  final Value<int> targetCount;
  final Value<int> type;
  final Value<bool> isArchived;
  final Value<DateTime?> specificDate;
  const TasksCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.color = const Value.absent(),
    this.icon = const Value.absent(),
    this.targetCount = const Value.absent(),
    this.type = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.specificDate = const Value.absent(),
  });
  TasksCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required int color,
    required String icon,
    this.targetCount = const Value.absent(),
    this.type = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.specificDate = const Value.absent(),
  })  : title = Value(title),
        color = Value(color),
        icon = Value(icon);
  static Insertable<Task> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<int>? color,
    Expression<String>? icon,
    Expression<int>? targetCount,
    Expression<int>? type,
    Expression<bool>? isArchived,
    Expression<DateTime>? specificDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (color != null) 'color': color,
      if (icon != null) 'icon': icon,
      if (targetCount != null) 'target_count': targetCount,
      if (type != null) 'type': type,
      if (isArchived != null) 'is_archived': isArchived,
      if (specificDate != null) 'specific_date': specificDate,
    });
  }

  TasksCompanion copyWith(
      {Value<int>? id,
      Value<String>? title,
      Value<int>? color,
      Value<String>? icon,
      Value<int>? targetCount,
      Value<int>? type,
      Value<bool>? isArchived,
      Value<DateTime?>? specificDate}) {
    return TasksCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      targetCount: targetCount ?? this.targetCount,
      type: type ?? this.type,
      isArchived: isArchived ?? this.isArchived,
      specificDate: specificDate ?? this.specificDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (targetCount.present) {
      map['target_count'] = Variable<int>(targetCount.value);
    }
    if (type.present) {
      map['type'] = Variable<int>(type.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (specificDate.present) {
      map['specific_date'] = Variable<DateTime>(specificDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TasksCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('color: $color, ')
          ..write('icon: $icon, ')
          ..write('targetCount: $targetCount, ')
          ..write('type: $type, ')
          ..write('isArchived: $isArchived, ')
          ..write('specificDate: $specificDate')
          ..write(')'))
        .toString();
  }
}

class $TaskEntriesTable extends TaskEntries
    with TableInfo<$TaskEntriesTable, TaskEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaskEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<int> taskId = GeneratedColumn<int>(
      'task_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES tasks (id) ON DELETE CASCADE'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _countMeta = const VerificationMeta('count');
  @override
  late final GeneratedColumn<int> count = GeneratedColumn<int>(
      'count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _targetCountMeta =
      const VerificationMeta('targetCount');
  @override
  late final GeneratedColumn<int> targetCount = GeneratedColumn<int>(
      'target_count', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, taskId, date, value, count, targetCount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'task_entries';
  @override
  VerificationContext validateIntegrity(Insertable<TaskEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('task_id')) {
      context.handle(_taskIdMeta,
          taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta));
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    }
    if (data.containsKey('count')) {
      context.handle(
          _countMeta, count.isAcceptableOrUnknown(data['count']!, _countMeta));
    }
    if (data.containsKey('target_count')) {
      context.handle(
          _targetCountMeta,
          targetCount.isAcceptableOrUnknown(
              data['target_count']!, _targetCountMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TaskEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      taskId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}task_id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value']),
      count: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}count'])!,
      targetCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_count']),
    );
  }

  @override
  $TaskEntriesTable createAlias(String alias) {
    return $TaskEntriesTable(attachedDatabase, alias);
  }
}

class TaskEntry extends DataClass implements Insertable<TaskEntry> {
  final int id;
  final int taskId;
  final DateTime date;
  final String? value;
  final int count;
  final int? targetCount;
  const TaskEntry(
      {required this.id,
      required this.taskId,
      required this.date,
      this.value,
      required this.count,
      this.targetCount});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['task_id'] = Variable<int>(taskId);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || value != null) {
      map['value'] = Variable<String>(value);
    }
    map['count'] = Variable<int>(count);
    if (!nullToAbsent || targetCount != null) {
      map['target_count'] = Variable<int>(targetCount);
    }
    return map;
  }

  TaskEntriesCompanion toCompanion(bool nullToAbsent) {
    return TaskEntriesCompanion(
      id: Value(id),
      taskId: Value(taskId),
      date: Value(date),
      value:
          value == null && nullToAbsent ? const Value.absent() : Value(value),
      count: Value(count),
      targetCount: targetCount == null && nullToAbsent
          ? const Value.absent()
          : Value(targetCount),
    );
  }

  factory TaskEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskEntry(
      id: serializer.fromJson<int>(json['id']),
      taskId: serializer.fromJson<int>(json['taskId']),
      date: serializer.fromJson<DateTime>(json['date']),
      value: serializer.fromJson<String?>(json['value']),
      count: serializer.fromJson<int>(json['count']),
      targetCount: serializer.fromJson<int?>(json['targetCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'taskId': serializer.toJson<int>(taskId),
      'date': serializer.toJson<DateTime>(date),
      'value': serializer.toJson<String?>(value),
      'count': serializer.toJson<int>(count),
      'targetCount': serializer.toJson<int?>(targetCount),
    };
  }

  TaskEntry copyWith(
          {int? id,
          int? taskId,
          DateTime? date,
          Value<String?> value = const Value.absent(),
          int? count,
          Value<int?> targetCount = const Value.absent()}) =>
      TaskEntry(
        id: id ?? this.id,
        taskId: taskId ?? this.taskId,
        date: date ?? this.date,
        value: value.present ? value.value : this.value,
        count: count ?? this.count,
        targetCount: targetCount.present ? targetCount.value : this.targetCount,
      );
  TaskEntry copyWithCompanion(TaskEntriesCompanion data) {
    return TaskEntry(
      id: data.id.present ? data.id.value : this.id,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      date: data.date.present ? data.date.value : this.date,
      value: data.value.present ? data.value.value : this.value,
      count: data.count.present ? data.count.value : this.count,
      targetCount:
          data.targetCount.present ? data.targetCount.value : this.targetCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaskEntry(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('date: $date, ')
          ..write('value: $value, ')
          ..write('count: $count, ')
          ..write('targetCount: $targetCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, taskId, date, value, count, targetCount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskEntry &&
          other.id == this.id &&
          other.taskId == this.taskId &&
          other.date == this.date &&
          other.value == this.value &&
          other.count == this.count &&
          other.targetCount == this.targetCount);
}

class TaskEntriesCompanion extends UpdateCompanion<TaskEntry> {
  final Value<int> id;
  final Value<int> taskId;
  final Value<DateTime> date;
  final Value<String?> value;
  final Value<int> count;
  final Value<int?> targetCount;
  const TaskEntriesCompanion({
    this.id = const Value.absent(),
    this.taskId = const Value.absent(),
    this.date = const Value.absent(),
    this.value = const Value.absent(),
    this.count = const Value.absent(),
    this.targetCount = const Value.absent(),
  });
  TaskEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int taskId,
    required DateTime date,
    this.value = const Value.absent(),
    this.count = const Value.absent(),
    this.targetCount = const Value.absent(),
  })  : taskId = Value(taskId),
        date = Value(date);
  static Insertable<TaskEntry> custom({
    Expression<int>? id,
    Expression<int>? taskId,
    Expression<DateTime>? date,
    Expression<String>? value,
    Expression<int>? count,
    Expression<int>? targetCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskId != null) 'task_id': taskId,
      if (date != null) 'date': date,
      if (value != null) 'value': value,
      if (count != null) 'count': count,
      if (targetCount != null) 'target_count': targetCount,
    });
  }

  TaskEntriesCompanion copyWith(
      {Value<int>? id,
      Value<int>? taskId,
      Value<DateTime>? date,
      Value<String?>? value,
      Value<int>? count,
      Value<int?>? targetCount}) {
    return TaskEntriesCompanion(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      date: date ?? this.date,
      value: value ?? this.value,
      count: count ?? this.count,
      targetCount: targetCount ?? this.targetCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<int>(taskId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (count.present) {
      map['count'] = Variable<int>(count.value);
    }
    if (targetCount.present) {
      map['target_count'] = Variable<int>(targetCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaskEntriesCompanion(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('date: $date, ')
          ..write('value: $value, ')
          ..write('count: $count, ')
          ..write('targetCount: $targetCount')
          ..write(')'))
        .toString();
  }
}

class $TrackedParametersTable extends TrackedParameters
    with TableInfo<$TrackedParametersTable, TrackedParameter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrackedParametersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<int> type = GeneratedColumn<int>(
      'type', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
      'color', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name, type, color];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tracked_parameters';
  @override
  VerificationContext validateIntegrity(Insertable<TrackedParameter> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrackedParameter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrackedParameter(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}type'])!,
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color'])!,
    );
  }

  @override
  $TrackedParametersTable createAlias(String alias) {
    return $TrackedParametersTable(attachedDatabase, alias);
  }
}

class TrackedParameter extends DataClass
    implements Insertable<TrackedParameter> {
  final int id;
  final String name;
  final int type;
  final int color;
  const TrackedParameter(
      {required this.id,
      required this.name,
      required this.type,
      required this.color});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<int>(type);
    map['color'] = Variable<int>(color);
    return map;
  }

  TrackedParametersCompanion toCompanion(bool nullToAbsent) {
    return TrackedParametersCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      color: Value(color),
    );
  }

  factory TrackedParameter.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrackedParameter(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<int>(json['type']),
      color: serializer.fromJson<int>(json['color']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<int>(type),
      'color': serializer.toJson<int>(color),
    };
  }

  TrackedParameter copyWith({int? id, String? name, int? type, int? color}) =>
      TrackedParameter(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        color: color ?? this.color,
      );
  TrackedParameter copyWithCompanion(TrackedParametersCompanion data) {
    return TrackedParameter(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      color: data.color.present ? data.color.value : this.color,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrackedParameter(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('color: $color')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, type, color);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrackedParameter &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.color == this.color);
}

class TrackedParametersCompanion extends UpdateCompanion<TrackedParameter> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> type;
  final Value<int> color;
  const TrackedParametersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.color = const Value.absent(),
  });
  TrackedParametersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int type,
    required int color,
  })  : name = Value(name),
        type = Value(type),
        color = Value(color);
  static Insertable<TrackedParameter> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? type,
    Expression<int>? color,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (color != null) 'color': color,
    });
  }

  TrackedParametersCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<int>? type,
      Value<int>? color}) {
    return TrackedParametersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      color: color ?? this.color,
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
    if (type.present) {
      map['type'] = Variable<int>(type.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrackedParametersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('color: $color')
          ..write(')'))
        .toString();
  }
}

class $ParameterEntriesTable extends ParameterEntries
    with TableInfo<$ParameterEntriesTable, ParameterEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ParameterEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _parameterIdMeta =
      const VerificationMeta('parameterId');
  @override
  late final GeneratedColumn<int> parameterId = GeneratedColumn<int>(
      'parameter_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES tracked_parameters (id) ON DELETE CASCADE'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, parameterId, date, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'parameter_entries';
  @override
  VerificationContext validateIntegrity(Insertable<ParameterEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('parameter_id')) {
      context.handle(
          _parameterIdMeta,
          parameterId.isAcceptableOrUnknown(
              data['parameter_id']!, _parameterIdMeta));
    } else if (isInserting) {
      context.missing(_parameterIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ParameterEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ParameterEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      parameterId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}parameter_id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $ParameterEntriesTable createAlias(String alias) {
    return $ParameterEntriesTable(attachedDatabase, alias);
  }
}

class ParameterEntry extends DataClass implements Insertable<ParameterEntry> {
  final int id;
  final int parameterId;
  final DateTime date;
  final String value;
  const ParameterEntry(
      {required this.id,
      required this.parameterId,
      required this.date,
      required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['parameter_id'] = Variable<int>(parameterId);
    map['date'] = Variable<DateTime>(date);
    map['value'] = Variable<String>(value);
    return map;
  }

  ParameterEntriesCompanion toCompanion(bool nullToAbsent) {
    return ParameterEntriesCompanion(
      id: Value(id),
      parameterId: Value(parameterId),
      date: Value(date),
      value: Value(value),
    );
  }

  factory ParameterEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ParameterEntry(
      id: serializer.fromJson<int>(json['id']),
      parameterId: serializer.fromJson<int>(json['parameterId']),
      date: serializer.fromJson<DateTime>(json['date']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'parameterId': serializer.toJson<int>(parameterId),
      'date': serializer.toJson<DateTime>(date),
      'value': serializer.toJson<String>(value),
    };
  }

  ParameterEntry copyWith(
          {int? id, int? parameterId, DateTime? date, String? value}) =>
      ParameterEntry(
        id: id ?? this.id,
        parameterId: parameterId ?? this.parameterId,
        date: date ?? this.date,
        value: value ?? this.value,
      );
  ParameterEntry copyWithCompanion(ParameterEntriesCompanion data) {
    return ParameterEntry(
      id: data.id.present ? data.id.value : this.id,
      parameterId:
          data.parameterId.present ? data.parameterId.value : this.parameterId,
      date: data.date.present ? data.date.value : this.date,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ParameterEntry(')
          ..write('id: $id, ')
          ..write('parameterId: $parameterId, ')
          ..write('date: $date, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, parameterId, date, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ParameterEntry &&
          other.id == this.id &&
          other.parameterId == this.parameterId &&
          other.date == this.date &&
          other.value == this.value);
}

class ParameterEntriesCompanion extends UpdateCompanion<ParameterEntry> {
  final Value<int> id;
  final Value<int> parameterId;
  final Value<DateTime> date;
  final Value<String> value;
  const ParameterEntriesCompanion({
    this.id = const Value.absent(),
    this.parameterId = const Value.absent(),
    this.date = const Value.absent(),
    this.value = const Value.absent(),
  });
  ParameterEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int parameterId,
    required DateTime date,
    required String value,
  })  : parameterId = Value(parameterId),
        date = Value(date),
        value = Value(value);
  static Insertable<ParameterEntry> custom({
    Expression<int>? id,
    Expression<int>? parameterId,
    Expression<DateTime>? date,
    Expression<String>? value,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (parameterId != null) 'parameter_id': parameterId,
      if (date != null) 'date': date,
      if (value != null) 'value': value,
    });
  }

  ParameterEntriesCompanion copyWith(
      {Value<int>? id,
      Value<int>? parameterId,
      Value<DateTime>? date,
      Value<String>? value}) {
    return ParameterEntriesCompanion(
      id: id ?? this.id,
      parameterId: parameterId ?? this.parameterId,
      date: date ?? this.date,
      value: value ?? this.value,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (parameterId.present) {
      map['parameter_id'] = Variable<int>(parameterId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ParameterEntriesCompanion(')
          ..write('id: $id, ')
          ..write('parameterId: $parameterId, ')
          ..write('date: $date, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }
}

class $NutritionProductsTable extends NutritionProducts
    with TableInfo<$NutritionProductsTable, NutritionProduct> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NutritionProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _barcodeMeta =
      const VerificationMeta('barcode');
  @override
  late final GeneratedColumn<String> barcode = GeneratedColumn<String>(
      'barcode', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
      'brand', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _caloriesMeta =
      const VerificationMeta('calories');
  @override
  late final GeneratedColumn<double> calories = GeneratedColumn<double>(
      'calories', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _proteinsMeta =
      const VerificationMeta('proteins');
  @override
  late final GeneratedColumn<double> proteins = GeneratedColumn<double>(
      'proteins', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _carbsMeta = const VerificationMeta('carbs');
  @override
  late final GeneratedColumn<double> carbs = GeneratedColumn<double>(
      'carbs', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _fatsMeta = const VerificationMeta('fats');
  @override
  late final GeneratedColumn<double> fats = GeneratedColumn<double>(
      'fats', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _fiberMeta = const VerificationMeta('fiber');
  @override
  late final GeneratedColumn<double> fiber = GeneratedColumn<double>(
      'fiber', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _sodiumMeta = const VerificationMeta('sodium');
  @override
  late final GeneratedColumn<double> sodium = GeneratedColumn<double>(
      'sodium', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _sugarsMeta = const VerificationMeta('sugars');
  @override
  late final GeneratedColumn<double> sugars = GeneratedColumn<double>(
      'sugars', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _servingSizeMeta =
      const VerificationMeta('servingSize');
  @override
  late final GeneratedColumn<double> servingSize = GeneratedColumn<double>(
      'serving_size', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(100.0));
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
      'unit', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('g'));
  static const VerificationMeta _imageParamsMeta =
      const VerificationMeta('imageParams');
  @override
  late final GeneratedColumn<String> imageParams = GeneratedColumn<String>(
      'image_params', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastUpdatedMeta =
      const VerificationMeta('lastUpdated');
  @override
  late final GeneratedColumn<DateTime> lastUpdated = GeneratedColumn<DateTime>(
      'last_updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        barcode,
        name,
        brand,
        calories,
        proteins,
        carbs,
        fats,
        fiber,
        sodium,
        sugars,
        servingSize,
        unit,
        imageParams,
        lastUpdated
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nutrition_products';
  @override
  VerificationContext validateIntegrity(Insertable<NutritionProduct> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('barcode')) {
      context.handle(_barcodeMeta,
          barcode.isAcceptableOrUnknown(data['barcode']!, _barcodeMeta));
    } else if (isInserting) {
      context.missing(_barcodeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('brand')) {
      context.handle(
          _brandMeta, brand.isAcceptableOrUnknown(data['brand']!, _brandMeta));
    }
    if (data.containsKey('calories')) {
      context.handle(_caloriesMeta,
          calories.isAcceptableOrUnknown(data['calories']!, _caloriesMeta));
    } else if (isInserting) {
      context.missing(_caloriesMeta);
    }
    if (data.containsKey('proteins')) {
      context.handle(_proteinsMeta,
          proteins.isAcceptableOrUnknown(data['proteins']!, _proteinsMeta));
    } else if (isInserting) {
      context.missing(_proteinsMeta);
    }
    if (data.containsKey('carbs')) {
      context.handle(
          _carbsMeta, carbs.isAcceptableOrUnknown(data['carbs']!, _carbsMeta));
    } else if (isInserting) {
      context.missing(_carbsMeta);
    }
    if (data.containsKey('fats')) {
      context.handle(
          _fatsMeta, fats.isAcceptableOrUnknown(data['fats']!, _fatsMeta));
    } else if (isInserting) {
      context.missing(_fatsMeta);
    }
    if (data.containsKey('fiber')) {
      context.handle(
          _fiberMeta, fiber.isAcceptableOrUnknown(data['fiber']!, _fiberMeta));
    }
    if (data.containsKey('sodium')) {
      context.handle(_sodiumMeta,
          sodium.isAcceptableOrUnknown(data['sodium']!, _sodiumMeta));
    }
    if (data.containsKey('sugars')) {
      context.handle(_sugarsMeta,
          sugars.isAcceptableOrUnknown(data['sugars']!, _sugarsMeta));
    }
    if (data.containsKey('serving_size')) {
      context.handle(
          _servingSizeMeta,
          servingSize.isAcceptableOrUnknown(
              data['serving_size']!, _servingSizeMeta));
    }
    if (data.containsKey('unit')) {
      context.handle(
          _unitMeta, unit.isAcceptableOrUnknown(data['unit']!, _unitMeta));
    }
    if (data.containsKey('image_params')) {
      context.handle(
          _imageParamsMeta,
          imageParams.isAcceptableOrUnknown(
              data['image_params']!, _imageParamsMeta));
    }
    if (data.containsKey('last_updated')) {
      context.handle(
          _lastUpdatedMeta,
          lastUpdated.isAcceptableOrUnknown(
              data['last_updated']!, _lastUpdatedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {barcode};
  @override
  NutritionProduct map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NutritionProduct(
      barcode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}barcode'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      brand: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}brand']),
      calories: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}calories'])!,
      proteins: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}proteins'])!,
      carbs: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}carbs'])!,
      fats: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}fats'])!,
      fiber: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}fiber'])!,
      sodium: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}sodium'])!,
      sugars: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}sugars'])!,
      servingSize: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}serving_size'])!,
      unit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unit'])!,
      imageParams: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_params']),
      lastUpdated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_updated']),
    );
  }

  @override
  $NutritionProductsTable createAlias(String alias) {
    return $NutritionProductsTable(attachedDatabase, alias);
  }
}

class NutritionProduct extends DataClass
    implements Insertable<NutritionProduct> {
  final String barcode;
  final String name;
  final String? brand;
  final double calories;
  final double proteins;
  final double carbs;
  final double fats;
  final double fiber;
  final double sodium;
  final double sugars;
  final double servingSize;
  final String unit;
  final String? imageParams;
  final DateTime? lastUpdated;
  const NutritionProduct(
      {required this.barcode,
      required this.name,
      this.brand,
      required this.calories,
      required this.proteins,
      required this.carbs,
      required this.fats,
      required this.fiber,
      required this.sodium,
      required this.sugars,
      required this.servingSize,
      required this.unit,
      this.imageParams,
      this.lastUpdated});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['barcode'] = Variable<String>(barcode);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || brand != null) {
      map['brand'] = Variable<String>(brand);
    }
    map['calories'] = Variable<double>(calories);
    map['proteins'] = Variable<double>(proteins);
    map['carbs'] = Variable<double>(carbs);
    map['fats'] = Variable<double>(fats);
    map['fiber'] = Variable<double>(fiber);
    map['sodium'] = Variable<double>(sodium);
    map['sugars'] = Variable<double>(sugars);
    map['serving_size'] = Variable<double>(servingSize);
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || imageParams != null) {
      map['image_params'] = Variable<String>(imageParams);
    }
    if (!nullToAbsent || lastUpdated != null) {
      map['last_updated'] = Variable<DateTime>(lastUpdated);
    }
    return map;
  }

  NutritionProductsCompanion toCompanion(bool nullToAbsent) {
    return NutritionProductsCompanion(
      barcode: Value(barcode),
      name: Value(name),
      brand:
          brand == null && nullToAbsent ? const Value.absent() : Value(brand),
      calories: Value(calories),
      proteins: Value(proteins),
      carbs: Value(carbs),
      fats: Value(fats),
      fiber: Value(fiber),
      sodium: Value(sodium),
      sugars: Value(sugars),
      servingSize: Value(servingSize),
      unit: Value(unit),
      imageParams: imageParams == null && nullToAbsent
          ? const Value.absent()
          : Value(imageParams),
      lastUpdated: lastUpdated == null && nullToAbsent
          ? const Value.absent()
          : Value(lastUpdated),
    );
  }

  factory NutritionProduct.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NutritionProduct(
      barcode: serializer.fromJson<String>(json['barcode']),
      name: serializer.fromJson<String>(json['name']),
      brand: serializer.fromJson<String?>(json['brand']),
      calories: serializer.fromJson<double>(json['calories']),
      proteins: serializer.fromJson<double>(json['proteins']),
      carbs: serializer.fromJson<double>(json['carbs']),
      fats: serializer.fromJson<double>(json['fats']),
      fiber: serializer.fromJson<double>(json['fiber']),
      sodium: serializer.fromJson<double>(json['sodium']),
      sugars: serializer.fromJson<double>(json['sugars']),
      servingSize: serializer.fromJson<double>(json['servingSize']),
      unit: serializer.fromJson<String>(json['unit']),
      imageParams: serializer.fromJson<String?>(json['imageParams']),
      lastUpdated: serializer.fromJson<DateTime?>(json['lastUpdated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'barcode': serializer.toJson<String>(barcode),
      'name': serializer.toJson<String>(name),
      'brand': serializer.toJson<String?>(brand),
      'calories': serializer.toJson<double>(calories),
      'proteins': serializer.toJson<double>(proteins),
      'carbs': serializer.toJson<double>(carbs),
      'fats': serializer.toJson<double>(fats),
      'fiber': serializer.toJson<double>(fiber),
      'sodium': serializer.toJson<double>(sodium),
      'sugars': serializer.toJson<double>(sugars),
      'servingSize': serializer.toJson<double>(servingSize),
      'unit': serializer.toJson<String>(unit),
      'imageParams': serializer.toJson<String?>(imageParams),
      'lastUpdated': serializer.toJson<DateTime?>(lastUpdated),
    };
  }

  NutritionProduct copyWith(
          {String? barcode,
          String? name,
          Value<String?> brand = const Value.absent(),
          double? calories,
          double? proteins,
          double? carbs,
          double? fats,
          double? fiber,
          double? sodium,
          double? sugars,
          double? servingSize,
          String? unit,
          Value<String?> imageParams = const Value.absent(),
          Value<DateTime?> lastUpdated = const Value.absent()}) =>
      NutritionProduct(
        barcode: barcode ?? this.barcode,
        name: name ?? this.name,
        brand: brand.present ? brand.value : this.brand,
        calories: calories ?? this.calories,
        proteins: proteins ?? this.proteins,
        carbs: carbs ?? this.carbs,
        fats: fats ?? this.fats,
        fiber: fiber ?? this.fiber,
        sodium: sodium ?? this.sodium,
        sugars: sugars ?? this.sugars,
        servingSize: servingSize ?? this.servingSize,
        unit: unit ?? this.unit,
        imageParams: imageParams.present ? imageParams.value : this.imageParams,
        lastUpdated: lastUpdated.present ? lastUpdated.value : this.lastUpdated,
      );
  NutritionProduct copyWithCompanion(NutritionProductsCompanion data) {
    return NutritionProduct(
      barcode: data.barcode.present ? data.barcode.value : this.barcode,
      name: data.name.present ? data.name.value : this.name,
      brand: data.brand.present ? data.brand.value : this.brand,
      calories: data.calories.present ? data.calories.value : this.calories,
      proteins: data.proteins.present ? data.proteins.value : this.proteins,
      carbs: data.carbs.present ? data.carbs.value : this.carbs,
      fats: data.fats.present ? data.fats.value : this.fats,
      fiber: data.fiber.present ? data.fiber.value : this.fiber,
      sodium: data.sodium.present ? data.sodium.value : this.sodium,
      sugars: data.sugars.present ? data.sugars.value : this.sugars,
      servingSize:
          data.servingSize.present ? data.servingSize.value : this.servingSize,
      unit: data.unit.present ? data.unit.value : this.unit,
      imageParams:
          data.imageParams.present ? data.imageParams.value : this.imageParams,
      lastUpdated:
          data.lastUpdated.present ? data.lastUpdated.value : this.lastUpdated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NutritionProduct(')
          ..write('barcode: $barcode, ')
          ..write('name: $name, ')
          ..write('brand: $brand, ')
          ..write('calories: $calories, ')
          ..write('proteins: $proteins, ')
          ..write('carbs: $carbs, ')
          ..write('fats: $fats, ')
          ..write('fiber: $fiber, ')
          ..write('sodium: $sodium, ')
          ..write('sugars: $sugars, ')
          ..write('servingSize: $servingSize, ')
          ..write('unit: $unit, ')
          ..write('imageParams: $imageParams, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      barcode,
      name,
      brand,
      calories,
      proteins,
      carbs,
      fats,
      fiber,
      sodium,
      sugars,
      servingSize,
      unit,
      imageParams,
      lastUpdated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NutritionProduct &&
          other.barcode == this.barcode &&
          other.name == this.name &&
          other.brand == this.brand &&
          other.calories == this.calories &&
          other.proteins == this.proteins &&
          other.carbs == this.carbs &&
          other.fats == this.fats &&
          other.fiber == this.fiber &&
          other.sodium == this.sodium &&
          other.sugars == this.sugars &&
          other.servingSize == this.servingSize &&
          other.unit == this.unit &&
          other.imageParams == this.imageParams &&
          other.lastUpdated == this.lastUpdated);
}

class NutritionProductsCompanion extends UpdateCompanion<NutritionProduct> {
  final Value<String> barcode;
  final Value<String> name;
  final Value<String?> brand;
  final Value<double> calories;
  final Value<double> proteins;
  final Value<double> carbs;
  final Value<double> fats;
  final Value<double> fiber;
  final Value<double> sodium;
  final Value<double> sugars;
  final Value<double> servingSize;
  final Value<String> unit;
  final Value<String?> imageParams;
  final Value<DateTime?> lastUpdated;
  final Value<int> rowid;
  const NutritionProductsCompanion({
    this.barcode = const Value.absent(),
    this.name = const Value.absent(),
    this.brand = const Value.absent(),
    this.calories = const Value.absent(),
    this.proteins = const Value.absent(),
    this.carbs = const Value.absent(),
    this.fats = const Value.absent(),
    this.fiber = const Value.absent(),
    this.sodium = const Value.absent(),
    this.sugars = const Value.absent(),
    this.servingSize = const Value.absent(),
    this.unit = const Value.absent(),
    this.imageParams = const Value.absent(),
    this.lastUpdated = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NutritionProductsCompanion.insert({
    required String barcode,
    required String name,
    this.brand = const Value.absent(),
    required double calories,
    required double proteins,
    required double carbs,
    required double fats,
    this.fiber = const Value.absent(),
    this.sodium = const Value.absent(),
    this.sugars = const Value.absent(),
    this.servingSize = const Value.absent(),
    this.unit = const Value.absent(),
    this.imageParams = const Value.absent(),
    this.lastUpdated = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : barcode = Value(barcode),
        name = Value(name),
        calories = Value(calories),
        proteins = Value(proteins),
        carbs = Value(carbs),
        fats = Value(fats);
  static Insertable<NutritionProduct> custom({
    Expression<String>? barcode,
    Expression<String>? name,
    Expression<String>? brand,
    Expression<double>? calories,
    Expression<double>? proteins,
    Expression<double>? carbs,
    Expression<double>? fats,
    Expression<double>? fiber,
    Expression<double>? sodium,
    Expression<double>? sugars,
    Expression<double>? servingSize,
    Expression<String>? unit,
    Expression<String>? imageParams,
    Expression<DateTime>? lastUpdated,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (barcode != null) 'barcode': barcode,
      if (name != null) 'name': name,
      if (brand != null) 'brand': brand,
      if (calories != null) 'calories': calories,
      if (proteins != null) 'proteins': proteins,
      if (carbs != null) 'carbs': carbs,
      if (fats != null) 'fats': fats,
      if (fiber != null) 'fiber': fiber,
      if (sodium != null) 'sodium': sodium,
      if (sugars != null) 'sugars': sugars,
      if (servingSize != null) 'serving_size': servingSize,
      if (unit != null) 'unit': unit,
      if (imageParams != null) 'image_params': imageParams,
      if (lastUpdated != null) 'last_updated': lastUpdated,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NutritionProductsCompanion copyWith(
      {Value<String>? barcode,
      Value<String>? name,
      Value<String?>? brand,
      Value<double>? calories,
      Value<double>? proteins,
      Value<double>? carbs,
      Value<double>? fats,
      Value<double>? fiber,
      Value<double>? sodium,
      Value<double>? sugars,
      Value<double>? servingSize,
      Value<String>? unit,
      Value<String?>? imageParams,
      Value<DateTime?>? lastUpdated,
      Value<int>? rowid}) {
    return NutritionProductsCompanion(
      barcode: barcode ?? this.barcode,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      calories: calories ?? this.calories,
      proteins: proteins ?? this.proteins,
      carbs: carbs ?? this.carbs,
      fats: fats ?? this.fats,
      fiber: fiber ?? this.fiber,
      sodium: sodium ?? this.sodium,
      sugars: sugars ?? this.sugars,
      servingSize: servingSize ?? this.servingSize,
      unit: unit ?? this.unit,
      imageParams: imageParams ?? this.imageParams,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (barcode.present) {
      map['barcode'] = Variable<String>(barcode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (calories.present) {
      map['calories'] = Variable<double>(calories.value);
    }
    if (proteins.present) {
      map['proteins'] = Variable<double>(proteins.value);
    }
    if (carbs.present) {
      map['carbs'] = Variable<double>(carbs.value);
    }
    if (fats.present) {
      map['fats'] = Variable<double>(fats.value);
    }
    if (fiber.present) {
      map['fiber'] = Variable<double>(fiber.value);
    }
    if (sodium.present) {
      map['sodium'] = Variable<double>(sodium.value);
    }
    if (sugars.present) {
      map['sugars'] = Variable<double>(sugars.value);
    }
    if (servingSize.present) {
      map['serving_size'] = Variable<double>(servingSize.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (imageParams.present) {
      map['image_params'] = Variable<String>(imageParams.value);
    }
    if (lastUpdated.present) {
      map['last_updated'] = Variable<DateTime>(lastUpdated.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NutritionProductsCompanion(')
          ..write('barcode: $barcode, ')
          ..write('name: $name, ')
          ..write('brand: $brand, ')
          ..write('calories: $calories, ')
          ..write('proteins: $proteins, ')
          ..write('carbs: $carbs, ')
          ..write('fats: $fats, ')
          ..write('fiber: $fiber, ')
          ..write('sodium: $sodium, ')
          ..write('sugars: $sugars, ')
          ..write('servingSize: $servingSize, ')
          ..write('unit: $unit, ')
          ..write('imageParams: $imageParams, ')
          ..write('lastUpdated: $lastUpdated, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NutritionRecipesTable extends NutritionRecipes
    with TableInfo<$NutritionRecipesTable, NutritionRecipe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NutritionRecipesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalRawWeightMeta =
      const VerificationMeta('totalRawWeight');
  @override
  late final GeneratedColumn<double> totalRawWeight = GeneratedColumn<double>(
      'total_raw_weight', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _finalCookedWeightMeta =
      const VerificationMeta('finalCookedWeight');
  @override
  late final GeneratedColumn<double> finalCookedWeight =
      GeneratedColumn<double>('final_cooked_weight', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, totalRawWeight, finalCookedWeight, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nutrition_recipes';
  @override
  VerificationContext validateIntegrity(Insertable<NutritionRecipe> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('total_raw_weight')) {
      context.handle(
          _totalRawWeightMeta,
          totalRawWeight.isAcceptableOrUnknown(
              data['total_raw_weight']!, _totalRawWeightMeta));
    } else if (isInserting) {
      context.missing(_totalRawWeightMeta);
    }
    if (data.containsKey('final_cooked_weight')) {
      context.handle(
          _finalCookedWeightMeta,
          finalCookedWeight.isAcceptableOrUnknown(
              data['final_cooked_weight']!, _finalCookedWeightMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NutritionRecipe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NutritionRecipe(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      totalRawWeight: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}total_raw_weight'])!,
      finalCookedWeight: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}final_cooked_weight']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $NutritionRecipesTable createAlias(String alias) {
    return $NutritionRecipesTable(attachedDatabase, alias);
  }
}

class NutritionRecipe extends DataClass implements Insertable<NutritionRecipe> {
  final int id;
  final String name;
  final double totalRawWeight;
  final double? finalCookedWeight;
  final DateTime createdAt;
  const NutritionRecipe(
      {required this.id,
      required this.name,
      required this.totalRawWeight,
      this.finalCookedWeight,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['total_raw_weight'] = Variable<double>(totalRawWeight);
    if (!nullToAbsent || finalCookedWeight != null) {
      map['final_cooked_weight'] = Variable<double>(finalCookedWeight);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  NutritionRecipesCompanion toCompanion(bool nullToAbsent) {
    return NutritionRecipesCompanion(
      id: Value(id),
      name: Value(name),
      totalRawWeight: Value(totalRawWeight),
      finalCookedWeight: finalCookedWeight == null && nullToAbsent
          ? const Value.absent()
          : Value(finalCookedWeight),
      createdAt: Value(createdAt),
    );
  }

  factory NutritionRecipe.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NutritionRecipe(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      totalRawWeight: serializer.fromJson<double>(json['totalRawWeight']),
      finalCookedWeight:
          serializer.fromJson<double?>(json['finalCookedWeight']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'totalRawWeight': serializer.toJson<double>(totalRawWeight),
      'finalCookedWeight': serializer.toJson<double?>(finalCookedWeight),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  NutritionRecipe copyWith(
          {int? id,
          String? name,
          double? totalRawWeight,
          Value<double?> finalCookedWeight = const Value.absent(),
          DateTime? createdAt}) =>
      NutritionRecipe(
        id: id ?? this.id,
        name: name ?? this.name,
        totalRawWeight: totalRawWeight ?? this.totalRawWeight,
        finalCookedWeight: finalCookedWeight.present
            ? finalCookedWeight.value
            : this.finalCookedWeight,
        createdAt: createdAt ?? this.createdAt,
      );
  NutritionRecipe copyWithCompanion(NutritionRecipesCompanion data) {
    return NutritionRecipe(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      totalRawWeight: data.totalRawWeight.present
          ? data.totalRawWeight.value
          : this.totalRawWeight,
      finalCookedWeight: data.finalCookedWeight.present
          ? data.finalCookedWeight.value
          : this.finalCookedWeight,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NutritionRecipe(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('totalRawWeight: $totalRawWeight, ')
          ..write('finalCookedWeight: $finalCookedWeight, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, totalRawWeight, finalCookedWeight, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NutritionRecipe &&
          other.id == this.id &&
          other.name == this.name &&
          other.totalRawWeight == this.totalRawWeight &&
          other.finalCookedWeight == this.finalCookedWeight &&
          other.createdAt == this.createdAt);
}

class NutritionRecipesCompanion extends UpdateCompanion<NutritionRecipe> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> totalRawWeight;
  final Value<double?> finalCookedWeight;
  final Value<DateTime> createdAt;
  const NutritionRecipesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.totalRawWeight = const Value.absent(),
    this.finalCookedWeight = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  NutritionRecipesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double totalRawWeight,
    this.finalCookedWeight = const Value.absent(),
    required DateTime createdAt,
  })  : name = Value(name),
        totalRawWeight = Value(totalRawWeight),
        createdAt = Value(createdAt);
  static Insertable<NutritionRecipe> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? totalRawWeight,
    Expression<double>? finalCookedWeight,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (totalRawWeight != null) 'total_raw_weight': totalRawWeight,
      if (finalCookedWeight != null) 'final_cooked_weight': finalCookedWeight,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  NutritionRecipesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<double>? totalRawWeight,
      Value<double?>? finalCookedWeight,
      Value<DateTime>? createdAt}) {
    return NutritionRecipesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      totalRawWeight: totalRawWeight ?? this.totalRawWeight,
      finalCookedWeight: finalCookedWeight ?? this.finalCookedWeight,
      createdAt: createdAt ?? this.createdAt,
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
    if (totalRawWeight.present) {
      map['total_raw_weight'] = Variable<double>(totalRawWeight.value);
    }
    if (finalCookedWeight.present) {
      map['final_cooked_weight'] = Variable<double>(finalCookedWeight.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NutritionRecipesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('totalRawWeight: $totalRawWeight, ')
          ..write('finalCookedWeight: $finalCookedWeight, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $NutritionRecipeIngredientsTable extends NutritionRecipeIngredients
    with
        TableInfo<$NutritionRecipeIngredientsTable, NutritionRecipeIngredient> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NutritionRecipeIngredientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _recipeIdMeta =
      const VerificationMeta('recipeId');
  @override
  late final GeneratedColumn<int> recipeId = GeneratedColumn<int>(
      'recipe_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES nutrition_recipes (id) ON DELETE CASCADE'));
  static const VerificationMeta _productBarcodeMeta =
      const VerificationMeta('productBarcode');
  @override
  late final GeneratedColumn<String> productBarcode = GeneratedColumn<String>(
      'product_barcode', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES nutrition_products (barcode)'));
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, recipeId, productBarcode, amount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nutrition_recipe_ingredients';
  @override
  VerificationContext validateIntegrity(
      Insertable<NutritionRecipeIngredient> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recipe_id')) {
      context.handle(_recipeIdMeta,
          recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta));
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('product_barcode')) {
      context.handle(
          _productBarcodeMeta,
          productBarcode.isAcceptableOrUnknown(
              data['product_barcode']!, _productBarcodeMeta));
    } else if (isInserting) {
      context.missing(_productBarcodeMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NutritionRecipeIngredient map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NutritionRecipeIngredient(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      recipeId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}recipe_id'])!,
      productBarcode: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}product_barcode'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
    );
  }

  @override
  $NutritionRecipeIngredientsTable createAlias(String alias) {
    return $NutritionRecipeIngredientsTable(attachedDatabase, alias);
  }
}

class NutritionRecipeIngredient extends DataClass
    implements Insertable<NutritionRecipeIngredient> {
  final int id;
  final int recipeId;
  final String productBarcode;
  final double amount;
  const NutritionRecipeIngredient(
      {required this.id,
      required this.recipeId,
      required this.productBarcode,
      required this.amount});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recipe_id'] = Variable<int>(recipeId);
    map['product_barcode'] = Variable<String>(productBarcode);
    map['amount'] = Variable<double>(amount);
    return map;
  }

  NutritionRecipeIngredientsCompanion toCompanion(bool nullToAbsent) {
    return NutritionRecipeIngredientsCompanion(
      id: Value(id),
      recipeId: Value(recipeId),
      productBarcode: Value(productBarcode),
      amount: Value(amount),
    );
  }

  factory NutritionRecipeIngredient.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NutritionRecipeIngredient(
      id: serializer.fromJson<int>(json['id']),
      recipeId: serializer.fromJson<int>(json['recipeId']),
      productBarcode: serializer.fromJson<String>(json['productBarcode']),
      amount: serializer.fromJson<double>(json['amount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recipeId': serializer.toJson<int>(recipeId),
      'productBarcode': serializer.toJson<String>(productBarcode),
      'amount': serializer.toJson<double>(amount),
    };
  }

  NutritionRecipeIngredient copyWith(
          {int? id, int? recipeId, String? productBarcode, double? amount}) =>
      NutritionRecipeIngredient(
        id: id ?? this.id,
        recipeId: recipeId ?? this.recipeId,
        productBarcode: productBarcode ?? this.productBarcode,
        amount: amount ?? this.amount,
      );
  NutritionRecipeIngredient copyWithCompanion(
      NutritionRecipeIngredientsCompanion data) {
    return NutritionRecipeIngredient(
      id: data.id.present ? data.id.value : this.id,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      productBarcode: data.productBarcode.present
          ? data.productBarcode.value
          : this.productBarcode,
      amount: data.amount.present ? data.amount.value : this.amount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NutritionRecipeIngredient(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('productBarcode: $productBarcode, ')
          ..write('amount: $amount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, recipeId, productBarcode, amount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NutritionRecipeIngredient &&
          other.id == this.id &&
          other.recipeId == this.recipeId &&
          other.productBarcode == this.productBarcode &&
          other.amount == this.amount);
}

class NutritionRecipeIngredientsCompanion
    extends UpdateCompanion<NutritionRecipeIngredient> {
  final Value<int> id;
  final Value<int> recipeId;
  final Value<String> productBarcode;
  final Value<double> amount;
  const NutritionRecipeIngredientsCompanion({
    this.id = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.productBarcode = const Value.absent(),
    this.amount = const Value.absent(),
  });
  NutritionRecipeIngredientsCompanion.insert({
    this.id = const Value.absent(),
    required int recipeId,
    required String productBarcode,
    required double amount,
  })  : recipeId = Value(recipeId),
        productBarcode = Value(productBarcode),
        amount = Value(amount);
  static Insertable<NutritionRecipeIngredient> custom({
    Expression<int>? id,
    Expression<int>? recipeId,
    Expression<String>? productBarcode,
    Expression<double>? amount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipeId != null) 'recipe_id': recipeId,
      if (productBarcode != null) 'product_barcode': productBarcode,
      if (amount != null) 'amount': amount,
    });
  }

  NutritionRecipeIngredientsCompanion copyWith(
      {Value<int>? id,
      Value<int>? recipeId,
      Value<String>? productBarcode,
      Value<double>? amount}) {
    return NutritionRecipeIngredientsCompanion(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      productBarcode: productBarcode ?? this.productBarcode,
      amount: amount ?? this.amount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<int>(recipeId.value);
    }
    if (productBarcode.present) {
      map['product_barcode'] = Variable<String>(productBarcode.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NutritionRecipeIngredientsCompanion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('productBarcode: $productBarcode, ')
          ..write('amount: $amount')
          ..write(')'))
        .toString();
  }
}

class $NutritionLogsTable extends NutritionLogs
    with TableInfo<$NutritionLogsTable, NutritionLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NutritionLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _productBarcodeMeta =
      const VerificationMeta('productBarcode');
  @override
  late final GeneratedColumn<String> productBarcode = GeneratedColumn<String>(
      'product_barcode', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES nutrition_products (barcode)'));
  static const VerificationMeta _recipeIdMeta =
      const VerificationMeta('recipeId');
  @override
  late final GeneratedColumn<int> recipeId = GeneratedColumn<int>(
      'recipe_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES nutrition_recipes (id) ON DELETE CASCADE'));
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _mealTypeMeta =
      const VerificationMeta('mealType');
  @override
  late final GeneratedColumn<int> mealType = GeneratedColumn<int>(
      'meal_type', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, date, productBarcode, recipeId, amount, mealType];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nutrition_logs';
  @override
  VerificationContext validateIntegrity(Insertable<NutritionLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('product_barcode')) {
      context.handle(
          _productBarcodeMeta,
          productBarcode.isAcceptableOrUnknown(
              data['product_barcode']!, _productBarcodeMeta));
    }
    if (data.containsKey('recipe_id')) {
      context.handle(_recipeIdMeta,
          recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta));
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('meal_type')) {
      context.handle(_mealTypeMeta,
          mealType.isAcceptableOrUnknown(data['meal_type']!, _mealTypeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NutritionLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NutritionLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      productBarcode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_barcode']),
      recipeId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}recipe_id']),
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      mealType: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}meal_type'])!,
    );
  }

  @override
  $NutritionLogsTable createAlias(String alias) {
    return $NutritionLogsTable(attachedDatabase, alias);
  }
}

class NutritionLog extends DataClass implements Insertable<NutritionLog> {
  final int id;
  final DateTime date;
  final String? productBarcode;
  final int? recipeId;
  final double amount;
  final int mealType;
  const NutritionLog(
      {required this.id,
      required this.date,
      this.productBarcode,
      this.recipeId,
      required this.amount,
      required this.mealType});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || productBarcode != null) {
      map['product_barcode'] = Variable<String>(productBarcode);
    }
    if (!nullToAbsent || recipeId != null) {
      map['recipe_id'] = Variable<int>(recipeId);
    }
    map['amount'] = Variable<double>(amount);
    map['meal_type'] = Variable<int>(mealType);
    return map;
  }

  NutritionLogsCompanion toCompanion(bool nullToAbsent) {
    return NutritionLogsCompanion(
      id: Value(id),
      date: Value(date),
      productBarcode: productBarcode == null && nullToAbsent
          ? const Value.absent()
          : Value(productBarcode),
      recipeId: recipeId == null && nullToAbsent
          ? const Value.absent()
          : Value(recipeId),
      amount: Value(amount),
      mealType: Value(mealType),
    );
  }

  factory NutritionLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NutritionLog(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      productBarcode: serializer.fromJson<String?>(json['productBarcode']),
      recipeId: serializer.fromJson<int?>(json['recipeId']),
      amount: serializer.fromJson<double>(json['amount']),
      mealType: serializer.fromJson<int>(json['mealType']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'productBarcode': serializer.toJson<String?>(productBarcode),
      'recipeId': serializer.toJson<int?>(recipeId),
      'amount': serializer.toJson<double>(amount),
      'mealType': serializer.toJson<int>(mealType),
    };
  }

  NutritionLog copyWith(
          {int? id,
          DateTime? date,
          Value<String?> productBarcode = const Value.absent(),
          Value<int?> recipeId = const Value.absent(),
          double? amount,
          int? mealType}) =>
      NutritionLog(
        id: id ?? this.id,
        date: date ?? this.date,
        productBarcode:
            productBarcode.present ? productBarcode.value : this.productBarcode,
        recipeId: recipeId.present ? recipeId.value : this.recipeId,
        amount: amount ?? this.amount,
        mealType: mealType ?? this.mealType,
      );
  NutritionLog copyWithCompanion(NutritionLogsCompanion data) {
    return NutritionLog(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      productBarcode: data.productBarcode.present
          ? data.productBarcode.value
          : this.productBarcode,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      amount: data.amount.present ? data.amount.value : this.amount,
      mealType: data.mealType.present ? data.mealType.value : this.mealType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NutritionLog(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('productBarcode: $productBarcode, ')
          ..write('recipeId: $recipeId, ')
          ..write('amount: $amount, ')
          ..write('mealType: $mealType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, date, productBarcode, recipeId, amount, mealType);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NutritionLog &&
          other.id == this.id &&
          other.date == this.date &&
          other.productBarcode == this.productBarcode &&
          other.recipeId == this.recipeId &&
          other.amount == this.amount &&
          other.mealType == this.mealType);
}

class NutritionLogsCompanion extends UpdateCompanion<NutritionLog> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<String?> productBarcode;
  final Value<int?> recipeId;
  final Value<double> amount;
  final Value<int> mealType;
  const NutritionLogsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.productBarcode = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.amount = const Value.absent(),
    this.mealType = const Value.absent(),
  });
  NutritionLogsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    this.productBarcode = const Value.absent(),
    this.recipeId = const Value.absent(),
    required double amount,
    this.mealType = const Value.absent(),
  })  : date = Value(date),
        amount = Value(amount);
  static Insertable<NutritionLog> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<String>? productBarcode,
    Expression<int>? recipeId,
    Expression<double>? amount,
    Expression<int>? mealType,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (productBarcode != null) 'product_barcode': productBarcode,
      if (recipeId != null) 'recipe_id': recipeId,
      if (amount != null) 'amount': amount,
      if (mealType != null) 'meal_type': mealType,
    });
  }

  NutritionLogsCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? date,
      Value<String?>? productBarcode,
      Value<int?>? recipeId,
      Value<double>? amount,
      Value<int>? mealType}) {
    return NutritionLogsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      productBarcode: productBarcode ?? this.productBarcode,
      recipeId: recipeId ?? this.recipeId,
      amount: amount ?? this.amount,
      mealType: mealType ?? this.mealType,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (productBarcode.present) {
      map['product_barcode'] = Variable<String>(productBarcode.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<int>(recipeId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (mealType.present) {
      map['meal_type'] = Variable<int>(mealType.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NutritionLogsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('productBarcode: $productBarcode, ')
          ..write('recipeId: $recipeId, ')
          ..write('amount: $amount, ')
          ..write('mealType: $mealType')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TasksTable tasks = $TasksTable(this);
  late final $TaskEntriesTable taskEntries = $TaskEntriesTable(this);
  late final $TrackedParametersTable trackedParameters =
      $TrackedParametersTable(this);
  late final $ParameterEntriesTable parameterEntries =
      $ParameterEntriesTable(this);
  late final $NutritionProductsTable nutritionProducts =
      $NutritionProductsTable(this);
  late final $NutritionRecipesTable nutritionRecipes =
      $NutritionRecipesTable(this);
  late final $NutritionRecipeIngredientsTable nutritionRecipeIngredients =
      $NutritionRecipeIngredientsTable(this);
  late final $NutritionLogsTable nutritionLogs = $NutritionLogsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        tasks,
        taskEntries,
        trackedParameters,
        parameterEntries,
        nutritionProducts,
        nutritionRecipes,
        nutritionRecipeIngredients,
        nutritionLogs
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('tasks',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('task_entries', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('tracked_parameters',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('parameter_entries', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('nutrition_recipes',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('nutrition_recipe_ingredients',
                  kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('nutrition_recipes',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('nutrition_logs', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$TasksTableCreateCompanionBuilder = TasksCompanion Function({
  Value<int> id,
  required String title,
  required int color,
  required String icon,
  Value<int> targetCount,
  Value<int> type,
  Value<bool> isArchived,
  Value<DateTime?> specificDate,
});
typedef $$TasksTableUpdateCompanionBuilder = TasksCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<int> color,
  Value<String> icon,
  Value<int> targetCount,
  Value<int> type,
  Value<bool> isArchived,
  Value<DateTime?> specificDate,
});

final class $$TasksTableReferences
    extends BaseReferences<_$AppDatabase, $TasksTable, Task> {
  $$TasksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TaskEntriesTable, List<TaskEntry>>
      _taskEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.taskEntries,
          aliasName: $_aliasNameGenerator(db.tasks.id, db.taskEntries.taskId));

  $$TaskEntriesTableProcessedTableManager get taskEntriesRefs {
    final manager = $$TaskEntriesTableTableManager($_db, $_db.taskEntries)
        .filter((f) => f.taskId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_taskEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$TasksTableFilterComposer extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetCount => $composableBuilder(
      column: $table.targetCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get specificDate => $composableBuilder(
      column: $table.specificDate, builder: (column) => ColumnFilters(column));

  Expression<bool> taskEntriesRefs(
      Expression<bool> Function($$TaskEntriesTableFilterComposer f) f) {
    final $$TaskEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.taskEntries,
        getReferencedColumn: (t) => t.taskId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TaskEntriesTableFilterComposer(
              $db: $db,
              $table: $db.taskEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$TasksTableOrderingComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetCount => $composableBuilder(
      column: $table.targetCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get specificDate => $composableBuilder(
      column: $table.specificDate,
      builder: (column) => ColumnOrderings(column));
}

class $$TasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableAnnotationComposer({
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

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get targetCount => $composableBuilder(
      column: $table.targetCount, builder: (column) => column);

  GeneratedColumn<int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);

  GeneratedColumn<DateTime> get specificDate => $composableBuilder(
      column: $table.specificDate, builder: (column) => column);

  Expression<T> taskEntriesRefs<T extends Object>(
      Expression<T> Function($$TaskEntriesTableAnnotationComposer a) f) {
    final $$TaskEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.taskEntries,
        getReferencedColumn: (t) => t.taskId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TaskEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.taskEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$TasksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TasksTable,
    Task,
    $$TasksTableFilterComposer,
    $$TasksTableOrderingComposer,
    $$TasksTableAnnotationComposer,
    $$TasksTableCreateCompanionBuilder,
    $$TasksTableUpdateCompanionBuilder,
    (Task, $$TasksTableReferences),
    Task,
    PrefetchHooks Function({bool taskEntriesRefs})> {
  $$TasksTableTableManager(_$AppDatabase db, $TasksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<int> color = const Value.absent(),
            Value<String> icon = const Value.absent(),
            Value<int> targetCount = const Value.absent(),
            Value<int> type = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<DateTime?> specificDate = const Value.absent(),
          }) =>
              TasksCompanion(
            id: id,
            title: title,
            color: color,
            icon: icon,
            targetCount: targetCount,
            type: type,
            isArchived: isArchived,
            specificDate: specificDate,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String title,
            required int color,
            required String icon,
            Value<int> targetCount = const Value.absent(),
            Value<int> type = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<DateTime?> specificDate = const Value.absent(),
          }) =>
              TasksCompanion.insert(
            id: id,
            title: title,
            color: color,
            icon: icon,
            targetCount: targetCount,
            type: type,
            isArchived: isArchived,
            specificDate: specificDate,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$TasksTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({taskEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (taskEntriesRefs) db.taskEntries],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (taskEntriesRefs)
                    await $_getPrefetchedData<Task, $TasksTable, TaskEntry>(
                        currentTable: table,
                        referencedTable:
                            $$TasksTableReferences._taskEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$TasksTableReferences(db, table, p0)
                                .taskEntriesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.taskId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$TasksTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TasksTable,
    Task,
    $$TasksTableFilterComposer,
    $$TasksTableOrderingComposer,
    $$TasksTableAnnotationComposer,
    $$TasksTableCreateCompanionBuilder,
    $$TasksTableUpdateCompanionBuilder,
    (Task, $$TasksTableReferences),
    Task,
    PrefetchHooks Function({bool taskEntriesRefs})>;
typedef $$TaskEntriesTableCreateCompanionBuilder = TaskEntriesCompanion
    Function({
  Value<int> id,
  required int taskId,
  required DateTime date,
  Value<String?> value,
  Value<int> count,
  Value<int?> targetCount,
});
typedef $$TaskEntriesTableUpdateCompanionBuilder = TaskEntriesCompanion
    Function({
  Value<int> id,
  Value<int> taskId,
  Value<DateTime> date,
  Value<String?> value,
  Value<int> count,
  Value<int?> targetCount,
});

final class $$TaskEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $TaskEntriesTable, TaskEntry> {
  $$TaskEntriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TasksTable _taskIdTable(_$AppDatabase db) => db.tasks
      .createAlias($_aliasNameGenerator(db.taskEntries.taskId, db.tasks.id));

  $$TasksTableProcessedTableManager get taskId {
    final $_column = $_itemColumn<int>('task_id')!;

    final manager = $$TasksTableTableManager($_db, $_db.tasks)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_taskIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TaskEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $TaskEntriesTable> {
  $$TaskEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get count => $composableBuilder(
      column: $table.count, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetCount => $composableBuilder(
      column: $table.targetCount, builder: (column) => ColumnFilters(column));

  $$TasksTableFilterComposer get taskId {
    final $$TasksTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.taskId,
        referencedTable: $db.tasks,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TasksTableFilterComposer(
              $db: $db,
              $table: $db.tasks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TaskEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $TaskEntriesTable> {
  $$TaskEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get count => $composableBuilder(
      column: $table.count, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetCount => $composableBuilder(
      column: $table.targetCount, builder: (column) => ColumnOrderings(column));

  $$TasksTableOrderingComposer get taskId {
    final $$TasksTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.taskId,
        referencedTable: $db.tasks,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TasksTableOrderingComposer(
              $db: $db,
              $table: $db.tasks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TaskEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaskEntriesTable> {
  $$TaskEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<int> get count =>
      $composableBuilder(column: $table.count, builder: (column) => column);

  GeneratedColumn<int> get targetCount => $composableBuilder(
      column: $table.targetCount, builder: (column) => column);

  $$TasksTableAnnotationComposer get taskId {
    final $$TasksTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.taskId,
        referencedTable: $db.tasks,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TasksTableAnnotationComposer(
              $db: $db,
              $table: $db.tasks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TaskEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TaskEntriesTable,
    TaskEntry,
    $$TaskEntriesTableFilterComposer,
    $$TaskEntriesTableOrderingComposer,
    $$TaskEntriesTableAnnotationComposer,
    $$TaskEntriesTableCreateCompanionBuilder,
    $$TaskEntriesTableUpdateCompanionBuilder,
    (TaskEntry, $$TaskEntriesTableReferences),
    TaskEntry,
    PrefetchHooks Function({bool taskId})> {
  $$TaskEntriesTableTableManager(_$AppDatabase db, $TaskEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaskEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaskEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaskEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> taskId = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String?> value = const Value.absent(),
            Value<int> count = const Value.absent(),
            Value<int?> targetCount = const Value.absent(),
          }) =>
              TaskEntriesCompanion(
            id: id,
            taskId: taskId,
            date: date,
            value: value,
            count: count,
            targetCount: targetCount,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int taskId,
            required DateTime date,
            Value<String?> value = const Value.absent(),
            Value<int> count = const Value.absent(),
            Value<int?> targetCount = const Value.absent(),
          }) =>
              TaskEntriesCompanion.insert(
            id: id,
            taskId: taskId,
            date: date,
            value: value,
            count: count,
            targetCount: targetCount,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$TaskEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({taskId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (taskId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.taskId,
                    referencedTable:
                        $$TaskEntriesTableReferences._taskIdTable(db),
                    referencedColumn:
                        $$TaskEntriesTableReferences._taskIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TaskEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TaskEntriesTable,
    TaskEntry,
    $$TaskEntriesTableFilterComposer,
    $$TaskEntriesTableOrderingComposer,
    $$TaskEntriesTableAnnotationComposer,
    $$TaskEntriesTableCreateCompanionBuilder,
    $$TaskEntriesTableUpdateCompanionBuilder,
    (TaskEntry, $$TaskEntriesTableReferences),
    TaskEntry,
    PrefetchHooks Function({bool taskId})>;
typedef $$TrackedParametersTableCreateCompanionBuilder
    = TrackedParametersCompanion Function({
  Value<int> id,
  required String name,
  required int type,
  required int color,
});
typedef $$TrackedParametersTableUpdateCompanionBuilder
    = TrackedParametersCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int> type,
  Value<int> color,
});

final class $$TrackedParametersTableReferences extends BaseReferences<
    _$AppDatabase, $TrackedParametersTable, TrackedParameter> {
  $$TrackedParametersTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ParameterEntriesTable, List<ParameterEntry>>
      _parameterEntriesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.parameterEntries,
              aliasName: $_aliasNameGenerator(
                  db.trackedParameters.id, db.parameterEntries.parameterId));

  $$ParameterEntriesTableProcessedTableManager get parameterEntriesRefs {
    final manager = $$ParameterEntriesTableTableManager(
            $_db, $_db.parameterEntries)
        .filter((f) => f.parameterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_parameterEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$TrackedParametersTableFilterComposer
    extends Composer<_$AppDatabase, $TrackedParametersTable> {
  $$TrackedParametersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  Expression<bool> parameterEntriesRefs(
      Expression<bool> Function($$ParameterEntriesTableFilterComposer f) f) {
    final $$ParameterEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.parameterEntries,
        getReferencedColumn: (t) => t.parameterId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ParameterEntriesTableFilterComposer(
              $db: $db,
              $table: $db.parameterEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$TrackedParametersTableOrderingComposer
    extends Composer<_$AppDatabase, $TrackedParametersTable> {
  $$TrackedParametersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));
}

class $$TrackedParametersTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrackedParametersTable> {
  $$TrackedParametersTableAnnotationComposer({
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

  GeneratedColumn<int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  Expression<T> parameterEntriesRefs<T extends Object>(
      Expression<T> Function($$ParameterEntriesTableAnnotationComposer a) f) {
    final $$ParameterEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.parameterEntries,
        getReferencedColumn: (t) => t.parameterId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ParameterEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.parameterEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$TrackedParametersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TrackedParametersTable,
    TrackedParameter,
    $$TrackedParametersTableFilterComposer,
    $$TrackedParametersTableOrderingComposer,
    $$TrackedParametersTableAnnotationComposer,
    $$TrackedParametersTableCreateCompanionBuilder,
    $$TrackedParametersTableUpdateCompanionBuilder,
    (TrackedParameter, $$TrackedParametersTableReferences),
    TrackedParameter,
    PrefetchHooks Function({bool parameterEntriesRefs})> {
  $$TrackedParametersTableTableManager(
      _$AppDatabase db, $TrackedParametersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrackedParametersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrackedParametersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrackedParametersTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> type = const Value.absent(),
            Value<int> color = const Value.absent(),
          }) =>
              TrackedParametersCompanion(
            id: id,
            name: name,
            type: type,
            color: color,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required int type,
            required int color,
          }) =>
              TrackedParametersCompanion.insert(
            id: id,
            name: name,
            type: type,
            color: color,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$TrackedParametersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({parameterEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (parameterEntriesRefs) db.parameterEntries
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (parameterEntriesRefs)
                    await $_getPrefetchedData<TrackedParameter,
                            $TrackedParametersTable, ParameterEntry>(
                        currentTable: table,
                        referencedTable: $$TrackedParametersTableReferences
                            ._parameterEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$TrackedParametersTableReferences(db, table, p0)
                                .parameterEntriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.parameterId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$TrackedParametersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TrackedParametersTable,
    TrackedParameter,
    $$TrackedParametersTableFilterComposer,
    $$TrackedParametersTableOrderingComposer,
    $$TrackedParametersTableAnnotationComposer,
    $$TrackedParametersTableCreateCompanionBuilder,
    $$TrackedParametersTableUpdateCompanionBuilder,
    (TrackedParameter, $$TrackedParametersTableReferences),
    TrackedParameter,
    PrefetchHooks Function({bool parameterEntriesRefs})>;
typedef $$ParameterEntriesTableCreateCompanionBuilder
    = ParameterEntriesCompanion Function({
  Value<int> id,
  required int parameterId,
  required DateTime date,
  required String value,
});
typedef $$ParameterEntriesTableUpdateCompanionBuilder
    = ParameterEntriesCompanion Function({
  Value<int> id,
  Value<int> parameterId,
  Value<DateTime> date,
  Value<String> value,
});

final class $$ParameterEntriesTableReferences extends BaseReferences<
    _$AppDatabase, $ParameterEntriesTable, ParameterEntry> {
  $$ParameterEntriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $TrackedParametersTable _parameterIdTable(_$AppDatabase db) =>
      db.trackedParameters.createAlias($_aliasNameGenerator(
          db.parameterEntries.parameterId, db.trackedParameters.id));

  $$TrackedParametersTableProcessedTableManager get parameterId {
    final $_column = $_itemColumn<int>('parameter_id')!;

    final manager =
        $$TrackedParametersTableTableManager($_db, $_db.trackedParameters)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_parameterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ParameterEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ParameterEntriesTable> {
  $$ParameterEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));

  $$TrackedParametersTableFilterComposer get parameterId {
    final $$TrackedParametersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.parameterId,
        referencedTable: $db.trackedParameters,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TrackedParametersTableFilterComposer(
              $db: $db,
              $table: $db.trackedParameters,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ParameterEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ParameterEntriesTable> {
  $$ParameterEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));

  $$TrackedParametersTableOrderingComposer get parameterId {
    final $$TrackedParametersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.parameterId,
        referencedTable: $db.trackedParameters,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TrackedParametersTableOrderingComposer(
              $db: $db,
              $table: $db.trackedParameters,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ParameterEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ParameterEntriesTable> {
  $$ParameterEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  $$TrackedParametersTableAnnotationComposer get parameterId {
    final $$TrackedParametersTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.parameterId,
            referencedTable: $db.trackedParameters,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$TrackedParametersTableAnnotationComposer(
                  $db: $db,
                  $table: $db.trackedParameters,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$ParameterEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ParameterEntriesTable,
    ParameterEntry,
    $$ParameterEntriesTableFilterComposer,
    $$ParameterEntriesTableOrderingComposer,
    $$ParameterEntriesTableAnnotationComposer,
    $$ParameterEntriesTableCreateCompanionBuilder,
    $$ParameterEntriesTableUpdateCompanionBuilder,
    (ParameterEntry, $$ParameterEntriesTableReferences),
    ParameterEntry,
    PrefetchHooks Function({bool parameterId})> {
  $$ParameterEntriesTableTableManager(
      _$AppDatabase db, $ParameterEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ParameterEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ParameterEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ParameterEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> parameterId = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String> value = const Value.absent(),
          }) =>
              ParameterEntriesCompanion(
            id: id,
            parameterId: parameterId,
            date: date,
            value: value,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int parameterId,
            required DateTime date,
            required String value,
          }) =>
              ParameterEntriesCompanion.insert(
            id: id,
            parameterId: parameterId,
            date: date,
            value: value,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ParameterEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({parameterId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (parameterId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.parameterId,
                    referencedTable:
                        $$ParameterEntriesTableReferences._parameterIdTable(db),
                    referencedColumn: $$ParameterEntriesTableReferences
                        ._parameterIdTable(db)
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
        ));
}

typedef $$ParameterEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ParameterEntriesTable,
    ParameterEntry,
    $$ParameterEntriesTableFilterComposer,
    $$ParameterEntriesTableOrderingComposer,
    $$ParameterEntriesTableAnnotationComposer,
    $$ParameterEntriesTableCreateCompanionBuilder,
    $$ParameterEntriesTableUpdateCompanionBuilder,
    (ParameterEntry, $$ParameterEntriesTableReferences),
    ParameterEntry,
    PrefetchHooks Function({bool parameterId})>;
typedef $$NutritionProductsTableCreateCompanionBuilder
    = NutritionProductsCompanion Function({
  required String barcode,
  required String name,
  Value<String?> brand,
  required double calories,
  required double proteins,
  required double carbs,
  required double fats,
  Value<double> fiber,
  Value<double> sodium,
  Value<double> sugars,
  Value<double> servingSize,
  Value<String> unit,
  Value<String?> imageParams,
  Value<DateTime?> lastUpdated,
  Value<int> rowid,
});
typedef $$NutritionProductsTableUpdateCompanionBuilder
    = NutritionProductsCompanion Function({
  Value<String> barcode,
  Value<String> name,
  Value<String?> brand,
  Value<double> calories,
  Value<double> proteins,
  Value<double> carbs,
  Value<double> fats,
  Value<double> fiber,
  Value<double> sodium,
  Value<double> sugars,
  Value<double> servingSize,
  Value<String> unit,
  Value<String?> imageParams,
  Value<DateTime?> lastUpdated,
  Value<int> rowid,
});

final class $$NutritionProductsTableReferences extends BaseReferences<
    _$AppDatabase, $NutritionProductsTable, NutritionProduct> {
  $$NutritionProductsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$NutritionRecipeIngredientsTable,
      List<NutritionRecipeIngredient>> _nutritionRecipeIngredientsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.nutritionRecipeIngredients,
          aliasName: $_aliasNameGenerator(db.nutritionProducts.barcode,
              db.nutritionRecipeIngredients.productBarcode));

  $$NutritionRecipeIngredientsTableProcessedTableManager
      get nutritionRecipeIngredientsRefs {
    final manager = $$NutritionRecipeIngredientsTableTableManager(
            $_db, $_db.nutritionRecipeIngredients)
        .filter((f) => f.productBarcode.barcode
            .sqlEquals($_itemColumn<String>('barcode')!));

    final cache = $_typedResult
        .readTableOrNull(_nutritionRecipeIngredientsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$NutritionLogsTable, List<NutritionLog>>
      _nutritionLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.nutritionLogs,
              aliasName: $_aliasNameGenerator(db.nutritionProducts.barcode,
                  db.nutritionLogs.productBarcode));

  $$NutritionLogsTableProcessedTableManager get nutritionLogsRefs {
    final manager = $$NutritionLogsTableTableManager($_db, $_db.nutritionLogs)
        .filter((f) => f.productBarcode.barcode
            .sqlEquals($_itemColumn<String>('barcode')!));

    final cache = $_typedResult.readTableOrNull(_nutritionLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$NutritionProductsTableFilterComposer
    extends Composer<_$AppDatabase, $NutritionProductsTable> {
  $$NutritionProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get barcode => $composableBuilder(
      column: $table.barcode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get brand => $composableBuilder(
      column: $table.brand, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get calories => $composableBuilder(
      column: $table.calories, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get proteins => $composableBuilder(
      column: $table.proteins, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get carbs => $composableBuilder(
      column: $table.carbs, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get fats => $composableBuilder(
      column: $table.fats, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get fiber => $composableBuilder(
      column: $table.fiber, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get sodium => $composableBuilder(
      column: $table.sodium, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get sugars => $composableBuilder(
      column: $table.sugars, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get servingSize => $composableBuilder(
      column: $table.servingSize, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get unit => $composableBuilder(
      column: $table.unit, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imageParams => $composableBuilder(
      column: $table.imageParams, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnFilters(column));

  Expression<bool> nutritionRecipeIngredientsRefs(
      Expression<bool> Function(
              $$NutritionRecipeIngredientsTableFilterComposer f)
          f) {
    final $$NutritionRecipeIngredientsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.barcode,
            referencedTable: $db.nutritionRecipeIngredients,
            getReferencedColumn: (t) => t.productBarcode,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$NutritionRecipeIngredientsTableFilterComposer(
                  $db: $db,
                  $table: $db.nutritionRecipeIngredients,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> nutritionLogsRefs(
      Expression<bool> Function($$NutritionLogsTableFilterComposer f) f) {
    final $$NutritionLogsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.barcode,
        referencedTable: $db.nutritionLogs,
        getReferencedColumn: (t) => t.productBarcode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionLogsTableFilterComposer(
              $db: $db,
              $table: $db.nutritionLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$NutritionProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $NutritionProductsTable> {
  $$NutritionProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get barcode => $composableBuilder(
      column: $table.barcode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get brand => $composableBuilder(
      column: $table.brand, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get calories => $composableBuilder(
      column: $table.calories, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get proteins => $composableBuilder(
      column: $table.proteins, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get carbs => $composableBuilder(
      column: $table.carbs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get fats => $composableBuilder(
      column: $table.fats, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get fiber => $composableBuilder(
      column: $table.fiber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get sodium => $composableBuilder(
      column: $table.sodium, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get sugars => $composableBuilder(
      column: $table.sugars, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get servingSize => $composableBuilder(
      column: $table.servingSize, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get unit => $composableBuilder(
      column: $table.unit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imageParams => $composableBuilder(
      column: $table.imageParams, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => ColumnOrderings(column));
}

class $$NutritionProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NutritionProductsTable> {
  $$NutritionProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get barcode =>
      $composableBuilder(column: $table.barcode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<double> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => column);

  GeneratedColumn<double> get proteins =>
      $composableBuilder(column: $table.proteins, builder: (column) => column);

  GeneratedColumn<double> get carbs =>
      $composableBuilder(column: $table.carbs, builder: (column) => column);

  GeneratedColumn<double> get fats =>
      $composableBuilder(column: $table.fats, builder: (column) => column);

  GeneratedColumn<double> get fiber =>
      $composableBuilder(column: $table.fiber, builder: (column) => column);

  GeneratedColumn<double> get sodium =>
      $composableBuilder(column: $table.sodium, builder: (column) => column);

  GeneratedColumn<double> get sugars =>
      $composableBuilder(column: $table.sugars, builder: (column) => column);

  GeneratedColumn<double> get servingSize => $composableBuilder(
      column: $table.servingSize, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get imageParams => $composableBuilder(
      column: $table.imageParams, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdated => $composableBuilder(
      column: $table.lastUpdated, builder: (column) => column);

  Expression<T> nutritionRecipeIngredientsRefs<T extends Object>(
      Expression<T> Function(
              $$NutritionRecipeIngredientsTableAnnotationComposer a)
          f) {
    final $$NutritionRecipeIngredientsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.barcode,
            referencedTable: $db.nutritionRecipeIngredients,
            getReferencedColumn: (t) => t.productBarcode,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$NutritionRecipeIngredientsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.nutritionRecipeIngredients,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> nutritionLogsRefs<T extends Object>(
      Expression<T> Function($$NutritionLogsTableAnnotationComposer a) f) {
    final $$NutritionLogsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.barcode,
        referencedTable: $db.nutritionLogs,
        getReferencedColumn: (t) => t.productBarcode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionLogsTableAnnotationComposer(
              $db: $db,
              $table: $db.nutritionLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$NutritionProductsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NutritionProductsTable,
    NutritionProduct,
    $$NutritionProductsTableFilterComposer,
    $$NutritionProductsTableOrderingComposer,
    $$NutritionProductsTableAnnotationComposer,
    $$NutritionProductsTableCreateCompanionBuilder,
    $$NutritionProductsTableUpdateCompanionBuilder,
    (NutritionProduct, $$NutritionProductsTableReferences),
    NutritionProduct,
    PrefetchHooks Function(
        {bool nutritionRecipeIngredientsRefs, bool nutritionLogsRefs})> {
  $$NutritionProductsTableTableManager(
      _$AppDatabase db, $NutritionProductsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NutritionProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NutritionProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NutritionProductsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> barcode = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> brand = const Value.absent(),
            Value<double> calories = const Value.absent(),
            Value<double> proteins = const Value.absent(),
            Value<double> carbs = const Value.absent(),
            Value<double> fats = const Value.absent(),
            Value<double> fiber = const Value.absent(),
            Value<double> sodium = const Value.absent(),
            Value<double> sugars = const Value.absent(),
            Value<double> servingSize = const Value.absent(),
            Value<String> unit = const Value.absent(),
            Value<String?> imageParams = const Value.absent(),
            Value<DateTime?> lastUpdated = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NutritionProductsCompanion(
            barcode: barcode,
            name: name,
            brand: brand,
            calories: calories,
            proteins: proteins,
            carbs: carbs,
            fats: fats,
            fiber: fiber,
            sodium: sodium,
            sugars: sugars,
            servingSize: servingSize,
            unit: unit,
            imageParams: imageParams,
            lastUpdated: lastUpdated,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String barcode,
            required String name,
            Value<String?> brand = const Value.absent(),
            required double calories,
            required double proteins,
            required double carbs,
            required double fats,
            Value<double> fiber = const Value.absent(),
            Value<double> sodium = const Value.absent(),
            Value<double> sugars = const Value.absent(),
            Value<double> servingSize = const Value.absent(),
            Value<String> unit = const Value.absent(),
            Value<String?> imageParams = const Value.absent(),
            Value<DateTime?> lastUpdated = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NutritionProductsCompanion.insert(
            barcode: barcode,
            name: name,
            brand: brand,
            calories: calories,
            proteins: proteins,
            carbs: carbs,
            fats: fats,
            fiber: fiber,
            sodium: sodium,
            sugars: sugars,
            servingSize: servingSize,
            unit: unit,
            imageParams: imageParams,
            lastUpdated: lastUpdated,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$NutritionProductsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {nutritionRecipeIngredientsRefs = false,
              nutritionLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (nutritionRecipeIngredientsRefs)
                  db.nutritionRecipeIngredients,
                if (nutritionLogsRefs) db.nutritionLogs
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (nutritionRecipeIngredientsRefs)
                    await $_getPrefetchedData<NutritionProduct,
                            $NutritionProductsTable, NutritionRecipeIngredient>(
                        currentTable: table,
                        referencedTable: $$NutritionProductsTableReferences
                            ._nutritionRecipeIngredientsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$NutritionProductsTableReferences(db, table, p0)
                                .nutritionRecipeIngredientsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.productBarcode == item.barcode),
                        typedResults: items),
                  if (nutritionLogsRefs)
                    await $_getPrefetchedData<NutritionProduct,
                            $NutritionProductsTable, NutritionLog>(
                        currentTable: table,
                        referencedTable: $$NutritionProductsTableReferences
                            ._nutritionLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$NutritionProductsTableReferences(db, table, p0)
                                .nutritionLogsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.productBarcode == item.barcode),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$NutritionProductsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NutritionProductsTable,
    NutritionProduct,
    $$NutritionProductsTableFilterComposer,
    $$NutritionProductsTableOrderingComposer,
    $$NutritionProductsTableAnnotationComposer,
    $$NutritionProductsTableCreateCompanionBuilder,
    $$NutritionProductsTableUpdateCompanionBuilder,
    (NutritionProduct, $$NutritionProductsTableReferences),
    NutritionProduct,
    PrefetchHooks Function(
        {bool nutritionRecipeIngredientsRefs, bool nutritionLogsRefs})>;
typedef $$NutritionRecipesTableCreateCompanionBuilder
    = NutritionRecipesCompanion Function({
  Value<int> id,
  required String name,
  required double totalRawWeight,
  Value<double?> finalCookedWeight,
  required DateTime createdAt,
});
typedef $$NutritionRecipesTableUpdateCompanionBuilder
    = NutritionRecipesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<double> totalRawWeight,
  Value<double?> finalCookedWeight,
  Value<DateTime> createdAt,
});

final class $$NutritionRecipesTableReferences extends BaseReferences<
    _$AppDatabase, $NutritionRecipesTable, NutritionRecipe> {
  $$NutritionRecipesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$NutritionRecipeIngredientsTable,
      List<NutritionRecipeIngredient>> _nutritionRecipeIngredientsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.nutritionRecipeIngredients,
          aliasName: $_aliasNameGenerator(
              db.nutritionRecipes.id, db.nutritionRecipeIngredients.recipeId));

  $$NutritionRecipeIngredientsTableProcessedTableManager
      get nutritionRecipeIngredientsRefs {
    final manager = $$NutritionRecipeIngredientsTableTableManager(
            $_db, $_db.nutritionRecipeIngredients)
        .filter((f) => f.recipeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_nutritionRecipeIngredientsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$NutritionLogsTable, List<NutritionLog>>
      _nutritionLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.nutritionLogs,
              aliasName: $_aliasNameGenerator(
                  db.nutritionRecipes.id, db.nutritionLogs.recipeId));

  $$NutritionLogsTableProcessedTableManager get nutritionLogsRefs {
    final manager = $$NutritionLogsTableTableManager($_db, $_db.nutritionLogs)
        .filter((f) => f.recipeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_nutritionLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$NutritionRecipesTableFilterComposer
    extends Composer<_$AppDatabase, $NutritionRecipesTable> {
  $$NutritionRecipesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalRawWeight => $composableBuilder(
      column: $table.totalRawWeight,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get finalCookedWeight => $composableBuilder(
      column: $table.finalCookedWeight,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> nutritionRecipeIngredientsRefs(
      Expression<bool> Function(
              $$NutritionRecipeIngredientsTableFilterComposer f)
          f) {
    final $$NutritionRecipeIngredientsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.nutritionRecipeIngredients,
            getReferencedColumn: (t) => t.recipeId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$NutritionRecipeIngredientsTableFilterComposer(
                  $db: $db,
                  $table: $db.nutritionRecipeIngredients,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> nutritionLogsRefs(
      Expression<bool> Function($$NutritionLogsTableFilterComposer f) f) {
    final $$NutritionLogsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.nutritionLogs,
        getReferencedColumn: (t) => t.recipeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionLogsTableFilterComposer(
              $db: $db,
              $table: $db.nutritionLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$NutritionRecipesTableOrderingComposer
    extends Composer<_$AppDatabase, $NutritionRecipesTable> {
  $$NutritionRecipesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalRawWeight => $composableBuilder(
      column: $table.totalRawWeight,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get finalCookedWeight => $composableBuilder(
      column: $table.finalCookedWeight,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$NutritionRecipesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NutritionRecipesTable> {
  $$NutritionRecipesTableAnnotationComposer({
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

  GeneratedColumn<double> get totalRawWeight => $composableBuilder(
      column: $table.totalRawWeight, builder: (column) => column);

  GeneratedColumn<double> get finalCookedWeight => $composableBuilder(
      column: $table.finalCookedWeight, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> nutritionRecipeIngredientsRefs<T extends Object>(
      Expression<T> Function(
              $$NutritionRecipeIngredientsTableAnnotationComposer a)
          f) {
    final $$NutritionRecipeIngredientsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.nutritionRecipeIngredients,
            getReferencedColumn: (t) => t.recipeId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$NutritionRecipeIngredientsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.nutritionRecipeIngredients,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> nutritionLogsRefs<T extends Object>(
      Expression<T> Function($$NutritionLogsTableAnnotationComposer a) f) {
    final $$NutritionLogsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.nutritionLogs,
        getReferencedColumn: (t) => t.recipeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionLogsTableAnnotationComposer(
              $db: $db,
              $table: $db.nutritionLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$NutritionRecipesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NutritionRecipesTable,
    NutritionRecipe,
    $$NutritionRecipesTableFilterComposer,
    $$NutritionRecipesTableOrderingComposer,
    $$NutritionRecipesTableAnnotationComposer,
    $$NutritionRecipesTableCreateCompanionBuilder,
    $$NutritionRecipesTableUpdateCompanionBuilder,
    (NutritionRecipe, $$NutritionRecipesTableReferences),
    NutritionRecipe,
    PrefetchHooks Function(
        {bool nutritionRecipeIngredientsRefs, bool nutritionLogsRefs})> {
  $$NutritionRecipesTableTableManager(
      _$AppDatabase db, $NutritionRecipesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NutritionRecipesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NutritionRecipesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NutritionRecipesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<double> totalRawWeight = const Value.absent(),
            Value<double?> finalCookedWeight = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              NutritionRecipesCompanion(
            id: id,
            name: name,
            totalRawWeight: totalRawWeight,
            finalCookedWeight: finalCookedWeight,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required double totalRawWeight,
            Value<double?> finalCookedWeight = const Value.absent(),
            required DateTime createdAt,
          }) =>
              NutritionRecipesCompanion.insert(
            id: id,
            name: name,
            totalRawWeight: totalRawWeight,
            finalCookedWeight: finalCookedWeight,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$NutritionRecipesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {nutritionRecipeIngredientsRefs = false,
              nutritionLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (nutritionRecipeIngredientsRefs)
                  db.nutritionRecipeIngredients,
                if (nutritionLogsRefs) db.nutritionLogs
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (nutritionRecipeIngredientsRefs)
                    await $_getPrefetchedData<NutritionRecipe,
                            $NutritionRecipesTable, NutritionRecipeIngredient>(
                        currentTable: table,
                        referencedTable: $$NutritionRecipesTableReferences
                            ._nutritionRecipeIngredientsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$NutritionRecipesTableReferences(db, table, p0)
                                .nutritionRecipeIngredientsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.recipeId == item.id),
                        typedResults: items),
                  if (nutritionLogsRefs)
                    await $_getPrefetchedData<NutritionRecipe,
                            $NutritionRecipesTable, NutritionLog>(
                        currentTable: table,
                        referencedTable: $$NutritionRecipesTableReferences
                            ._nutritionLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$NutritionRecipesTableReferences(db, table, p0)
                                .nutritionLogsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.recipeId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$NutritionRecipesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NutritionRecipesTable,
    NutritionRecipe,
    $$NutritionRecipesTableFilterComposer,
    $$NutritionRecipesTableOrderingComposer,
    $$NutritionRecipesTableAnnotationComposer,
    $$NutritionRecipesTableCreateCompanionBuilder,
    $$NutritionRecipesTableUpdateCompanionBuilder,
    (NutritionRecipe, $$NutritionRecipesTableReferences),
    NutritionRecipe,
    PrefetchHooks Function(
        {bool nutritionRecipeIngredientsRefs, bool nutritionLogsRefs})>;
typedef $$NutritionRecipeIngredientsTableCreateCompanionBuilder
    = NutritionRecipeIngredientsCompanion Function({
  Value<int> id,
  required int recipeId,
  required String productBarcode,
  required double amount,
});
typedef $$NutritionRecipeIngredientsTableUpdateCompanionBuilder
    = NutritionRecipeIngredientsCompanion Function({
  Value<int> id,
  Value<int> recipeId,
  Value<String> productBarcode,
  Value<double> amount,
});

final class $$NutritionRecipeIngredientsTableReferences extends BaseReferences<
    _$AppDatabase,
    $NutritionRecipeIngredientsTable,
    NutritionRecipeIngredient> {
  $$NutritionRecipeIngredientsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $NutritionRecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.nutritionRecipes.createAlias($_aliasNameGenerator(
          db.nutritionRecipeIngredients.recipeId, db.nutritionRecipes.id));

  $$NutritionRecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<int>('recipe_id')!;

    final manager =
        $$NutritionRecipesTableTableManager($_db, $_db.nutritionRecipes)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $NutritionProductsTable _productBarcodeTable(_$AppDatabase db) =>
      db.nutritionProducts.createAlias($_aliasNameGenerator(
          db.nutritionRecipeIngredients.productBarcode,
          db.nutritionProducts.barcode));

  $$NutritionProductsTableProcessedTableManager get productBarcode {
    final $_column = $_itemColumn<String>('product_barcode')!;

    final manager =
        $$NutritionProductsTableTableManager($_db, $_db.nutritionProducts)
            .filter((f) => f.barcode.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productBarcodeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$NutritionRecipeIngredientsTableFilterComposer
    extends Composer<_$AppDatabase, $NutritionRecipeIngredientsTable> {
  $$NutritionRecipeIngredientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  $$NutritionRecipesTableFilterComposer get recipeId {
    final $$NutritionRecipesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recipeId,
        referencedTable: $db.nutritionRecipes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionRecipesTableFilterComposer(
              $db: $db,
              $table: $db.nutritionRecipes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$NutritionProductsTableFilterComposer get productBarcode {
    final $$NutritionProductsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productBarcode,
        referencedTable: $db.nutritionProducts,
        getReferencedColumn: (t) => t.barcode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionProductsTableFilterComposer(
              $db: $db,
              $table: $db.nutritionProducts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NutritionRecipeIngredientsTableOrderingComposer
    extends Composer<_$AppDatabase, $NutritionRecipeIngredientsTable> {
  $$NutritionRecipeIngredientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  $$NutritionRecipesTableOrderingComposer get recipeId {
    final $$NutritionRecipesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recipeId,
        referencedTable: $db.nutritionRecipes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionRecipesTableOrderingComposer(
              $db: $db,
              $table: $db.nutritionRecipes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$NutritionProductsTableOrderingComposer get productBarcode {
    final $$NutritionProductsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productBarcode,
        referencedTable: $db.nutritionProducts,
        getReferencedColumn: (t) => t.barcode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionProductsTableOrderingComposer(
              $db: $db,
              $table: $db.nutritionProducts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NutritionRecipeIngredientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NutritionRecipeIngredientsTable> {
  $$NutritionRecipeIngredientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  $$NutritionRecipesTableAnnotationComposer get recipeId {
    final $$NutritionRecipesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recipeId,
        referencedTable: $db.nutritionRecipes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionRecipesTableAnnotationComposer(
              $db: $db,
              $table: $db.nutritionRecipes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$NutritionProductsTableAnnotationComposer get productBarcode {
    final $$NutritionProductsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.productBarcode,
            referencedTable: $db.nutritionProducts,
            getReferencedColumn: (t) => t.barcode,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$NutritionProductsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.nutritionProducts,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$NutritionRecipeIngredientsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NutritionRecipeIngredientsTable,
    NutritionRecipeIngredient,
    $$NutritionRecipeIngredientsTableFilterComposer,
    $$NutritionRecipeIngredientsTableOrderingComposer,
    $$NutritionRecipeIngredientsTableAnnotationComposer,
    $$NutritionRecipeIngredientsTableCreateCompanionBuilder,
    $$NutritionRecipeIngredientsTableUpdateCompanionBuilder,
    (NutritionRecipeIngredient, $$NutritionRecipeIngredientsTableReferences),
    NutritionRecipeIngredient,
    PrefetchHooks Function({bool recipeId, bool productBarcode})> {
  $$NutritionRecipeIngredientsTableTableManager(
      _$AppDatabase db, $NutritionRecipeIngredientsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NutritionRecipeIngredientsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$NutritionRecipeIngredientsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NutritionRecipeIngredientsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> recipeId = const Value.absent(),
            Value<String> productBarcode = const Value.absent(),
            Value<double> amount = const Value.absent(),
          }) =>
              NutritionRecipeIngredientsCompanion(
            id: id,
            recipeId: recipeId,
            productBarcode: productBarcode,
            amount: amount,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int recipeId,
            required String productBarcode,
            required double amount,
          }) =>
              NutritionRecipeIngredientsCompanion.insert(
            id: id,
            recipeId: recipeId,
            productBarcode: productBarcode,
            amount: amount,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$NutritionRecipeIngredientsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({recipeId = false, productBarcode = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (recipeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recipeId,
                    referencedTable: $$NutritionRecipeIngredientsTableReferences
                        ._recipeIdTable(db),
                    referencedColumn:
                        $$NutritionRecipeIngredientsTableReferences
                            ._recipeIdTable(db)
                            .id,
                  ) as T;
                }
                if (productBarcode) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.productBarcode,
                    referencedTable: $$NutritionRecipeIngredientsTableReferences
                        ._productBarcodeTable(db),
                    referencedColumn:
                        $$NutritionRecipeIngredientsTableReferences
                            ._productBarcodeTable(db)
                            .barcode,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$NutritionRecipeIngredientsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $NutritionRecipeIngredientsTable,
        NutritionRecipeIngredient,
        $$NutritionRecipeIngredientsTableFilterComposer,
        $$NutritionRecipeIngredientsTableOrderingComposer,
        $$NutritionRecipeIngredientsTableAnnotationComposer,
        $$NutritionRecipeIngredientsTableCreateCompanionBuilder,
        $$NutritionRecipeIngredientsTableUpdateCompanionBuilder,
        (
          NutritionRecipeIngredient,
          $$NutritionRecipeIngredientsTableReferences
        ),
        NutritionRecipeIngredient,
        PrefetchHooks Function({bool recipeId, bool productBarcode})>;
typedef $$NutritionLogsTableCreateCompanionBuilder = NutritionLogsCompanion
    Function({
  Value<int> id,
  required DateTime date,
  Value<String?> productBarcode,
  Value<int?> recipeId,
  required double amount,
  Value<int> mealType,
});
typedef $$NutritionLogsTableUpdateCompanionBuilder = NutritionLogsCompanion
    Function({
  Value<int> id,
  Value<DateTime> date,
  Value<String?> productBarcode,
  Value<int?> recipeId,
  Value<double> amount,
  Value<int> mealType,
});

final class $$NutritionLogsTableReferences
    extends BaseReferences<_$AppDatabase, $NutritionLogsTable, NutritionLog> {
  $$NutritionLogsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $NutritionProductsTable _productBarcodeTable(_$AppDatabase db) =>
      db.nutritionProducts.createAlias($_aliasNameGenerator(
          db.nutritionLogs.productBarcode, db.nutritionProducts.barcode));

  $$NutritionProductsTableProcessedTableManager? get productBarcode {
    final $_column = $_itemColumn<String>('product_barcode');
    if ($_column == null) return null;
    final manager =
        $$NutritionProductsTableTableManager($_db, $_db.nutritionProducts)
            .filter((f) => f.barcode.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productBarcodeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $NutritionRecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.nutritionRecipes.createAlias($_aliasNameGenerator(
          db.nutritionLogs.recipeId, db.nutritionRecipes.id));

  $$NutritionRecipesTableProcessedTableManager? get recipeId {
    final $_column = $_itemColumn<int>('recipe_id');
    if ($_column == null) return null;
    final manager =
        $$NutritionRecipesTableTableManager($_db, $_db.nutritionRecipes)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$NutritionLogsTableFilterComposer
    extends Composer<_$AppDatabase, $NutritionLogsTable> {
  $$NutritionLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get mealType => $composableBuilder(
      column: $table.mealType, builder: (column) => ColumnFilters(column));

  $$NutritionProductsTableFilterComposer get productBarcode {
    final $$NutritionProductsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productBarcode,
        referencedTable: $db.nutritionProducts,
        getReferencedColumn: (t) => t.barcode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionProductsTableFilterComposer(
              $db: $db,
              $table: $db.nutritionProducts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$NutritionRecipesTableFilterComposer get recipeId {
    final $$NutritionRecipesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recipeId,
        referencedTable: $db.nutritionRecipes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionRecipesTableFilterComposer(
              $db: $db,
              $table: $db.nutritionRecipes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NutritionLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $NutritionLogsTable> {
  $$NutritionLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get mealType => $composableBuilder(
      column: $table.mealType, builder: (column) => ColumnOrderings(column));

  $$NutritionProductsTableOrderingComposer get productBarcode {
    final $$NutritionProductsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productBarcode,
        referencedTable: $db.nutritionProducts,
        getReferencedColumn: (t) => t.barcode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionProductsTableOrderingComposer(
              $db: $db,
              $table: $db.nutritionProducts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$NutritionRecipesTableOrderingComposer get recipeId {
    final $$NutritionRecipesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recipeId,
        referencedTable: $db.nutritionRecipes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionRecipesTableOrderingComposer(
              $db: $db,
              $table: $db.nutritionRecipes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NutritionLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NutritionLogsTable> {
  $$NutritionLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<int> get mealType =>
      $composableBuilder(column: $table.mealType, builder: (column) => column);

  $$NutritionProductsTableAnnotationComposer get productBarcode {
    final $$NutritionProductsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.productBarcode,
            referencedTable: $db.nutritionProducts,
            getReferencedColumn: (t) => t.barcode,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$NutritionProductsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.nutritionProducts,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$NutritionRecipesTableAnnotationComposer get recipeId {
    final $$NutritionRecipesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recipeId,
        referencedTable: $db.nutritionRecipes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionRecipesTableAnnotationComposer(
              $db: $db,
              $table: $db.nutritionRecipes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NutritionLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NutritionLogsTable,
    NutritionLog,
    $$NutritionLogsTableFilterComposer,
    $$NutritionLogsTableOrderingComposer,
    $$NutritionLogsTableAnnotationComposer,
    $$NutritionLogsTableCreateCompanionBuilder,
    $$NutritionLogsTableUpdateCompanionBuilder,
    (NutritionLog, $$NutritionLogsTableReferences),
    NutritionLog,
    PrefetchHooks Function({bool productBarcode, bool recipeId})> {
  $$NutritionLogsTableTableManager(_$AppDatabase db, $NutritionLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NutritionLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NutritionLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NutritionLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String?> productBarcode = const Value.absent(),
            Value<int?> recipeId = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<int> mealType = const Value.absent(),
          }) =>
              NutritionLogsCompanion(
            id: id,
            date: date,
            productBarcode: productBarcode,
            recipeId: recipeId,
            amount: amount,
            mealType: mealType,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime date,
            Value<String?> productBarcode = const Value.absent(),
            Value<int?> recipeId = const Value.absent(),
            required double amount,
            Value<int> mealType = const Value.absent(),
          }) =>
              NutritionLogsCompanion.insert(
            id: id,
            date: date,
            productBarcode: productBarcode,
            recipeId: recipeId,
            amount: amount,
            mealType: mealType,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$NutritionLogsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({productBarcode = false, recipeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (productBarcode) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.productBarcode,
                    referencedTable:
                        $$NutritionLogsTableReferences._productBarcodeTable(db),
                    referencedColumn: $$NutritionLogsTableReferences
                        ._productBarcodeTable(db)
                        .barcode,
                  ) as T;
                }
                if (recipeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recipeId,
                    referencedTable:
                        $$NutritionLogsTableReferences._recipeIdTable(db),
                    referencedColumn:
                        $$NutritionLogsTableReferences._recipeIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$NutritionLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NutritionLogsTable,
    NutritionLog,
    $$NutritionLogsTableFilterComposer,
    $$NutritionLogsTableOrderingComposer,
    $$NutritionLogsTableAnnotationComposer,
    $$NutritionLogsTableCreateCompanionBuilder,
    $$NutritionLogsTableUpdateCompanionBuilder,
    (NutritionLog, $$NutritionLogsTableReferences),
    NutritionLog,
    PrefetchHooks Function({bool productBarcode, bool recipeId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TasksTableTableManager get tasks =>
      $$TasksTableTableManager(_db, _db.tasks);
  $$TaskEntriesTableTableManager get taskEntries =>
      $$TaskEntriesTableTableManager(_db, _db.taskEntries);
  $$TrackedParametersTableTableManager get trackedParameters =>
      $$TrackedParametersTableTableManager(_db, _db.trackedParameters);
  $$ParameterEntriesTableTableManager get parameterEntries =>
      $$ParameterEntriesTableTableManager(_db, _db.parameterEntries);
  $$NutritionProductsTableTableManager get nutritionProducts =>
      $$NutritionProductsTableTableManager(_db, _db.nutritionProducts);
  $$NutritionRecipesTableTableManager get nutritionRecipes =>
      $$NutritionRecipesTableTableManager(_db, _db.nutritionRecipes);
  $$NutritionRecipeIngredientsTableTableManager
      get nutritionRecipeIngredients =>
          $$NutritionRecipeIngredientsTableTableManager(
              _db, _db.nutritionRecipeIngredients);
  $$NutritionLogsTableTableManager get nutritionLogs =>
      $$NutritionLogsTableTableManager(_db, _db.nutritionLogs);
}

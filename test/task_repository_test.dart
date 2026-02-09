import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamelife/src/data/local/app_database.dart';
import 'package:gamelife/src/features/tasks/data/repositories/task_repository_impl.dart';

void main() {
  late AppDatabase db;
  late TaskRepository repository;

  setUp(() {
    db = AppDatabase.connection(NativeDatabase.memory());
    repository = TaskRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('createTask inserts a task into the database', () async {
    final task = TasksCompanion(
      title: Value('Test Task'),
      color: Value(0xFF000000),
      icon: Value('icon_code'),
      targetCount: Value(1),
    );

    final id = await repository.createTask(task);
    expect(id, isNotNull);

    final tasks = await repository.watchAllTasks().first;
    expect(tasks.length, 1);
    expect(tasks.first.title, 'Test Task');
  });

  test('watchEntriesForDate returns entries only for specific date', () async {
    // 1. Create a task
    final taskId = await repository.createTask(
      const TasksCompanion(
        title: Value('Habit'),
        color: Value(0),
        icon: Value(''),
      ),
    );

    final today = DateTime(2023, 1, 1);
    final tomorrow = DateTime(2023, 1, 2);

    // 2. Add entry for today
    await repository.insertOrUpdateEntry(
       TaskEntriesCompanion(
         taskId: Value(taskId),
         date: Value(today),
         count: Value(1),
       ),
    );

    // 3. Add entry for tomorrow
    await repository.insertOrUpdateEntry(
       TaskEntriesCompanion(
         taskId: Value(taskId),
         date: Value(tomorrow),
         count: Value(1),
       ),
    );
    
    // Check today
    final todayEntries = await repository.watchEntriesForDate(today).first;
    expect(todayEntries.length, 1);
    expect(todayEntries.first.date, today);

    // Check tomorrow
    final tomorrowEntries = await repository.watchEntriesForDate(tomorrow).first;
    expect(tomorrowEntries.length, 1);
    expect(tomorrowEntries.first.date, tomorrow);
  });

  test('insertOrUpdateEntry updates existing entry instead of creating duplicate', () async {
     final taskId = await repository.createTask(
      const TasksCompanion(title: Value('Habit'), color: Value(0), icon: Value('')),
    );
    final date = DateTime(2023, 1, 1);

    // First insert
    await repository.insertOrUpdateEntry(
       TaskEntriesCompanion(
         taskId: Value(taskId),
         date: Value(date),
         count: Value(1),
       ),
    );

    // Update (increment)
    await repository.insertOrUpdateEntry(
       TaskEntriesCompanion(
         taskId: Value(taskId),
         date: Value(date),
         count: Value(2),
       ),
    );

    final entries = await repository.watchEntriesForDate(date).first;
    expect(entries.length, 1);
    expect(entries.first.count, 2);
  });
}

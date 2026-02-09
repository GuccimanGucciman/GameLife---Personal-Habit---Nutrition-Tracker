import 'package:drift/drift.dart';
import '../../../../data/local/app_database.dart';
import '../../domain/repositories/task_repository_interface.dart';

class TaskRepository implements TaskRepositoryInterface {
  final AppDatabase _db;

  TaskRepository(this._db);

  @override
  Stream<List<Task>> watchAllTasks() {
    return (_db.select(_db.tasks)..where((tbl) => tbl.isArchived.equals(false))).watch();
  }

  @override
  Stream<List<Task>> watchTasksForDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));

    return (_db.select(_db.tasks)
      ..where((tbl) => tbl.isArchived.equals(false) & 
          (tbl.specificDate.isNull() | (tbl.specificDate.isBiggerOrEqualValue(start) & tbl.specificDate.isSmallerThanValue(end)))
      )
    ).watch();
  }

  @override
  Future<int> createTask(TasksCompanion task) {
    return _db.into(_db.tasks).insert(task);
  }

  @override
  Future<void> updateTask(Task task) {
    return _db.update(_db.tasks).replace(task);
  }

  @override
  Future<void> deleteTask(Task task) {
    return _db.delete(_db.tasks).delete(task);
  }
  
  @override
  Stream<List<TaskEntry>> watchEntriesForDate(DateTime date) {
    // Normalize date to midnight
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    
    return (_db.select(_db.taskEntries)
      ..where((tbl) => tbl.date.isBiggerOrEqualValue(start) & tbl.date.isSmallerThanValue(end))
    ).watch();
  }

  @override
  Stream<List<TaskEntry>> watchEntriesForRange(DateTime start, DateTime end) {
    return (_db.select(_db.taskEntries)
      ..where((tbl) => tbl.date.isBiggerOrEqualValue(start) & tbl.date.isSmallerThanValue(end))
    ).watch();
  }

  @override
  Future<TaskEntry?> getEntry(int taskId, DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));

    return (_db.select(_db.taskEntries)
      ..where((tbl) => tbl.taskId.equals(taskId))
      ..where((tbl) => tbl.date.isBiggerOrEqualValue(start) & tbl.date.isSmallerThanValue(end))
      ..limit(1)
    ).getSingleOrNull();
  }

  @override
  Future<void> insertOrUpdateEntry(TaskEntriesCompanion entry) async {
    // Check if entry exists for this task and date using range check for robustness
    await _db.transaction(() async {
      final date = entry.date.value;
      final start = DateTime(date.year, date.month, date.day);
      final end = start.add(const Duration(days: 1));

      final existing = await (_db.select(_db.taskEntries)
        ..where((tbl) => tbl.taskId.equals(entry.taskId.value))
        ..where((tbl) => tbl.date.isBiggerOrEqualValue(start) & tbl.date.isSmallerThanValue(end))
        ..limit(1)
      ).getSingleOrNull();

      if (existing != null) {
        await (_db.update(_db.taskEntries)..where((t) => t.id.equals(existing.id))).write(
          TaskEntriesCompanion(
             count: entry.count,
             value: entry.value,
             targetCount: entry.targetCount,
          )
        );
      } else {
        await _db.into(_db.taskEntries).insert(entry);
      }
    });
  }
}

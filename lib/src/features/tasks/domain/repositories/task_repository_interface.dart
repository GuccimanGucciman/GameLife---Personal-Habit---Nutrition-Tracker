import '../../../../data/local/app_database.dart';

abstract class TaskRepositoryInterface {
  Stream<List<Task>> watchAllTasks();
  Stream<List<Task>> watchTasksForDate(DateTime date);
  Future<int> createTask(TasksCompanion task);
  Future<void> updateTask(Task task);
  Future<void> deleteTask(Task task);
  
  Stream<List<TaskEntry>> watchEntriesForDate(DateTime date);
  Stream<List<TaskEntry>> watchEntriesForRange(DateTime start, DateTime end);
  Future<TaskEntry?> getEntry(int taskId, DateTime date);
  Future<void> insertOrUpdateEntry(TaskEntriesCompanion entry);
}

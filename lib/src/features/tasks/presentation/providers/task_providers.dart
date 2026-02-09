import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../data/local/app_database.dart';
import '../../../../data/local/database_provider.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/repositories/task_repository_interface.dart';

// Repository Provider
final taskRepositoryProvider = Provider<TaskRepositoryInterface>((ref) {
  final db = ref.watch(databaseProvider);
  return TaskRepository(db);
});

// Tasks Stream
final tasksStreamProvider = StreamProvider<List<Task>>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  final date = ref.watch(selectedDateProvider);
  return repository.watchTasksForDate(date);
});

// Selected Date Provider (default to today)
final selectedDateProvider = StateProvider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
});

// Entries for Selected Date
final taskEntriesProvider = StreamProvider.family<List<TaskEntry>, DateTime>((ref, date) {
  final repository = ref.watch(taskRepositoryProvider);
  return repository.watchEntriesForDate(date);
});

// Convenience provider for "Today's" entries (or selected date)
final currentDayEntriesProvider = StreamProvider.autoDispose<List<TaskEntry>>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  final date = ref.watch(selectedDateProvider);
  return repository.watchEntriesForDate(date);
});

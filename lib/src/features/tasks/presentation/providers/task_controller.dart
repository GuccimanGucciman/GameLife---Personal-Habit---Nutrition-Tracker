import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../data/local/app_database.dart';
import '../../domain/repositories/task_repository_interface.dart';
import 'task_providers.dart';
import 'package:drift/drift.dart';

final taskControllerProvider = Provider<TaskController>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  final date = ref.watch(selectedDateProvider);
  return TaskController(repository, date);
});

class TaskController {
  final TaskRepositoryInterface _repository;
  final DateTime _date;

  TaskController(this._repository, this._date);

  Future<void> toggleTaskCompletion(Task task, int index, String? currentIndicesString) async {
    final List<int> currentIndices = currentIndicesString?.split(',')
        .where((e) => e.isNotEmpty)
        .map(int.tryParse)
        .whereType<int>()
        .toList() ?? [];

    if (currentIndices.contains(index)) {
      currentIndices.remove(index);
    } else {
      currentIndices.add(index);
    }
    
    // Sort to keep string deterministic
    currentIndices.sort();
    
    final String newValue = currentIndices.join(',');

    await _repository.insertOrUpdateEntry(
      TaskEntriesCompanion(
        taskId: Value(task.id),
        date: Value(_date),
        count: Value(currentIndices.length),
        value: Value(newValue),
        targetCount: Value(task.targetCount),
      ),
    );
  }

  Future<void> addTask(String title, int color, {int targetCount = 1, String icon = 'star', DateTime? specificDate}) async {
    await _repository.createTask(
      TasksCompanion(
        title: Value(title),
        color: Value(color),
        icon: Value(icon),
        targetCount: Value(targetCount),
        type: const Value(0), // Default checkbox
        specificDate: Value(specificDate),
      ),
    );
  }

  Future<void> updateTask(Task task, {String? title, int? color, int? targetCount, String? icon}) async {
    // 1. Update the generic task definition
    await _repository.updateTask(
      task.copyWith(
        title: title ?? task.title,
        color: color ?? task.color,
        targetCount: targetCount ?? task.targetCount,
        icon: icon ?? task.icon,
      ),
    );

    // 2. If targetCount changed, we must ensure today's entry respects the new limit
    if (targetCount != null && targetCount != task.targetCount) {
       final entry = await _repository.getEntry(task.id, _date);
       
       if (entry != null) {
          // Parse current completion
          final List<int> indices = (entry.value ?? '')
              .split(',')
              .where((e) => e.isNotEmpty)
              .map(int.tryParse)
              .whereType<int>()
              .toList();
          
          // Remove any indices that are now out of bounds (>= new targetCount)
          indices.removeWhere((i) => i >= targetCount);
          indices.sort();
          
          await _repository.insertOrUpdateEntry(
            TaskEntriesCompanion(
               taskId: Value(task.id),
               date: Value(_date),
               targetCount: Value(targetCount),
               count: Value(indices.length),
               value: Value(indices.join(',')),
            )
          );
       } else {
         // No entry yet, just update targetCount for future creation
         await _repository.insertOrUpdateEntry(
           TaskEntriesCompanion(
             taskId: Value(task.id),
             date: Value(_date),
             targetCount: Value(targetCount),
           ),
         );
       }
    }
  }

  Future<void> deleteTask(Task task) async {
    await _repository.deleteTask(task);
  }
}

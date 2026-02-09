import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../data/local/app_database.dart';
import '../../../../data/local/database_provider.dart';
import '../../data/repositories/parameters_repository_impl.dart';
import '../../domain/repositories/parameters_repository_interface.dart';
import '../../../../features/tasks/presentation/providers/task_providers.dart';

import '../../../../data/local/database_provider.dart';
import '../../data/repositories/parameters_repository_impl.dart';
import '../../domain/repositories/parameters_repository_interface.dart';
import '../../../../features/tasks/presentation/providers/task_providers.dart';

// Repository
final parametersRepositoryProvider = Provider<ParametersRepositoryInterface>((ref) {
  final db = ref.watch(databaseProvider);
  return ParametersRepository(db);
});

// All Parameters
final parametersStreamProvider = StreamProvider<List<TrackedParameter>>((ref) {
  final repository = ref.watch(parametersRepositoryProvider);
  return repository.watchAllParameters();
});

// Entry for a specific parameter on the SELECTED date
final parameterEntryProvider = StreamProvider.family.autoDispose<ParameterEntry?, int>((ref, parameterId) {
  final repository = ref.watch(parametersRepositoryProvider);
  final date = ref.watch(selectedDateProvider);
  return repository.watchEntryForDate(parameterId, date);
});

// All Entries for SELECTED date
final allParameterEntriesProvider = StreamProvider.autoDispose<List<ParameterEntry>>((ref) {
  final repository = ref.watch(parametersRepositoryProvider);
  final date = ref.watch(selectedDateProvider);
  return repository.watchAllEntriesForDate(date);
});

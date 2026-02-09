import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../data/local/app_database.dart';
import '../../domain/repositories/parameters_repository_interface.dart';
import '../../../../features/tasks/presentation/providers/task_providers.dart';
import 'stats_providers.dart';
import 'package:drift/drift.dart';

final parametersControllerProvider = Provider<ParametersController>((ref) {
  final repository = ref.watch(parametersRepositoryProvider);
  final date = ref.watch(selectedDateProvider);
  return ParametersController(repository, date);
});

class ParametersController {
  final ParametersRepositoryInterface _repository;
  final DateTime _date;

  ParametersController(this._repository, this._date);

  Future<void> updateEntry(int parameterId, String value) async {
    await _repository.insertOrUpdateEntry(
      ParameterEntriesCompanion(
        parameterId: Value(parameterId),
        date: Value(_date),
        value: Value(value),
      ),
    );
  }

  Future<void> createParameter(String name, int type, int color) async {
    await _repository.createParameter(
      TrackedParametersCompanion(
        name: Value(name),
        type: Value(type),
        color: Value(color),
      ),
    );
  }

  Future<void> updateParameter(TrackedParameter parameter, {String? name, int? color, int? type}) async {
    final updated = parameter.copyWith(
      name: name, 
      color: color, 
      type: type,
    );
    await _repository.updateParameter(updated);
  }

  Future<void> deleteParameter(TrackedParameter parameter) async {
    await _repository.deleteParameter(parameter);
  }
}

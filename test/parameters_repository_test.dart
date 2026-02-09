import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamelife/src/data/local/app_database.dart';
import 'package:gamelife/src/features/stats/data/repositories/parameters_repository_impl.dart';

void main() {
  late AppDatabase db;
  late ParametersRepository repository;

  setUp(() {
    db = AppDatabase.connection(NativeDatabase.memory());
    repository = ParametersRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('createParameter inserts a parameter', () async {
    final param = TrackedParametersCompanion(
      name: const Value('Mood'),
      type: const Value(2), // Scale
      color: const Value(0xFF00FF00),
    );

    final id = await repository.createParameter(param);
    expect(id, isNotNull);

    final params = await repository.watchAllParameters().first;
    expect(params.length, 1);
    expect(params.first.name, 'Mood');
  });

  test('insertOrUpdateEntry updates value correctly', () async {
     final id = await repository.createParameter(
      const TrackedParametersCompanion(name: Value('Mood'), type: Value(2), color: Value(0)),
    );
    final date = DateTime(2023, 1, 1);

    // Insert 5
    await repository.insertOrUpdateEntry(
      ParameterEntriesCompanion(
        parameterId: Value(id),
        date: Value(date),
        value: const Value('5'),
      ),
    );

    final entry = await repository.watchEntryForDate(id, date).first;
    expect(entry?.value, '5');

    // Update to 8
    await repository.insertOrUpdateEntry(
      ParameterEntriesCompanion(
        parameterId: Value(id),
        date: Value(date),
        value: const Value('8'),
      ),
    );
     final updatedEntry = await repository.watchEntryForDate(id, date).first;
    expect(updatedEntry?.value, '8');
  });
}

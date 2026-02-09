import 'package:drift/drift.dart';
import '../../../../data/local/app_database.dart';
import '../../domain/repositories/parameters_repository_interface.dart';

class ParametersRepository implements ParametersRepositoryInterface {
  final AppDatabase _db;

  ParametersRepository(this._db);

  @override
  Stream<List<TrackedParameter>> watchAllParameters() {
    return _db.select(_db.trackedParameters).watch();
  }

  @override
  Future<int> createParameter(TrackedParametersCompanion parameter) {
    return _db.into(_db.trackedParameters).insert(parameter);
  }

  @override
  Stream<ParameterEntry?> watchEntryForDate(int parameterId, DateTime date) {
    // Normalize date
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    
    return (_db.select(_db.parameterEntries)
      ..where((tbl) => tbl.parameterId.equals(parameterId))
      ..where((tbl) => tbl.date.isBiggerOrEqualValue(start) & tbl.date.isSmallerThanValue(end))
      ..limit(1)
    ).watchSingleOrNull();
  }

  @override
  Stream<List<ParameterEntry>> watchAllEntriesForDate(DateTime date) {
    // Normalize date
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    
    return (_db.select(_db.parameterEntries)
      ..where((tbl) => tbl.date.isBiggerOrEqualValue(start) & tbl.date.isSmallerThanValue(end))
    ).watch();
  }

  @override
  Stream<List<ParameterEntry>> watchAllEntriesForRange(DateTime start, DateTime end) {
    return (_db.select(_db.parameterEntries)
      ..where((tbl) => tbl.date.isBiggerOrEqualValue(start) & tbl.date.isSmallerThanValue(end))
    ).watch();
  }

  @override
  Future<void> insertOrUpdateEntry(ParameterEntriesCompanion entry) async {
    await _db.transaction(() async {
      final date = entry.date.value;
      final start = DateTime(date.year, date.month, date.day);
      final end = start.add(const Duration(days: 1));

      final existing = await (_db.select(_db.parameterEntries)
        ..where((tbl) => tbl.parameterId.equals(entry.parameterId.value))
        ..where((tbl) => tbl.date.isBiggerOrEqualValue(start) & tbl.date.isSmallerThanValue(end))
        ..limit(1)
      ).getSingleOrNull();

      if (existing != null) {
        await (_db.update(_db.parameterEntries)..where((t) => t.id.equals(existing.id))).write(
          ParameterEntriesCompanion(
             value: entry.value,
          )
        );
      } else {
        await _db.into(_db.parameterEntries).insert(entry);
      }
    });
  }

  @override
  Future<void> updateParameter(TrackedParameter parameter) async {
    await _db.update(_db.trackedParameters).replace(parameter);
  }

  @override
  Future<void> deleteParameter(TrackedParameter parameter) async {
    await _db.delete(_db.trackedParameters).delete(parameter);
  }
}

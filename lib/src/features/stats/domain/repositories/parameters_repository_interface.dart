import '../../../../data/local/app_database.dart';

abstract class ParametersRepositoryInterface {
  Stream<List<TrackedParameter>> watchAllParameters();
  Future<int> createParameter(TrackedParametersCompanion parameter);
  
  Stream<ParameterEntry?> watchEntryForDate(int parameterId, DateTime date);
  Stream<List<ParameterEntry>> watchAllEntriesForDate(DateTime date);
  Stream<List<ParameterEntry>> watchAllEntriesForRange(DateTime start, DateTime end);
  Future<void> insertOrUpdateEntry(ParameterEntriesCompanion entry);
  Future<void> updateParameter(TrackedParameter parameter);
  Future<void> deleteParameter(TrackedParameter parameter);
}

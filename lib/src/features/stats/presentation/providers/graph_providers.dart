import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../data/local/app_database.dart';
import '../providers/stats_providers.dart';

// Provider to get all parameter entries (including those with invalid formats)
final allParameterEntriesProvider = FutureProvider<List<ParameterEntry>>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  return db.getAllParameterEntries();
});

// Database provider
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

// Provider to fetch statistics for a specific date range
final parameterEntriesInRangeProvider = StreamProvider.family<List<ParameterEntry>, ({DateTime start, DateTime end})>((ref, range) {
  final repository = ref.watch(parametersRepositoryProvider);
  return repository.watchAllEntriesForRange(range.start, range.end);
});

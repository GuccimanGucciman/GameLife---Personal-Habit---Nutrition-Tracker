import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gamelife/src/data/local/database_provider.dart';
import '../../data/datasources/open_food_facts_datasource.dart';
import '../../data/repositories/nutrition_repository_impl.dart';
import '../../domain/repositories/nutrition_repository.dart';

final openFoodFactsDataSourceProvider = Provider<OpenFoodFactsDataSource>((ref) {
  return OpenFoodFactsDataSource();
});

final nutritionRepositoryProvider = Provider<NutritionRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final api = ref.watch(openFoodFactsDataSourceProvider);
  return NutritionRepositoryImpl(db, api);
});

final dailyNutritionLogsProvider = StreamProvider.family<List<dynamic>, DateTime>((ref, date) {
  final repo = ref.watch(nutritionRepositoryProvider);
  return repo.getDailyLogs(date);
});

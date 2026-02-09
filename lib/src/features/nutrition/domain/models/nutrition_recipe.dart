import 'package:freezed_annotation/freezed_annotation.dart';

part 'nutrition_recipe.freezed.dart';
part 'nutrition_recipe.g.dart';

@freezed
class NutritionRecipe with _$NutritionRecipe {
  const factory NutritionRecipe({
    required int id,
    required String name,
    required double totalRawWeight,
    double? finalCookedWeight,
    required double totalCalories, // Computed when fetching
    required double totalProtein,
    required double totalCarbs,
    required double totalFat,
  }) = _NutritionRecipe;

  factory NutritionRecipe.fromJson(Map<String, dynamic> json) => _$NutritionRecipeFromJson(json);
}

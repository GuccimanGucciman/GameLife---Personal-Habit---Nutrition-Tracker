import 'package:gamelife/src/features/nutrition/domain/models/nutrition_product.dart';

import 'package:gamelife/src/features/nutrition/domain/models/nutrition_recipe.dart';

abstract class NutritionRepository {
  // Product Search & Retrieval
  Future<NutritionProduct?> getProduct(String barcode);
  Future<List<NutritionProduct>> searchProducts(String query);
  Future<List<NutritionProduct>> getProducts();
  Future<void> saveProduct(NutritionProduct product);
  Future<void> deleteProduct(String barcode);
  
  // Recipes
  Future<List<NutritionRecipe>> getRecipes();
  Future<Map<NutritionProduct, double>> getRecipeIngredients(int recipeId);
  Future<void> saveRecipe(String name, Map<NutritionProduct, double> ingredients);
  Future<void> deleteRecipe(int id);
  
  // Logs
  Stream<List<dynamic>> getDailyLogs(DateTime date); 
  Future<void> logProduct(DateTime date, NutritionProduct product, double amount, int mealType);
  Future<void> logRecipe(DateTime date, NutritionRecipe recipe, double amount, int mealType);
}


import 'package:drift/drift.dart';
import '../../../../data/local/app_database.dart';
import '../../domain/models/nutrition_product.dart' as domain;
import '../../domain/models/nutrition_recipe.dart' as domain;
import '../../domain/repositories/nutrition_repository.dart';
import '../datasources/open_food_facts_datasource.dart';


class NutritionRepositoryImpl implements NutritionRepository {
  final AppDatabase _db;
  final OpenFoodFactsDataSource _api;

  NutritionRepositoryImpl(this._db, this._api);

  @override
  Future<List<domain.NutritionRecipe>> getRecipes() async {
    final recipes = await _db.select(_db.nutritionRecipes).get();
    final List<domain.NutritionRecipe> result = [];
    
    for (final r in recipes) {
      final ingredients = await (_db.select(_db.nutritionRecipeIngredients)..where((t) => t.recipeId.equals(r.id))).get();
      
      double cals = 0;
      double p = 0;
      double c = 0;
      double f = 0;
      
      for (final ing in ingredients) {
        final prod = await (_db.select(_db.nutritionProducts)..where((t) => t.barcode.equals(ing.productBarcode))).getSingle();
        final ratio = ing.amount / 100.0;
        cals += prod.calories * ratio;
        p += prod.proteins * ratio;
        c += prod.carbs * ratio;
        f += prod.fats * ratio;
      }
      
      result.add(domain.NutritionRecipe(
        id: r.id,
        name: r.name,
        totalRawWeight: r.totalRawWeight,
        totalCalories: cals,
        totalProtein: p,
        totalCarbs: c,
        totalFat: f,
      ));
    }
    return result;
  }

  @override
  Future<void> logRecipe(DateTime date, domain.NutritionRecipe recipe, double amount, int mealType) async {
    await _db.into(_db.nutritionLogs).insert(
      NutritionLogsCompanion(
        date: Value(date),
        recipeId: Value(recipe.id),
        amount: Value(amount),
        mealType: Value(mealType),
      )
    );
  }

  @override
  Future<domain.NutritionProduct?> getProduct(String barcode) async {
    // Check local DB
    final local = await (_db.select(_db.nutritionProducts)
      ..where((t) => t.barcode.equals(barcode))).getSingleOrNull();

    if (local != null) {
      return _mapToDomain(local);
    }

    

    // Check Remote
    final remote = await _api.getProduct(barcode);
    if (remote != null) {
      await saveProduct(remote);
      return remote;
    }

    return null;
  }

  @override
  Future<void> saveProduct(domain.NutritionProduct product) async {
    await _db.into(_db.nutritionProducts).insertOnConflictUpdate(
      NutritionProductsCompanion(
        barcode: Value(product.barcode),
        name: Value(product.name),
        brand: Value(product.brand),
        calories: Value(product.calories),
        proteins: Value(product.proteins),
        carbs: Value(product.carbs),
        fats: Value(product.fats),
        fiber: Value(product.fiber),
        sodium: Value(product.sodium),
        sugars: Value(product.sugars),
        servingSize: Value(product.servingSize),
        unit: Value(product.unit),
        imageParams: Value(product.imageUrl),
        lastUpdated: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<List<domain.NutritionProduct>> searchProducts(String query) async {
    // 1. Search local (fuzzy)
    // Using simple like query.
    final localResults = await (_db.select(_db.nutritionProducts)
          ..where((t) => t.name.like('%$query%')))
        .get();

    final localMapped = localResults.map((e) => _mapToDomain(e)).toList();

    // 2. Search Remote
    try {
      final remoteResults = await _api.searchProducts(query);
      
      // Merge results avoiding duplicates
      final existingBarcodes = localMapped.map((e) => e.barcode).toSet();
      for (final r in remoteResults) {
        if (!existingBarcodes.contains(r.barcode)) {
          localMapped.add(r);
        }
      }
    } catch (e) {
      // Ignore network errors
    }

    return localMapped;
  }

  @override
  Future<List<domain.NutritionProduct>> getProducts() async {
    final localResults = await _db.select(_db.nutritionProducts).get();
    return localResults.map((e) => _mapToDomain(e)).toList();
  }

  @override
  Stream<List<dynamic>> getDailyLogs(DateTime date) {
    
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));

    final query = _db.select(_db.nutritionLogs)
        ..where((t) => t.date.isBiggerOrEqualValue(start) & t.date.isSmallerThanValue(end));
        
    return query.join([
      leftOuterJoin(_db.nutritionProducts, _db.nutritionProducts.barcode.equalsExp(_db.nutritionLogs.productBarcode)),
      leftOuterJoin(_db.nutritionRecipes, _db.nutritionRecipes.id.equalsExp(_db.nutritionLogs.recipeId)),
    ]).watch().asyncMap((rows) async {
      // We need to resolve the recipes properly if we want to show stats
      // For now, mapping simply
      final List<dynamic> results = [];
      
      for (final row in rows) {
        final log = row.readTable(_db.nutritionLogs);
        final productRow = row.readTableOrNull(_db.nutritionProducts);
        final recipeRow = row.readTableOrNull(_db.nutritionRecipes);
        
        domain.NutritionProduct? product;
        if (productRow != null) {
          product = _mapToDomain(productRow);
        }
        
        domain.NutritionRecipe? recipe;
        double fiberConsumed = 0;
        if (recipeRow != null) {
           final recipeData = await _fetchRecipeWithMacrosAndFiber(recipeRow);
           recipe = recipeData.recipe;
           fiberConsumed = recipeData.fiberPer100g * (log.amount / 100.0);
        } else if (product != null) {
           fiberConsumed = product.fiber * (log.amount / 100.0);
        }
        
        results.add({
          'log': log,
          'product': product,
          'recipe': recipe,
          'fiber': fiberConsumed,
        });
      }
      return results;
    });
  }

  Future<({domain.NutritionRecipe recipe, double fiberPer100g})>
      _fetchRecipeWithMacrosAndFiber(NutritionRecipe row) async {
      final ingredients = await (_db.select(_db.nutritionRecipeIngredients)..where((t) => t.recipeId.equals(row.id))).get();
      
      double cals = 0;
      double p = 0;
      double c = 0;
      double f = 0;
      double fiber = 0;
      
      for (final ing in ingredients) {
        final prod = await (_db.select(_db.nutritionProducts)..where((t) => t.barcode.equals(ing.productBarcode))).getSingle();
        final ratio = ing.amount / 100.0;
        cals += prod.calories * ratio;
        p += prod.proteins * ratio;
        c += prod.carbs * ratio;
        f += prod.fats * ratio;
        fiber += prod.fiber * ratio;
      }

      final totalRaw = row.totalRawWeight;
      final fiberPer100g = totalRaw > 0 ? (fiber / totalRaw) * 100.0 : 0.0;
      
      final recipe = domain.NutritionRecipe(
        id: row.id,
        name: row.name,
        totalRawWeight: row.totalRawWeight,
        totalCalories: cals,
        totalProtein: p,
        totalCarbs: c,
        totalFat: f,
      );
      return (recipe: recipe, fiberPer100g: fiberPer100g);
  }

  @override
  Future<void> logProduct(DateTime date, domain.NutritionProduct product, double amount, int mealType) async {
    await saveProduct(product); // Ensure it's in DB
    await _db.into(_db.nutritionLogs).insert(
      NutritionLogsCompanion(
        date: Value(date),
        productBarcode: Value(product.barcode),
        amount: Value(amount),
        mealType: Value(mealType),
      )
    );
  }

  @override
  Future<Map<domain.NutritionProduct, double>> getRecipeIngredients(int recipeId) async {
    final ingredients = await (_db.select(_db.nutritionRecipeIngredients)..where((t) => t.recipeId.equals(recipeId))).get();
    final Map<domain.NutritionProduct, double> result = {};
    for (final ing in ingredients) {
      final prod = await (_db.select(_db.nutritionProducts)..where((t) => t.barcode.equals(ing.productBarcode))).getSingle();
      result[_mapToDomain(prod)] = ing.amount;
    }
    return result;
  }

  @override
  Future<void> saveRecipe(String name, Map<domain.NutritionProduct, double> ingredients) async {
    await _db.transaction(() async {
      double totalRaw = 0;
      ingredients.forEach((_, amt) => totalRaw += amt);

      final recipeId = await _db.into(_db.nutritionRecipes).insert(
        NutritionRecipesCompanion(
          name: Value(name),
          totalRawWeight: Value(totalRaw),
          createdAt: Value(DateTime.now()),
        )
      );

      for (final entry in ingredients.entries) {
        final product = entry.key;
        final amount = entry.value;
        
        // Ensure product is saved
        await saveProduct(product);

        await _db.into(_db.nutritionRecipeIngredients).insert(
          NutritionRecipeIngredientsCompanion(
            recipeId: Value(recipeId),
            productBarcode: Value(product.barcode),
            amount: Value(amount),
          )
        );
      }
    });
  }

  @override
  Future<void> deleteRecipe(int id) async {
    await _db.transaction(() async {
      // Delete recipe ingredients first
      await (_db.delete(_db.nutritionRecipeIngredients)
        ..where((t) => t.recipeId.equals(id))).go();
      
      // Delete nutrition logs for this recipe
      await (_db.delete(_db.nutritionLogs)
        ..where((t) => t.recipeId.equals(id))).go();
      
      // Delete the recipe
      await (_db.delete(_db.nutritionRecipes)
        ..where((t) => t.id.equals(id))).go();
    });
  }

  @override
  Future<void> deleteProduct(String barcode) async {
    await _db.transaction(() async {
      // Delete nutrition logs for this product
      await (_db.delete(_db.nutritionLogs)
        ..where((t) => t.productBarcode.equals(barcode))).go();
      
      // Delete the product
      await (_db.delete(_db.nutritionProducts)
        ..where((t) => t.barcode.equals(barcode))).go();
    });
  }

  // Helper
  domain.NutritionProduct _mapToDomain(NutritionProduct e) {
    return domain.NutritionProduct(
      barcode: e.barcode,
      name: e.name,
      brand: e.brand,
      calories: e.calories,
      proteins: e.proteins,
      carbs: e.carbs,
      fats: e.fats,
      fiber: e.fiber,
      sodium: e.sodium,
      sugars: e.sugars,
      servingSize: e.servingSize,
      unit: e.unit,
      imageUrl: e.imageParams,
    );
  }
}

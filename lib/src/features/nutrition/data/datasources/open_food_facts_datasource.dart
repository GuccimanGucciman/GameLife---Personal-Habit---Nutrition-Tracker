import 'dart:convert';

import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:gamelife/src/features/nutrition/domain/models/nutrition_product.dart';

class OpenFoodFactsDataSource {
  OpenFoodFactsDataSource() {
    OpenFoodAPIConfiguration.userAgent = UserAgent(
      name: 'GameLife', 
      version: '1.0.0', 
      system: 'Flutter', 
      url: '', 
      comment: 'Nutrition Tracking Feature'
    );
  }

  Future<NutritionProduct?> getProduct(String barcode) async {
    final ProductQueryConfiguration configuration = ProductQueryConfiguration(
      barcode,
      language: OpenFoodFactsLanguage.ENGLISH,
      fields: [
        ProductField.ALL,
      ],
      version: ProductQueryVersion.v3,
    );
    
    // UserAgent is set in constructor
    final ProductResultV3 result = await OpenFoodAPIClient.getProductV3(configuration);

    print("Result converted to JSON for debugging:");
    print(jsonEncode(result.toJson()));

    // Dump all API data for debugging
    try {
      final resultJson = result.toJson();
      print('OFF result: ${jsonEncode(resultJson)}');
    } catch (_) {
      print('OFF result: $result');
    }

    if (result.status == ProductResultV3.statusSuccess && result.product != null) {
      final product = result.product!;
      final nutriments = product.nutriments;
      
      try {
        final productJson = product.toJson();
        print('OFF product: ${jsonEncode(productJson)}');
      } catch (_) {
        print('OFF product: $product');
      }

      if (nutriments == null) return null;

      final quantityInfo = _parseQuantity(product.quantity ?? product.servingSize ?? '');
      final servingSize = quantityInfo.amount ?? 100.0;
      final unit = quantityInfo.unit ?? 'g';

      return NutritionProduct(
        barcode: barcode,
        name: product.productName ?? 'Unknown Product',
        brand: product.brands,
        calories: nutriments.getValue(Nutrient.energyKCal, PerSize.oneHundredGrams) ?? 0.0,
        proteins: nutriments.getValue(Nutrient.proteins, PerSize.oneHundredGrams) ?? 0.0,
        carbs: nutriments.getValue(Nutrient.carbohydrates, PerSize.oneHundredGrams) ?? 0.0,
        fats: nutriments.getValue(Nutrient.fat, PerSize.oneHundredGrams) ?? 0.0,
        fiber: nutriments.getValue(Nutrient.fiber, PerSize.oneHundredGrams) ?? 0.0,
        sodium: nutriments.getValue(Nutrient.sodium, PerSize.oneHundredGrams) ?? 0.0,
        sugars: nutriments.getValue(Nutrient.sugars, PerSize.oneHundredGrams) ?? 0.0,
        servingSize: servingSize,
        unit: unit,
        imageUrl: product.imageFrontUrl,
      );
    }
    return null;
  }
  
  Future<List<NutritionProduct>> searchProducts(String query) async {
    // Implement search for "Banana", etc.
    final ProductSearchQueryConfiguration configuration = ProductSearchQueryConfiguration(
      parametersList: <Parameter>[
        SearchTerms(terms: [query]),
      ],
      language: OpenFoodFactsLanguage.ENGLISH,
      version: ProductQueryVersion.v3,
    );
    
    final SearchResult result = await OpenFoodAPIClient.searchProducts(null, configuration);
    
    if (result.products == null) return [];
    
    return result.products!.map((product) {
       final nutriments = product.nutriments;
       if (nutriments == null) return null;

       final quantityInfo = _parseQuantity(product.quantity ?? product.servingSize ?? '');
       final servingSize = quantityInfo.amount ?? 100.0;
       final unit = quantityInfo.unit ?? 'g';
       
       return NutritionProduct(
        barcode: product.barcode ?? '',
        name: product.productName ?? 'Unknown',
        brand: product.brands,
        calories: nutriments.getValue(Nutrient.energyKCal, PerSize.oneHundredGrams) ?? 0.0,
        proteins: nutriments.getValue(Nutrient.proteins, PerSize.oneHundredGrams) ?? 0.0,
        carbs: nutriments.getValue(Nutrient.carbohydrates, PerSize.oneHundredGrams) ?? 0.0,
        fats: nutriments.getValue(Nutrient.fat, PerSize.oneHundredGrams) ?? 0.0,
        fiber: nutriments.getValue(Nutrient.fiber, PerSize.oneHundredGrams) ?? 0.0,
        sodium: nutriments.getValue(Nutrient.sodium, PerSize.oneHundredGrams) ?? 0.0,
        sugars: nutriments.getValue(Nutrient.sugars, PerSize.oneHundredGrams) ?? 0.0,
        servingSize: servingSize,
        unit: unit,
        imageUrl: product.imageFrontUrl,
      );
    }).whereType<NutritionProduct>().toList();
  }

  ({double? amount, String? unit}) _parseQuantity(String raw) {
    final normalized = raw.replaceAll(',', '.').toLowerCase();
    final match = RegExp(r'(\d+(?:\.\d+)?)\s*(kg|g|mg|l|ml)')
        .firstMatch(normalized);
    if (match == null) return (amount: null, unit: null);

    final value = double.tryParse(match.group(1) ?? '');
    final unit = match.group(2);
    if (value == null || unit == null) return (amount: null, unit: null);

    switch (unit) {
      case 'kg':
        return (amount: value * 1000, unit: 'g');
      case 'mg':
        return (amount: value / 1000, unit: 'g');
      case 'l':
        return (amount: value * 1000, unit: 'ml');
      case 'ml':
        return (amount: value, unit: 'ml');
      default:
        return (amount: value, unit: 'g');
    }
  }
}

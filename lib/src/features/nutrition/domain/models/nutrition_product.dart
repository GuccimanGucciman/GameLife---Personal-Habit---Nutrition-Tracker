import 'package:freezed_annotation/freezed_annotation.dart';

part 'nutrition_product.freezed.dart';
part 'nutrition_product.g.dart';

@freezed
class NutritionProduct with _$NutritionProduct {
  const factory NutritionProduct({
    required String barcode,
    required String name,
    String? brand,
    required double calories,
    required double proteins,
    required double carbs,
    required double fats,
    @Default(0.0) double fiber,
    @Default(0.0) double sodium,
    @Default(0.0) double sugars,
    @Default(100.0) double servingSize,
    @Default('g') String unit,
    String? imageUrl,
  }) = _NutritionProduct;

  factory NutritionProduct.fromJson(Map<String, dynamic> json) => _$NutritionProductFromJson(json);
}

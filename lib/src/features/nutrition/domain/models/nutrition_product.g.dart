// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nutrition_product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NutritionProductImpl _$$NutritionProductImplFromJson(
        Map<String, dynamic> json) =>
    _$NutritionProductImpl(
      barcode: json['barcode'] as String,
      name: json['name'] as String,
      brand: json['brand'] as String?,
      calories: (json['calories'] as num).toDouble(),
      proteins: (json['proteins'] as num).toDouble(),
      carbs: (json['carbs'] as num).toDouble(),
      fats: (json['fats'] as num).toDouble(),
      fiber: (json['fiber'] as num?)?.toDouble() ?? 0.0,
      sodium: (json['sodium'] as num?)?.toDouble() ?? 0.0,
      sugars: (json['sugars'] as num?)?.toDouble() ?? 0.0,
      servingSize: (json['servingSize'] as num?)?.toDouble() ?? 100.0,
      unit: json['unit'] as String? ?? 'g',
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$$NutritionProductImplToJson(
        _$NutritionProductImpl instance) =>
    <String, dynamic>{
      'barcode': instance.barcode,
      'name': instance.name,
      'brand': instance.brand,
      'calories': instance.calories,
      'proteins': instance.proteins,
      'carbs': instance.carbs,
      'fats': instance.fats,
      'fiber': instance.fiber,
      'sodium': instance.sodium,
      'sugars': instance.sugars,
      'servingSize': instance.servingSize,
      'unit': instance.unit,
      'imageUrl': instance.imageUrl,
    };

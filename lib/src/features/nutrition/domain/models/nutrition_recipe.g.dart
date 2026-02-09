// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nutrition_recipe.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NutritionRecipeImpl _$$NutritionRecipeImplFromJson(
        Map<String, dynamic> json) =>
    _$NutritionRecipeImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      totalRawWeight: (json['totalRawWeight'] as num).toDouble(),
      finalCookedWeight: (json['finalCookedWeight'] as num?)?.toDouble(),
      totalCalories: (json['totalCalories'] as num).toDouble(),
      totalProtein: (json['totalProtein'] as num).toDouble(),
      totalCarbs: (json['totalCarbs'] as num).toDouble(),
      totalFat: (json['totalFat'] as num).toDouble(),
    );

Map<String, dynamic> _$$NutritionRecipeImplToJson(
        _$NutritionRecipeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'totalRawWeight': instance.totalRawWeight,
      'finalCookedWeight': instance.finalCookedWeight,
      'totalCalories': instance.totalCalories,
      'totalProtein': instance.totalProtein,
      'totalCarbs': instance.totalCarbs,
      'totalFat': instance.totalFat,
    };

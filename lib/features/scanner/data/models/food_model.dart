import '../../domain/entities/food_entity.dart';

class FoodModel {
  final String id;
  final String name;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final double portionGrams;
  final String portionDescription;

  const FoodModel({
    required this.id,
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.portionGrams,
    this.portionDescription = '',
  });

  factory FoodModel.fromJson(Map<String, dynamic> json) => FoodModel(
        id: json['id'] as String? ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: json['name'] as String,
        calories: (json['calories'] as num).toDouble(),
        protein: (json['protein'] as num).toDouble(),
        carbs: (json['carbs'] as num).toDouble(),
        fat: (json['fat'] as num).toDouble(),
        portionGrams: (json['portion_grams'] as num? ?? 100).toDouble(),
        portionDescription: json['portion_description'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'calories': calories,
        'protein': protein,
        'carbs': carbs,
        'fat': fat,
        'portion_grams': portionGrams,
        'portion_description': portionDescription,
      };

  FoodEntity toEntity() => FoodEntity(
        id: id,
        name: name,
        calories: calories,
        protein: protein,
        carbs: carbs,
        fat: fat,
        portionGrams: portionGrams,
        portionDescription: portionDescription,
      );

  factory FoodModel.fromEntity(FoodEntity entity) => FoodModel(
        id: entity.id,
        name: entity.name,
        calories: entity.calories,
        protein: entity.protein,
        carbs: entity.carbs,
        fat: entity.fat,
        portionGrams: entity.portionGrams,
        portionDescription: entity.portionDescription,
      );
}

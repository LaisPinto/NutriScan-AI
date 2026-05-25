import '../../../../core/utils/enums.dart';
import '../../../scanner/data/models/food_model.dart';
import '../../domain/entities/meal_entry_entity.dart';

class MealEntryModel {
  final String id;
  final FoodModel food;
  final String timestamp;
  final String mealType;
  final double portionMultiplier;

  const MealEntryModel({
    required this.id,
    required this.food,
    required this.timestamp,
    required this.mealType,
    required this.portionMultiplier,
  });

  factory MealEntryModel.fromJson(Map<String, dynamic> json) => MealEntryModel(
        id: json['id'] as String,
        food: FoodModel.fromJson(json['food'] as Map<String, dynamic>),
        timestamp: json['timestamp'] as String,
        mealType: json['meal_type'] as String,
        portionMultiplier: (json['portion_multiplier'] as num).toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'food': food.toJson(),
        'timestamp': timestamp,
        'meal_type': mealType,
        'portion_multiplier': portionMultiplier,
      };

  MealEntryEntity toEntity() => MealEntryEntity(
        id: id,
        food: food.toEntity(),
        timestamp: DateTime.parse(timestamp),
        mealType: MealType.values.firstWhere((e) => e.name == mealType),
        portionMultiplier: portionMultiplier,
      );

  factory MealEntryModel.fromEntity(MealEntryEntity entity) => MealEntryModel(
        id: entity.id,
        food: FoodModel.fromEntity(entity.food),
        timestamp: entity.timestamp.toIso8601String(),
        mealType: entity.mealType.name,
        portionMultiplier: entity.portionMultiplier,
      );
}

import 'package:equatable/equatable.dart';
import '../../../../core/utils/enums.dart';
import '../../../scanner/domain/entities/food_entity.dart';

class MealEntryEntity extends Equatable {
  final String id;
  final FoodEntity food;
  final DateTime timestamp;
  final MealType mealType;
  final double portionMultiplier;

  const MealEntryEntity({
    required this.id,
    required this.food,
    required this.timestamp,
    required this.mealType,
    this.portionMultiplier = 1.0,
  });

  double get totalCalories => food.calories * portionMultiplier;
  double get totalProtein => food.protein * portionMultiplier;
  double get totalCarbs => food.carbs * portionMultiplier;
  double get totalFat => food.fat * portionMultiplier;
  double get totalGrams => food.portionGrams * portionMultiplier;

  MealEntryEntity copyWith({
    String? id,
    FoodEntity? food,
    DateTime? timestamp,
    MealType? mealType,
    double? portionMultiplier,
  }) {
    return MealEntryEntity(
      id: id ?? this.id,
      food: food ?? this.food,
      timestamp: timestamp ?? this.timestamp,
      mealType: mealType ?? this.mealType,
      portionMultiplier: portionMultiplier ?? this.portionMultiplier,
    );
  }

  @override
  List<Object?> get props => [id, food, timestamp, mealType, portionMultiplier];
}

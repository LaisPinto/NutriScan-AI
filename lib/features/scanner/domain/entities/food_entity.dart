import 'package:equatable/equatable.dart';

class FoodEntity extends Equatable {
  final String id;
  final String name;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final double portionGrams;
  final String portionDescription;

  const FoodEntity({
    required this.id,
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.portionGrams,
    this.portionDescription = '',
  });

  double get fiber => 0.0;

  FoodEntity copyWith({
    String? id,
    String? name,
    double? calories,
    double? protein,
    double? carbs,
    double? fat,
    double? portionGrams,
    String? portionDescription,
  }) =>
      FoodEntity(
        id: id ?? this.id,
        name: name ?? this.name,
        calories: calories ?? this.calories,
        protein: protein ?? this.protein,
        carbs: carbs ?? this.carbs,
        fat: fat ?? this.fat,
        portionGrams: portionGrams ?? this.portionGrams,
        portionDescription: portionDescription ?? this.portionDescription,
      );

  @override
  List<Object?> get props =>
      [id, name, calories, protein, carbs, fat, portionGrams];
}

import 'package:flutter_test/flutter_test.dart';
import 'package:nutri_scan_ai/core/utils/enums.dart';
import 'package:nutri_scan_ai/features/dashboard/domain/entities/meal_entry_entity.dart';
import 'package:nutri_scan_ai/features/scanner/domain/entities/food_entity.dart';

const tFood = FoodEntity(
  id: 'f1',
  name: 'Frango Grelhado',
  calories: 165.0,
  protein: 31.0,
  carbs: 0.0,
  fat: 3.6,
  portionGrams: 100.0,
);

final tDate = DateTime(2025, 5, 25, 12, 0);

MealEntryEntity makeMeal({double portionMultiplier = 1.0}) => MealEntryEntity(
      id: 'm1',
      food: tFood,
      timestamp: tDate,
      mealType: MealType.lunch,
      portionMultiplier: portionMultiplier,
    );

void main() {
  group('MealEntryEntity — cálculos com portionMultiplier = 1.0', () {
    final meal = makeMeal();

    test('totalCalories == calories da FoodEntity', () {
      expect(meal.totalCalories, 165.0);
    });

    test('totalProtein == protein da FoodEntity', () {
      expect(meal.totalProtein, 31.0);
    });

    test('totalCarbs == carbs da FoodEntity', () {
      expect(meal.totalCarbs, 0.0);
    });

    test('totalFat == fat da FoodEntity', () {
      expect(meal.totalFat, 3.6);
    });

    test('totalGrams == portionGrams da FoodEntity', () {
      expect(meal.totalGrams, 100.0);
    });
  });

  group('MealEntryEntity — portionMultiplier altera totais proporcionalmente', () {
    test('portionMultiplier 2.0 dobra todos os valores', () {
      final meal = makeMeal(portionMultiplier: 2.0);

      expect(meal.totalCalories, closeTo(330.0, 0.001));
      expect(meal.totalProtein, closeTo(62.0, 0.001));
      expect(meal.totalCarbs, 0.0);
      expect(meal.totalFat, closeTo(7.2, 0.001));
      expect(meal.totalGrams, closeTo(200.0, 0.001));
    });

    test('portionMultiplier 0.5 reduz valores à metade', () {
      final meal = makeMeal(portionMultiplier: 0.5);

      expect(meal.totalCalories, closeTo(82.5, 0.001));
      expect(meal.totalProtein, closeTo(15.5, 0.001));
      expect(meal.totalFat, closeTo(1.8, 0.001));
      expect(meal.totalGrams, closeTo(50.0, 0.001));
    });
  });

  group('MealEntryEntity.copyWith', () {
    final original = makeMeal();

    test('atualiza mealType sem afetar outros campos', () {
      final updated = original.copyWith(mealType: MealType.breakfast);

      expect(updated.mealType, MealType.breakfast);
      expect(updated.id, original.id);
      expect(updated.food, original.food);
      expect(updated.portionMultiplier, original.portionMultiplier);
    });

    test('atualiza portionMultiplier sem afetar outros campos', () {
      final updated = original.copyWith(portionMultiplier: 1.5);

      expect(updated.portionMultiplier, 1.5);
      expect(updated.id, original.id);
      expect(updated.mealType, original.mealType);
    });

    test('sem argumentos retorna entidade igual à original', () {
      final copy = original.copyWith();

      expect(copy, original);
    });
  });

  group('MealEntryEntity — equatable', () {
    test('duas instâncias com mesmos dados são iguais', () {
      final a = makeMeal();
      final b = makeMeal();

      expect(a, b);
    });

    test('instâncias com id diferente não são iguais', () {
      final a = makeMeal();
      final b = makeMeal().copyWith(id: 'm2');

      expect(a, isNot(b));
    });
  });
}
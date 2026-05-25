import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/meal_entry_entity.dart';

abstract class IMealRepository {
  Future<Either<Failure, List<MealEntryEntity>>> getMealsByDate(DateTime date);
  Future<Either<Failure, Unit>> addMeal(MealEntryEntity meal);
  Future<Either<Failure, Unit>> removeMeal(String mealId);
  Future<Either<Failure, List<DateTime>>> getDaysWithMeals();
}

import '../models/meal_entry_model.dart';

abstract class IMealLocalDatasource {
  Future<List<MealEntryModel>> getMealsByDate(DateTime date);
  Future<void> addMeal(MealEntryModel meal);
  Future<void> removeMeal(String mealId);
  Future<List<DateTime>> getDaysWithMeals();
}

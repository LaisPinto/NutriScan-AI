import '../../domain/entities/meal_entry_entity.dart';
import '../../../../core/utils/enums.dart';

class DashboardState {
  final DashboardStatus status;
  final List<MealEntryEntity> meals;
  final int dailyCalorieGoal;
  final DateTime selectedDate;
  final String? errorMessage;

  DashboardState({
    this.status = DashboardStatus.initial,
    this.meals = const [],
    this.dailyCalorieGoal = 2000,
    DateTime? selectedDate,
    this.errorMessage,
  }) : selectedDate = selectedDate ?? DateTime.now();

  int get totalCalories =>
      meals.fold<int>(0, (s, m) => s + m.totalCalories.round());
  double get totalProtein =>
      meals.fold<double>(0.0, (s, m) => s + m.totalProtein);
  double get totalCarbs =>
      meals.fold<double>(0.0, (s, m) => s + m.totalCarbs);
  double get totalFat =>
      meals.fold<double>(0.0, (s, m) => s + m.totalFat);
  int get remainingCalories =>
      (dailyCalorieGoal - totalCalories).clamp(0, dailyCalorieGoal);
  double get progress =>
      dailyCalorieGoal > 0
          ? (totalCalories / dailyCalorieGoal).clamp(0.0, 1.0)
          : 0.0;

  Map<MealType, List<MealEntryEntity>> get mealsByType {
    final map = <MealType, List<MealEntryEntity>>{};
    for (final meal in meals) {
      map.putIfAbsent(meal.mealType, () => []).add(meal);
    }
    return map;
  }

  DashboardState copyWith({
    DashboardStatus? status,
    List<MealEntryEntity>? meals,
    int? dailyCalorieGoal,
    DateTime? selectedDate,
    String? errorMessage,
  }) =>
      DashboardState(
        status: status ?? this.status,
        meals: meals ?? this.meals,
        dailyCalorieGoal: dailyCalorieGoal ?? this.dailyCalorieGoal,
        selectedDate: selectedDate ?? this.selectedDate,
        errorMessage: errorMessage,
      );
}

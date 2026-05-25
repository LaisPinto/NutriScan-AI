import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/home_widget_service.dart';
import '../../../../core/utils/enums.dart';
import '../../../dashboard/domain/entities/meal_entry_entity.dart';
import '../../../dashboard/domain/usecases/add_meal_usecase.dart';
import '../../../dashboard/domain/usecases/get_daily_meals_usecase.dart';
import '../../../dashboard/domain/usecases/remove_meal_usecase.dart';
import '../../../onboarding/domain/usecases/get_user_profile_usecase.dart';
import '../../../scanner/domain/entities/food_entity.dart';
import 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final GetDailyMealsUseCase _getMeals;
  final AddMealUseCase _addMeal;
  final RemoveMealUseCase _removeMeal;
  final GetUserProfileUseCase _getProfile;
  final HomeWidgetService _homeWidget;

  DashboardCubit({
    required GetDailyMealsUseCase getMeals,
    required AddMealUseCase addMeal,
    required RemoveMealUseCase removeMeal,
    required GetUserProfileUseCase getProfile,
    required HomeWidgetService homeWidget,
  })  : _getMeals = getMeals,
        _addMeal = addMeal,
        _removeMeal = removeMeal,
        _getProfile = getProfile,
        _homeWidget = homeWidget,
        super(DashboardState());

  Future<void> loadDashboard() async {
    emit(state.copyWith(status: DashboardStatus.loading));

    int goalCalories = state.dailyCalorieGoal;
    final profileResult = await _getProfile();
    profileResult.fold(
      (_) {},
      (profile) => goalCalories = profile.dailyCalorieGoal,
    );

    final mealsResult = await _getMeals(state.selectedDate);
    mealsResult.fold(
      (failure) => emit(state.copyWith(
        status: DashboardStatus.error,
        errorMessage: failure.message,
      )),
      (meals) {
        final next = state.copyWith(
          status: DashboardStatus.loaded,
          meals: meals,
          dailyCalorieGoal: goalCalories,
        );
        emit(next);
        _syncWidgets(next);
      },
    );
  }

  Future<void> addMeal(
      FoodEntity food, MealType mealType, double portion) async {
    final entry = MealEntryEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      food: food,
      timestamp: DateTime.now(),
      mealType: mealType,
      portionMultiplier: portion,
    );

    final result = await _addMeal(entry);
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (_) => loadDashboard(),
    );
  }

  Future<void> removeMeal(String mealId) async {
    final result = await _removeMeal(mealId);
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (_) => loadDashboard(),
    );
  }

  void _syncWidgets(DashboardState s) {
    final data = HomeWidgetService.fromDashboard(
      kcalConsumed: s.totalCalories,
      kcalGoal: s.dailyCalorieGoal,
      proteinG: s.totalProtein,
      carbsG: s.totalCarbs,
      fatG: s.totalFat,
    );
    _homeWidget.syncData(data).then((_) => _homeWidget.updateWidgets());
  }
}

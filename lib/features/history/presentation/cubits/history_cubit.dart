import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/enums.dart';
import '../../../dashboard/domain/usecases/get_daily_meals_usecase.dart';
import '../../../dashboard/domain/usecases/get_days_with_meals_usecase.dart';
import '../../../onboarding/domain/usecases/get_user_profile_usecase.dart';
import 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  final GetUserProfileUseCase _getProfile;
  final GetDaysWithMealsUseCase _getDays;
  final GetDailyMealsUseCase _getMeals;

  HistoryCubit({
    required GetUserProfileUseCase getProfile,
    required GetDaysWithMealsUseCase getDays,
    required GetDailyMealsUseCase getMeals,
  })  : _getProfile = getProfile,
        _getDays = getDays,
        _getMeals = getMeals,
        super(const HistoryState());

  Future<void> loadHistory() async {
    emit(state.copyWith(status: HistoryStatus.loading));

    int goal = 2000;
    final profileResult = await _getProfile();
    profileResult.fold((_) {}, (p) => goal = p.dailyCalorieGoal);

    final daysResult = await _getDays();

    await daysResult.fold(
      (failure) async => emit(state.copyWith(
        status: HistoryStatus.error,
        errorMessage: failure.message,
      )),
      (dates) async {
        final mealsResults = await Future.wait(
          dates.map((date) => _getMeals(date)),
        );

        final days = <DayHistory>[];
        for (var i = 0; i < dates.length; i++) {
          mealsResults[i].fold(
            (_) {},
            (meals) => days.add(
              DayHistory(date: dates[i], meals: meals, calorieGoal: goal),
            ),
          );
        }

        emit(state.copyWith(status: HistoryStatus.loaded, allDays: days));
      },
    );
  }

  void setFilter(HistoryFilter filter) => emit(state.copyWith(filter: filter));
}

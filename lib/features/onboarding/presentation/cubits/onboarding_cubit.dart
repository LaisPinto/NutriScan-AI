import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/enums.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../../domain/usecases/calculate_daily_goal_usecase.dart';
import '../../domain/usecases/save_user_profile_usecase.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final CalculateDailyGoalUseCase _calculateGoal;
  final SaveUserProfileUseCase _saveProfile;

  static const int totalSteps = 7;

  OnboardingCubit({
    required CalculateDailyGoalUseCase calculateGoal,
    required SaveUserProfileUseCase saveProfile,
  })  : _calculateGoal = calculateGoal,
        _saveProfile = saveProfile,
        super(const OnboardingState());

  void nextStep() {
    if (state.step < totalSteps) {
      emit(state.copyWith(step: state.step + 1));
    }
  }

  void previousStep() {
    if (state.step > 0) {
      emit(state.copyWith(step: state.step - 1));
    }
  }

  void goToStep(int step) => emit(state.copyWith(step: step));

  void setSex(Sex sex) => emit(state.copyWith(sex: sex));

  void setAge(int age) => emit(state.copyWith(age: age));

  void setWeight(double weightKg) => emit(state.copyWith(weightKg: weightKg));

  void setHeight(double heightCm) => emit(state.copyWith(heightCm: heightCm));

  void setGoal(Goal goal) => emit(state.copyWith(goal: goal));

  void setActivityLevel(ActivityLevel level) =>
      emit(state.copyWith(activityLevel: level));

  Future<void> calculateAndSave() async {
    if (state.sex == null || state.goal == null || state.activityLevel == null) {
      return;
    }

    emit(state.copyWith(status: OnboardingStatus.calculating));

    final tempProfile = UserProfileEntity(
      sex: state.sex!,
      age: state.age,
      weightKg: state.weightKg,
      heightCm: state.heightCm,
      activityLevel: state.activityLevel!,
      goal: state.goal!,
      dailyCalorieGoal: 0,
    );

    final goalResult = await _calculateGoal(tempProfile);

    await goalResult.fold(
      (failure) async {
        emit(state.copyWith(
          status: OnboardingStatus.error,
          errorMessage: failure.message,
        ));
      },
      (calories) async {
        final finalProfile = tempProfile.copyWith(dailyCalorieGoal: calories);
        final saveResult = await _saveProfile(finalProfile);

        saveResult.fold(
          (failure) => emit(state.copyWith(
            status: OnboardingStatus.error,
            errorMessage: failure.message,
          )),
          (_) => emit(state.copyWith(
            status: OnboardingStatus.success,
            dailyCalorieGoal: calories,
          )),
        );
      },
    );
  }
}

import '../../../../core/utils/enums.dart';

class OnboardingState {
  final int step;
  final Sex? sex;
  final int age;
  final double weightKg;
  final double heightCm;
  final Goal? goal;
  final ActivityLevel? activityLevel;
  final OnboardingStatus status;
  final int? dailyCalorieGoal;
  final String? errorMessage;

  const OnboardingState({
    this.step = 0,
    this.sex,
    this.age = 25,
    this.weightKg = 70.0,
    this.heightCm = 170.0,
    this.goal,
    this.activityLevel,
    this.status = OnboardingStatus.initial,
    this.dailyCalorieGoal,
    this.errorMessage,
  });

  bool get canAdvanceFromStep => switch (step) {
        1 => sex != null,
        2 => age >= 10 && age <= 100,
        3 => weightKg >= 30 && weightKg <= 250,
        4 => heightCm >= 100 && heightCm <= 250,
        5 => goal != null,
        6 => activityLevel != null,
        _ => true,
      };

  OnboardingState copyWith({
    int? step,
    Sex? sex,
    int? age,
    double? weightKg,
    double? heightCm,
    Goal? goal,
    ActivityLevel? activityLevel,
    OnboardingStatus? status,
    int? dailyCalorieGoal,
    String? errorMessage,
  }) =>
      OnboardingState(
        step: step ?? this.step,
        sex: sex ?? this.sex,
        age: age ?? this.age,
        weightKg: weightKg ?? this.weightKg,
        heightCm: heightCm ?? this.heightCm,
        goal: goal ?? this.goal,
        activityLevel: activityLevel ?? this.activityLevel,
        status: status ?? this.status,
        dailyCalorieGoal: dailyCalorieGoal ?? this.dailyCalorieGoal,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}

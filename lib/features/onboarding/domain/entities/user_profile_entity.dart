import 'package:equatable/equatable.dart';
import '../../../../core/utils/enums.dart';

class UserProfileEntity extends Equatable {
  final Sex sex;
  final int age;
  final double weightKg;
  final double heightCm;
  final ActivityLevel activityLevel;
  final Goal goal;
  final int dailyCalorieGoal;

  const UserProfileEntity({
    required this.sex,
    required this.age,
    required this.weightKg,
    required this.heightCm,
    required this.activityLevel,
    required this.goal,
    required this.dailyCalorieGoal,
  });

  UserProfileEntity copyWith({
    Sex? sex,
    int? age,
    double? weightKg,
    double? heightCm,
    ActivityLevel? activityLevel,
    Goal? goal,
    int? dailyCalorieGoal,
  }) {
    return UserProfileEntity(
      sex: sex ?? this.sex,
      age: age ?? this.age,
      weightKg: weightKg ?? this.weightKg,
      heightCm: heightCm ?? this.heightCm,
      activityLevel: activityLevel ?? this.activityLevel,
      goal: goal ?? this.goal,
      dailyCalorieGoal: dailyCalorieGoal ?? this.dailyCalorieGoal,
    );
  }

  @override
  List<Object?> get props => [
        sex,
        age,
        weightKg,
        heightCm,
        activityLevel,
        goal,
        dailyCalorieGoal,
      ];
}

import '../../../../core/utils/enums.dart';
import '../../domain/entities/user_profile_entity.dart';

class UserProfileModel {
  final String sex;
  final int age;
  final double weightKg;
  final double heightCm;
  final String activityLevel;
  final String goal;
  final int dailyCalorieGoal;

  const UserProfileModel({
    required this.sex,
    required this.age,
    required this.weightKg,
    required this.heightCm,
    required this.activityLevel,
    required this.goal,
    required this.dailyCalorieGoal,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) => UserProfileModel(
        sex: json['sex'] as String,
        age: json['age'] as int,
        weightKg: (json['weight_kg'] as num).toDouble(),
        heightCm: (json['height_cm'] as num).toDouble(),
        activityLevel: json['activity_level'] as String,
        goal: json['goal'] as String,
        dailyCalorieGoal: json['daily_calorie_goal'] as int,
      );

  Map<String, dynamic> toJson() => {
        'sex': sex,
        'age': age,
        'weight_kg': weightKg,
        'height_cm': heightCm,
        'activity_level': activityLevel,
        'goal': goal,
        'daily_calorie_goal': dailyCalorieGoal,
      };

  UserProfileEntity toEntity() => UserProfileEntity(
        sex: Sex.values.firstWhere((e) => e.name == sex),
        age: age,
        weightKg: weightKg,
        heightCm: heightCm,
        activityLevel: ActivityLevel.values.firstWhere((e) => e.name == activityLevel),
        goal: Goal.values.firstWhere((e) => e.name == goal),
        dailyCalorieGoal: dailyCalorieGoal,
      );

  factory UserProfileModel.fromEntity(UserProfileEntity entity) => UserProfileModel(
        sex: entity.sex.name,
        age: entity.age,
        weightKg: entity.weightKg,
        heightCm: entity.heightCm,
        activityLevel: entity.activityLevel.name,
        goal: entity.goal.name,
        dailyCalorieGoal: entity.dailyCalorieGoal,
      );
}

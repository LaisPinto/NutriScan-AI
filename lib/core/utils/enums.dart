import 'package:easy_localization/easy_localization.dart';
import '../localization/locale_keys.g.dart';

enum Sex { male, female }

enum ProfileStatus { initial, loading, loaded, error }

enum DashboardStatus { initial, loading, loaded, error }

enum ScannerStatus { idle, analyzing, result, error }

enum OnboardingStatus { initial, calculating, success, error }

enum HistoryStatus { initial, loading, loaded, error }

enum HistoryFilter { week, month, all }

enum ActivityLevel {
  sedentary,
  light,
  moderate,
  active,
  veryActive,
}

enum Goal {
  loseWeight,
  maintain,
  gainMuscle,
}

enum MealType {
  breakfast,
  lunch,
  dinner,
  snack,
}

extension SexLabel on Sex {
  String get label => switch (this) {
        Sex.male => LocaleKeys.enums_sex_male.tr(),
        Sex.female => LocaleKeys.enums_sex_female.tr(),
      };
}

extension ActivityLevelLabel on ActivityLevel {
  String get label => switch (this) {
        ActivityLevel.sedentary => LocaleKeys.enums_activity_sedentary.tr(),
        ActivityLevel.light => LocaleKeys.enums_activity_light.tr(),
        ActivityLevel.moderate => LocaleKeys.enums_activity_moderate.tr(),
        ActivityLevel.active => LocaleKeys.enums_activity_active.tr(),
        ActivityLevel.veryActive => LocaleKeys.enums_activity_very_active.tr(),
      };

  double get factor => switch (this) {
        ActivityLevel.sedentary => 1.2,
        ActivityLevel.light => 1.375,
        ActivityLevel.moderate => 1.55,
        ActivityLevel.active => 1.725,
        ActivityLevel.veryActive => 1.9,
      };
}

extension GoalLabel on Goal {
  String get label => switch (this) {
        Goal.loseWeight => LocaleKeys.enums_goal_lose_weight.tr(),
        Goal.maintain => LocaleKeys.enums_goal_maintain.tr(),
        Goal.gainMuscle => LocaleKeys.enums_goal_gain_muscle.tr(),
      };

  int get calorieAdjustment => switch (this) {
        Goal.loseWeight => -500,
        Goal.maintain => 0,
        Goal.gainMuscle => 300,
      };
}

extension MealTypeLabel on MealType {
  String get label => switch (this) {
        MealType.breakfast => LocaleKeys.enums_meal_type_breakfast.tr(),
        MealType.lunch => LocaleKeys.enums_meal_type_lunch.tr(),
        MealType.dinner => LocaleKeys.enums_meal_type_dinner.tr(),
        MealType.snack => LocaleKeys.enums_meal_type_snack.tr(),
      };

  String get icon => switch (this) {
        MealType.breakfast => '🌅',
        MealType.lunch => '☀️',
        MealType.dinner => '🌙',
        MealType.snack => '🍎',
      };
}

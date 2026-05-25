import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutri_scan_ai/core/utils/enums.dart';
import 'package:nutri_scan_ai/features/onboarding/domain/entities/user_profile_entity.dart';
import 'package:nutri_scan_ai/features/onboarding/domain/usecases/calculate_daily_goal_usecase.dart';

void main() {
  late CalculateDailyGoalUseCase useCase;

  setUp(() => useCase = const CalculateDailyGoalUseCase());

  group('CalculateDailyGoalUseCase', () {
    test('calcula corretamente para homem sedentário querendo emagrecer',
        () async {
      const profile = UserProfileEntity(
        sex: Sex.male,
        age: 30,
        weightKg: 80,
        heightCm: 175,
        activityLevel: ActivityLevel.sedentary,
        goal: Goal.loseWeight,
        dailyCalorieGoal: 0,
      );

      final result = await useCase(profile);

      expect(result.isRight(), true);
      result.fold(
        (_) => fail('Esperava Right'),
        (calories) {
          expect(calories, inInclusiveRange(1550, 1650));
        },
      );
    });

    test('calcula corretamente para mulher ativa querendo manter peso',
        () async {
      const profile = UserProfileEntity(
        sex: Sex.female,
        age: 25,
        weightKg: 60,
        heightCm: 165,
        activityLevel: ActivityLevel.active,
        goal: Goal.maintain,
        dailyCalorieGoal: 0,
      );

      final result = await useCase(profile);

      expect(result.isRight(), true);
      result.fold(
        (_) => fail('Esperava Right'),
        (calories) {
          expect(calories, inInclusiveRange(2200, 2450));
        },
      );
    });

    test('resultado mínimo é 1200 kcal', () async {
      const profile = UserProfileEntity(
        sex: Sex.female,
        age: 70,
        weightKg: 40,
        heightCm: 145,
        activityLevel: ActivityLevel.sedentary,
        goal: Goal.loseWeight,
        dailyCalorieGoal: 0,
      );

      final result = await useCase(profile);
      result.fold(
        (_) => fail('Esperava Right'),
        (calories) => expect(calories, greaterThanOrEqualTo(1200)),
      );
    });

    test('resultado máximo é 4000 kcal', () async {
      const profile = UserProfileEntity(
        sex: Sex.male,
        age: 20,
        weightKg: 120,
        heightCm: 200,
        activityLevel: ActivityLevel.veryActive,
        goal: Goal.gainMuscle,
        dailyCalorieGoal: 0,
      );

      final result = await useCase(profile);
      result.fold(
        (_) => fail('Esperava Right'),
        (calories) => expect(calories, lessThanOrEqualTo(4000)),
      );
    });

    test('retorna Right com valor positivo', () async {
      const profile = UserProfileEntity(
        sex: Sex.male,
        age: 35,
        weightKg: 75,
        heightCm: 180,
        activityLevel: ActivityLevel.moderate,
        goal: Goal.maintain,
        dailyCalorieGoal: 0,
      );

      final result = await useCase(profile);

      expect(result, isA<Right>());
      result.fold(
        (_) => fail('Esperava Right'),
        (calories) => expect(calories, isPositive),
      );
    });
  });
}

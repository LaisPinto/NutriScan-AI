import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:nutri_scan_ai/core/error/failures.dart';
import 'package:nutri_scan_ai/core/utils/enums.dart';
import 'package:nutri_scan_ai/features/dashboard/domain/entities/meal_entry_entity.dart';
import 'package:nutri_scan_ai/features/dashboard/domain/repositories/meal_repository.dart';
import 'package:nutri_scan_ai/features/dashboard/domain/usecases/add_meal_usecase.dart';
import 'package:nutri_scan_ai/features/dashboard/domain/usecases/get_daily_meals_usecase.dart';
import 'package:nutri_scan_ai/features/dashboard/domain/usecases/get_days_with_meals_usecase.dart';
import 'package:nutri_scan_ai/features/dashboard/domain/usecases/remove_meal_usecase.dart';
import 'package:nutri_scan_ai/features/scanner/domain/entities/food_entity.dart';

import 'dashboard_usecases_test.mocks.dart';

const tFood = FoodEntity(
  id: 'f1',
  name: 'Frango Grelhado',
  calories: 165.0,
  protein: 31.0,
  carbs: 0.0,
  fat: 3.6,
  portionGrams: 100.0,
);

final tDate = DateTime(2025, 5, 25);

final tMeal = MealEntryEntity(
  id: 'm1',
  food: tFood,
  timestamp: tDate,
  mealType: MealType.lunch,
);

@GenerateMocks([IMealRepository])
void main() {
  late MockIMealRepository mockRepo;

  setUp(() {
    mockRepo = MockIMealRepository();
    provideDummy<Either<Failure, Unit>>(const Right(unit));
    provideDummy<Either<Failure, List<MealEntryEntity>>>(const Right([]));
    provideDummy<Either<Failure, List<DateTime>>>(const Right([]));
  });
  
  group('AddMealUseCase', () {
    late AddMealUseCase useCase;
    setUp(() => useCase = AddMealUseCase(mockRepo));

    test('retorna Right(unit) quando repositório adiciona com sucesso', () async {
      when(mockRepo.addMeal(tMeal)).thenAnswer((_) async => const Right(unit));

      final result = await useCase(tMeal);

      expect(result, const Right(unit));
      verify(mockRepo.addMeal(tMeal)).called(1);
      verifyNoMoreInteractions(mockRepo);
    });

    test('repassa CacheFailure do repositório', () async {
      when(mockRepo.addMeal(tMeal))
          .thenAnswer((_) async => const Left(CacheFailure()));

      final result = await useCase(tMeal);

      expect(result.isLeft(), true);
      result.fold(
        (f) => expect(f, isA<CacheFailure>()),
        (_) => fail('Esperava Left'),
      );
    });

    test('repassa UnexpectedFailure do repositório', () async {
      when(mockRepo.addMeal(tMeal))
          .thenAnswer((_) async => const Left(UnexpectedFailure()));

      final result = await useCase(tMeal);

      expect(result, const Left(UnexpectedFailure()));
    });
  });
  
  group('GetDailyMealsUseCase', () {
    late GetDailyMealsUseCase useCase;
    setUp(() => useCase = GetDailyMealsUseCase(mockRepo));

    test('retorna lista vazia para data sem refeições', () async {
      when(mockRepo.getMealsByDate(tDate))
          .thenAnswer((_) async => const Right([]));

      final result = await useCase(tDate);

      expect(result, const Right(<MealEntryEntity>[]));
      verify(mockRepo.getMealsByDate(tDate)).called(1);
    });

    test('retorna lista com refeições da data', () async {
      final meals = [tMeal, tMeal.copyWith(id: 'm2', mealType: MealType.dinner)];
      when(mockRepo.getMealsByDate(tDate))
          .thenAnswer((_) async => Right(meals));

      final result = await useCase(tDate);

      result.fold(
        (_) => fail('Esperava Right'),
        (list) {
          expect(list.length, 2);
          expect(list.first.id, 'm1');
          expect(list.last.mealType, MealType.dinner);
        },
      );
    });

    test('repassa CacheFailure do repositório', () async {
      when(mockRepo.getMealsByDate(tDate))
          .thenAnswer((_) async => const Left(CacheFailure()));

      final result = await useCase(tDate);

      expect(result.isLeft(), true);
      result.fold((f) => expect(f, isA<CacheFailure>()), (_) => fail(''));
    });
  });

  group('RemoveMealUseCase', () {
    late RemoveMealUseCase useCase;
    setUp(() => useCase = RemoveMealUseCase(mockRepo));

    test('retorna Right(unit) ao remover refeição existente', () async {
      when(mockRepo.removeMeal('m1'))
          .thenAnswer((_) async => const Right(unit));

      final result = await useCase('m1');

      expect(result, const Right(unit));
      verify(mockRepo.removeMeal('m1')).called(1);
      verifyNoMoreInteractions(mockRepo);
    });

    test('repassa CacheFailure ao tentar remover id inexistente', () async {
      when(mockRepo.removeMeal('inexistente'))
          .thenAnswer((_) async => const Left(CacheFailure()));

      final result = await useCase('inexistente');

      expect(result.isLeft(), true);
      result.fold((f) => expect(f, isA<CacheFailure>()), (_) => fail(''));
    });
  });

  group('GetDaysWithMealsUseCase', () {
    late GetDaysWithMealsUseCase useCase;
    setUp(() => useCase = GetDaysWithMealsUseCase(mockRepo));

    test('retorna lista vazia quando não há refeições registradas', () async {
      when(mockRepo.getDaysWithMeals())
          .thenAnswer((_) async => const Right([]));

      final result = await useCase();

      expect(result, const Right(<DateTime>[]));
      verify(mockRepo.getDaysWithMeals()).called(1);
    });

    test('retorna lista de datas com refeições', () async {
      final days = [DateTime(2025, 5, 24), DateTime(2025, 5, 25)];
      when(mockRepo.getDaysWithMeals()).thenAnswer((_) async => Right(days));

      final result = await useCase();

      result.fold(
        (_) => fail('Esperava Right'),
        (list) {
          expect(list.length, 2);
          expect(list, containsAll(days));
        },
      );
    });

    test('repassa CacheFailure do repositório', () async {
      when(mockRepo.getDaysWithMeals())
          .thenAnswer((_) async => const Left(CacheFailure()));

      final result = await useCase();

      expect(result.isLeft(), true);
      result.fold((f) => expect(f, isA<CacheFailure>()), (_) => fail(''));
    });
  });
}
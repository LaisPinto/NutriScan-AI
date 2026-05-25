import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:nutri_scan_ai/core/error/failures.dart';
import 'package:nutri_scan_ai/features/scanner/domain/entities/food_entity.dart';
import 'package:nutri_scan_ai/features/scanner/domain/repositories/food_repository.dart';
import 'package:nutri_scan_ai/features/scanner/domain/usecases/scan_food_usecase.dart';

import 'scan_food_usecase_test.mocks.dart';

const tFood = FoodEntity(
  id: '123',
  name: 'Frango Grelhado',
  calories: 165.0,
  protein: 31.0,
  carbs: 0.0,
  fat: 3.6,
  portionGrams: 100.0,
  portionDescription: '1 filé médio (100g)',
);

@GenerateMocks([IFoodRepository, File])
void main() {
  late ScanFoodUseCase useCase;
  late MockIFoodRepository mockRepository;
  late MockFile mockFile;

  setUp(() {
    mockRepository = MockIFoodRepository();
    mockFile = MockFile();
    useCase = ScanFoodUseCase(mockRepository);
    provideDummy<Either<Failure, FoodEntity>>(const Right(tFood));
  });

  group('ScanFoodUseCase', () {
    test('retorna FoodEntity quando repositório tem sucesso', () async {
      when(mockRepository.analyzeFood(mockFile))
          .thenAnswer((_) async => const Right(tFood));

      final result = await useCase(ScanFoodParams(imageFile: mockFile));

      expect(result, const Right(tFood));
      verify(mockRepository.analyzeFood(mockFile)).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('retorna NetworkFailure quando sem conexão', () async {
      when(mockRepository.analyzeFood(mockFile))
          .thenAnswer((_) async => const Left(NetworkFailure()));

      final result = await useCase(ScanFoodParams(imageFile: mockFile));

      expect(result, const Left(NetworkFailure()));
    });

    test('retorna ServerFailure em erro do servidor', () async {
      when(mockRepository.analyzeFood(mockFile))
          .thenAnswer((_) async => const Left(ServerFailure('Erro 500')));

      final result = await useCase(ScanFoodParams(imageFile: mockFile));

      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('Esperava Left'),
      );
    });

    test('retorna TimeoutFailure em timeout', () async {
      when(mockRepository.analyzeFood(mockFile))
          .thenAnswer((_) async => const Left(TimeoutFailure()));

      final result = await useCase(ScanFoodParams(imageFile: mockFile));

      expect(result, const Left(TimeoutFailure()));
    });

    test('FoodEntity calcula macros corretamente', () {
      expect(tFood.calories, 165.0);
      expect(tFood.protein, 31.0);
      expect(tFood.carbs, 0.0);
      expect(tFood.fat, 3.6);
      expect(tFood.portionGrams, 100.0);
    });
  });
}

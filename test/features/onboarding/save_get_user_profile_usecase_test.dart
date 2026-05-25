import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:nutri_scan_ai/core/error/failures.dart';
import 'package:nutri_scan_ai/core/utils/enums.dart';
import 'package:nutri_scan_ai/features/onboarding/domain/entities/user_profile_entity.dart';
import 'package:nutri_scan_ai/features/onboarding/domain/repositories/user_profile_repository.dart';
import 'package:nutri_scan_ai/features/onboarding/domain/usecases/get_user_profile_usecase.dart';
import 'package:nutri_scan_ai/features/onboarding/domain/usecases/save_user_profile_usecase.dart';

import 'save_get_user_profile_usecase_test.mocks.dart';

const tProfile = UserProfileEntity(
  sex: Sex.male,
  age: 30,
  weightKg: 80.0,
  heightCm: 175.0,
  activityLevel: ActivityLevel.moderate,
  goal: Goal.maintain,
  dailyCalorieGoal: 2200,
);

@GenerateMocks([IUserProfileRepository])
void main() {
  late MockIUserProfileRepository mockRepo;

  setUp(() {
    mockRepo = MockIUserProfileRepository();
    provideDummy<Either<Failure, Unit>>(const Right(unit));
    provideDummy<Either<Failure, UserProfileEntity>>(const Right(tProfile));
  });
  
  group('SaveUserProfileUseCase', () {
    late SaveUserProfileUseCase useCase;
    setUp(() => useCase = SaveUserProfileUseCase(mockRepo));

    test('retorna Right(unit) ao salvar perfil com sucesso', () async {
      when(mockRepo.saveProfile(tProfile))
          .thenAnswer((_) async => const Right(unit));

      final result = await useCase(tProfile);

      expect(result, const Right(unit));
      verify(mockRepo.saveProfile(tProfile)).called(1);
      verifyNoMoreInteractions(mockRepo);
    });

    test('repassa CacheFailure quando persistência falha', () async {
      when(mockRepo.saveProfile(tProfile))
          .thenAnswer((_) async => const Left(CacheFailure()));

      final result = await useCase(tProfile);

      expect(result.isLeft(), true);
      result.fold((f) => expect(f, isA<CacheFailure>()), (_) => fail(''));
    });

    test('repassa UnexpectedFailure em erro genérico', () async {
      when(mockRepo.saveProfile(tProfile))
          .thenAnswer((_) async => const Left(UnexpectedFailure()));

      final result = await useCase(tProfile);

      expect(result, const Left(UnexpectedFailure()));
    });

    test('salva perfil feminino com meta de ganho de massa', () async {
      const femaleProfile = UserProfileEntity(
        sex: Sex.female,
        age: 25,
        weightKg: 60.0,
        heightCm: 165.0,
        activityLevel: ActivityLevel.active,
        goal: Goal.gainMuscle,
        dailyCalorieGoal: 2500,
      );
      when(mockRepo.saveProfile(femaleProfile))
          .thenAnswer((_) async => const Right(unit));

      final result = await useCase(femaleProfile);

      expect(result.isRight(), true);
      verify(mockRepo.saveProfile(femaleProfile)).called(1);
    });
  });

  group('GetUserProfileUseCase', () {
    late GetUserProfileUseCase useCase;
    setUp(() => useCase = GetUserProfileUseCase(mockRepo));

    test('retorna UserProfileEntity ao buscar perfil existente', () async {
      when(mockRepo.getProfile())
          .thenAnswer((_) async => const Right(tProfile));

      final result = await useCase();

      expect(result, const Right(tProfile));
      verify(mockRepo.getProfile()).called(1);
      verifyNoMoreInteractions(mockRepo);
    });

    test('dados do perfil retornado correspondem ao salvo', () async {
      when(mockRepo.getProfile())
          .thenAnswer((_) async => const Right(tProfile));

      final result = await useCase();

      result.fold(
        (_) => fail('Esperava Right'),
        (profile) {
          expect(profile.sex, Sex.male);
          expect(profile.age, 30);
          expect(profile.weightKg, 80.0);
          expect(profile.heightCm, 175.0);
          expect(profile.activityLevel, ActivityLevel.moderate);
          expect(profile.goal, Goal.maintain);
          expect(profile.dailyCalorieGoal, 2200);
        },
      );
    });

    test('repassa CacheFailure quando armazenamento falha', () async {
      when(mockRepo.getProfile())
          .thenAnswer((_) async => const Left(CacheFailure()));

      final result = await useCase();

      expect(result.isLeft(), true);
      result.fold((f) => expect(f, isA<CacheFailure>()), (_) => fail(''));
    });

    test('repassa UnexpectedFailure em erro genérico', () async {
      when(mockRepo.getProfile())
          .thenAnswer((_) async => const Left(UnexpectedFailure()));

      final result = await useCase();

      expect(result, const Left(UnexpectedFailure()));
    });
  });
}
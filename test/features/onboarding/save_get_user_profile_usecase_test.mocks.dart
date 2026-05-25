// ignore_for_file: type=lint
// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i3;

import 'package:fpdart/fpdart.dart' as _i4;
import 'package:mockito/mockito.dart' as _i1;
import 'package:nutri_scan_ai/core/error/failures.dart' as _i5;
import 'package:nutri_scan_ai/core/utils/enums.dart';
import 'package:nutri_scan_ai/features/onboarding/domain/entities/user_profile_entity.dart'
    as _i6;
import 'package:nutri_scan_ai/features/onboarding/domain/repositories/user_profile_repository.dart'
    as _i2;

const _tProfileFallback = _i6.UserProfileEntity(
  sex: Sex.male,
  age: 30,
  weightKg: 80.0,
  heightCm: 175.0,
  activityLevel: ActivityLevel.moderate,
  goal: Goal.maintain,
  dailyCalorieGoal: 2200,
);

class MockIUserProfileRepository extends _i1.Mock
    implements _i2.IUserProfileRepository {
  MockIUserProfileRepository() {
    _i1.throwOnMissingStub(this);
  }

  @override
  _i3.Future<_i4.Either<_i5.Failure, _i6.UserProfileEntity>> getProfile() =>
      (super.noSuchMethod(
        Invocation.method(#getProfile, []),
        returnValue:
            _i3.Future<_i4.Either<_i5.Failure, _i6.UserProfileEntity>>.value(
                const _i4.Right(_tProfileFallback)),
      ) as _i3.Future<_i4.Either<_i5.Failure, _i6.UserProfileEntity>>);

  @override
  _i3.Future<_i4.Either<_i5.Failure, _i4.Unit>> saveProfile(
          _i6.UserProfileEntity? profile) =>
      (super.noSuchMethod(
        Invocation.method(#saveProfile, [profile]),
        returnValue: _i3.Future<_i4.Either<_i5.Failure, _i4.Unit>>.value(
          const _i4.Right(_i4.unit),
        ),
      ) as _i3.Future<_i4.Either<_i5.Failure, _i4.Unit>>);

  @override
  _i3.Future<bool> hasCompletedOnboarding() => (super.noSuchMethod(
        Invocation.method(#hasCompletedOnboarding, []),
        returnValue: _i3.Future<bool>.value(false),
      ) as _i3.Future<bool>);
}

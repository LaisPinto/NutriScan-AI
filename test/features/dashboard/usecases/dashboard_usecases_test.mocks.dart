// ignore_for_file: type=lint
// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i3;

import 'package:fpdart/fpdart.dart' as _i4;
import 'package:mockito/mockito.dart' as _i1;
import 'package:nutri_scan_ai/core/error/failures.dart' as _i5;
import 'package:nutri_scan_ai/features/dashboard/domain/entities/meal_entry_entity.dart'
    as _i6;
import 'package:nutri_scan_ai/features/dashboard/domain/repositories/meal_repository.dart'
    as _i2;

class MockIMealRepository extends _i1.Mock implements _i2.IMealRepository {
  MockIMealRepository() {
    _i1.throwOnMissingStub(this);
  }

  @override
  _i3.Future<_i4.Either<_i5.Failure, _i4.Unit>> addMeal(
          _i6.MealEntryEntity? meal) =>
      (super.noSuchMethod(
        Invocation.method(#addMeal, [meal]),
        returnValue:
            _i3.Future<_i4.Either<_i5.Failure, _i4.Unit>>.value(const _i4.Right(_i4.unit)),
      ) as _i3.Future<_i4.Either<_i5.Failure, _i4.Unit>>);

  @override
  _i3.Future<_i4.Either<_i5.Failure, List<_i6.MealEntryEntity>>>
      getMealsByDate(DateTime? date) =>
          (super.noSuchMethod(
            Invocation.method(#getMealsByDate, [date]),
            returnValue: _i3.Future<
                _i4.Either<_i5.Failure,
                    List<_i6.MealEntryEntity>>>.value(const _i4.Right([])),
          ) as _i3.Future<
              _i4.Either<_i5.Failure, List<_i6.MealEntryEntity>>>);

  @override
  _i3.Future<_i4.Either<_i5.Failure, _i4.Unit>> removeMeal(String? mealId) =>
      (super.noSuchMethod(
        Invocation.method(#removeMeal, [mealId]),
        returnValue:
            _i3.Future<_i4.Either<_i5.Failure, _i4.Unit>>.value(const _i4.Right(_i4.unit)),
      ) as _i3.Future<_i4.Either<_i5.Failure, _i4.Unit>>);

  @override
  _i3.Future<_i4.Either<_i5.Failure, List<DateTime>>> getDaysWithMeals() =>
      (super.noSuchMethod(
        Invocation.method(#getDaysWithMeals, []),
        returnValue:
            _i3.Future<_i4.Either<_i5.Failure, List<DateTime>>>.value(const _i4.Right([])),
      ) as _i3.Future<_i4.Either<_i5.Failure, List<DateTime>>>);
}
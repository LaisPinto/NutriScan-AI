import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/meal_entry_entity.dart';
import '../../domain/repositories/meal_repository.dart';
import '../datasources/meal_local_datasource.dart';
import '../models/meal_entry_model.dart';

@LazySingleton(as: IMealRepository)
class MealRepositoryImpl implements IMealRepository {
  final IMealLocalDatasource _datasource;
  const MealRepositoryImpl(this._datasource);

  @override
  Future<Either<Failure, List<MealEntryEntity>>> getMealsByDate(DateTime date) async {
    try {
      final models = await _datasource.getMealsByDate(date);
      return Right(models.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (_) {
      return const Left(UnexpectedFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> addMeal(MealEntryEntity meal) async {
    try {
      await _datasource.addMeal(MealEntryModel.fromEntity(meal));
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (_) {
      return const Left(UnexpectedFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> removeMeal(String mealId) async {
    try {
      await _datasource.removeMeal(mealId);
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (_) {
      return const Left(UnexpectedFailure());
    }
  }

  @override
  Future<Either<Failure, List<DateTime>>> getDaysWithMeals() async {
    try {
      final days = await _datasource.getDaysWithMeals();
      return Right(days);
    } catch (_) {
      return const Left(UnexpectedFailure());
    }
  }
}

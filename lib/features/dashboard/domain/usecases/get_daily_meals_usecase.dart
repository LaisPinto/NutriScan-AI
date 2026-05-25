import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/meal_entry_entity.dart';
import '../repositories/meal_repository.dart';

@injectable
class GetDailyMealsUseCase implements UseCase<List<MealEntryEntity>, DateTime> {
  final IMealRepository _repository;
  const GetDailyMealsUseCase(this._repository);

  @override
  Future<Either<Failure, List<MealEntryEntity>>> call(DateTime params) {
    return _repository.getMealsByDate(params);
  }
}

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/meal_entry_entity.dart';
import '../repositories/meal_repository.dart';

@injectable
class AddMealUseCase implements UseCase<Unit, MealEntryEntity> {
  final IMealRepository _repository;
  const AddMealUseCase(this._repository);

  @override
  Future<Either<Failure, Unit>> call(MealEntryEntity params) {
    return _repository.addMeal(params);
  }
}

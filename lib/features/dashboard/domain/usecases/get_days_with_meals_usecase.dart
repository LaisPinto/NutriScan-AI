import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/meal_repository.dart';

@injectable
class GetDaysWithMealsUseCase implements UseCaseNoParams<List<DateTime>> {
  final IMealRepository _repository;
  const GetDaysWithMealsUseCase(this._repository);

  @override
  Future<Either<Failure, List<DateTime>>> call() =>
      _repository.getDaysWithMeals();
}

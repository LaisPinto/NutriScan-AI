import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/meal_repository.dart';

@injectable
class RemoveMealUseCase implements UseCase<Unit, String> {
  final IMealRepository _repository;
  const RemoveMealUseCase(this._repository);

  @override
  Future<Either<Failure, Unit>> call(String params) {
    return _repository.removeMeal(params);
  }
}

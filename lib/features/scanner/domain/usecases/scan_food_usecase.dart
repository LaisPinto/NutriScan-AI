import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/food_entity.dart';
import '../repositories/food_repository.dart';

@injectable
class ScanFoodUseCase implements UseCase<FoodEntity, ScanFoodParams> {
  final IFoodRepository _repository;
  const ScanFoodUseCase(this._repository);

  @override
  Future<Either<Failure, FoodEntity>> call(ScanFoodParams params) =>
      _repository.analyzeFood(params.imageFile);
}

class ScanFoodParams {
  final File imageFile;
  const ScanFoodParams({required this.imageFile});
}

import 'dart:io';
import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/food_entity.dart';

abstract class IFoodRepository {
  Future<Either<Failure, FoodEntity>> analyzeFood(File imageFile);
}

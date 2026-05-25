import 'dart:io';
import '../models/food_model.dart';

abstract class IFoodRemoteDatasource {
  Future<FoodModel> analyzeFood(File imageFile);
}

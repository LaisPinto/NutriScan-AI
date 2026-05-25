import '../../../../core/utils/enums.dart';
import '../../../scanner/domain/entities/food_entity.dart';

class ScannerState {
  final ScannerStatus status;
  final FoodEntity? scannedFood;
  final String? errorMessage;
  final bool mealAdded;

  const ScannerState({
    this.status = ScannerStatus.idle,
    this.scannedFood,
    this.errorMessage,
    this.mealAdded = false,
  });

  ScannerState copyWith({
    ScannerStatus? status,
    FoodEntity? scannedFood,
    String? errorMessage,
    bool? mealAdded,
  }) =>
      ScannerState(
        status: status ?? this.status,
        scannedFood: scannedFood ?? this.scannedFood,
        errorMessage: errorMessage,
        mealAdded: mealAdded ?? this.mealAdded,
      );
}

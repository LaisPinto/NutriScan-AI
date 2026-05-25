import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/services/home_widget_service.dart';
import '../../../../core/utils/enums.dart';
import '../../../dashboard/domain/entities/meal_entry_entity.dart';
import '../../../dashboard/domain/usecases/add_meal_usecase.dart';
import '../../domain/usecases/scan_food_usecase.dart';
import 'scanner_state.dart';

class ScannerCubit extends Cubit<ScannerState> {
  final ScanFoodUseCase _scanFood;
  final AddMealUseCase _addMeal;
  final HomeWidgetService _homeWidget;
  final ImagePicker _picker = ImagePicker();

  ScannerCubit({
    required ScanFoodUseCase scanFood,
    required AddMealUseCase addMeal,
    required HomeWidgetService homeWidget,
  })  : _scanFood = scanFood,
        _addMeal = addMeal,
        _homeWidget = homeWidget,
        super(const ScannerState());

  Future<void> pickFromCamera() => _pick(ImageSource.camera);
  Future<void> pickFromGallery() => _pick(ImageSource.gallery);

  Future<void> _pick(ImageSource source) async {
    final xFile = await _picker.pickImage(
      source: source,
      imageQuality: 85,
      maxWidth: 1024,
    );
    if (xFile == null) return;

    emit(state.copyWith(status: ScannerStatus.analyzing, errorMessage: null));

    final result = await _scanFood(ScanFoodParams(imageFile: File(xFile.path)));

    result.fold(
      (failure) => emit(state.copyWith(
        status: ScannerStatus.error,
        errorMessage: failure.message,
      )),
      (food) => emit(state.copyWith(
        status: ScannerStatus.result,
        scannedFood: food,
      )),
    );
  }

  Future<void> confirmMeal(MealType mealType, double portion) async {
    if (state.scannedFood == null) return;

    final entry = MealEntryEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      food: state.scannedFood!,
      timestamp: DateTime.now(),
      mealType: mealType,
      portionMultiplier: portion,
    );

    final result = await _addMeal(entry);
    result.fold(
      (failure) => emit(state.copyWith(
        status: ScannerStatus.error,
        errorMessage: failure.message,
      )),
      (_) {
        emit(state.copyWith(mealAdded: true));
        _homeWidget.updateWidgets();
      },
    );
  }

  void reset() => emit(const ScannerState());
}

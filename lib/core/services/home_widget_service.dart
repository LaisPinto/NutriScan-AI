import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import 'daily_nutrition_data.dart';

class HomeWidgetService {
  static const _pkg = 'com.example.nutri_scan_ai';

  static const _proteinRatio = 0.30;
  static const _carbsRatio = 0.45;
  static const _fatRatio = 0.25;

  Future<void> syncData(DailyNutritionData data) async {
    try {
      await Future.wait([
        HomeWidget.saveWidgetData<int>('kcal_consumed', data.kcalConsumed),
        HomeWidget.saveWidgetData<int>('kcal_goal', data.kcalGoal),
        HomeWidget.saveWidgetData<String>(
            'protein_g', data.proteinG.toStringAsFixed(1)),
        HomeWidget.saveWidgetData<String>(
            'protein_goal_g', data.proteinGoalG.toStringAsFixed(1)),
        HomeWidget.saveWidgetData<String>(
            'carbs_g', data.carbsG.toStringAsFixed(1)),
        HomeWidget.saveWidgetData<String>(
            'carbs_goal_g', data.carbsGoalG.toStringAsFixed(1)),
        HomeWidget.saveWidgetData<String>(
            'fat_g', data.fatG.toStringAsFixed(1)),
        HomeWidget.saveWidgetData<String>(
            'fat_goal_g', data.fatGoalG.toStringAsFixed(1)),
      ]);
      debugPrint('[HomeWidgetService] syncData OK '
          '(kcal=${data.kcalConsumed}/${data.kcalGoal})');
    } catch (e, st) {
      debugPrint('[HomeWidgetService] syncData ERRO: $e\n$st');
    }
  }

  Future<void> updateWidgets() async {
    try {
      await HomeWidget.updateWidget(
        qualifiedAndroidName: '$_pkg.DashboardMediumWidget',
      );
      debugPrint('[HomeWidgetService] updateWidgets OK');
    } catch (e, st) {
      debugPrint('[HomeWidgetService] updateWidgets ERRO: $e\n$st');
    }
  }

  static DailyNutritionData fromDashboard({
    required int kcalConsumed,
    required int kcalGoal,
    required double proteinG,
    required double carbsG,
    required double fatG,
  }) =>
      DailyNutritionData(
        kcalConsumed: kcalConsumed,
        kcalGoal: kcalGoal,
        proteinG: proteinG,
        proteinGoalG: kcalGoal * _proteinRatio / 4,
        carbsG: carbsG,
        carbsGoalG: kcalGoal * _carbsRatio / 4,
        fatG: fatG,
        fatGoalG: kcalGoal * _fatRatio / 9,
      );
}

import '../../../../core/utils/enums.dart';
import '../../../dashboard/domain/entities/meal_entry_entity.dart';

class DayHistory {
  final DateTime date;
  final List<MealEntryEntity> meals;
  final int calorieGoal;

  const DayHistory({
    required this.date,
    required this.meals,
    required this.calorieGoal,
  });

  int get totalCalories =>
      meals.fold<int>(0, (s, m) => s + m.totalCalories.round());
  double get totalProtein =>
      meals.fold<double>(0, (s, m) => s + m.totalProtein);
  double get totalCarbs =>
      meals.fold<double>(0, (s, m) => s + m.totalCarbs);
  double get totalFat =>
      meals.fold<double>(0, (s, m) => s + m.totalFat);
  double get progress =>
      calorieGoal > 0 ? (totalCalories / calorieGoal).clamp(0.0, 1.0) : 0.0;
}

class HistoryState {
  final HistoryStatus status;
  final List<DayHistory> allDays;
  final HistoryFilter filter;
  final String? errorMessage;

  const HistoryState({
    this.status = HistoryStatus.initial,
    this.allDays = const [],
    this.filter = HistoryFilter.week,
    this.errorMessage,
  });

  List<DayHistory> get filteredDays {
    final now = DateTime.now();
    return allDays.where((d) {
      return switch (filter) {
        HistoryFilter.week => now.difference(d.date).inDays <= 7,
        HistoryFilter.month => now.difference(d.date).inDays <= 30,
        HistoryFilter.all => true,
      };
    }).toList();
  }

  HistoryState copyWith({
    HistoryStatus? status,
    List<DayHistory>? allDays,
    HistoryFilter? filter,
    String? errorMessage,
  }) =>
      HistoryState(
        status: status ?? this.status,
        allDays: allDays ?? this.allDays,
        filter: filter ?? this.filter,
        errorMessage: errorMessage,
      );
}

import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal_entry_model.dart';
import 'meal_local_datasource.dart';

const String _kMealsKey = 'meals_data';

@LazySingleton(as: IMealLocalDatasource)
class MealLocalDatasourceImpl implements IMealLocalDatasource {
  final SharedPreferences _prefs;
  const MealLocalDatasourceImpl(this._prefs);

  List<MealEntryModel> _loadAll() {
    final raw = _prefs.getString(_kMealsKey);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list.map((e) => MealEntryModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> _saveAll(List<MealEntryModel> meals) async {
    await _prefs.setString(_kMealsKey, jsonEncode(meals.map((m) => m.toJson()).toList()));
  }

  @override
  Future<List<MealEntryModel>> getMealsByDate(DateTime date) async {
    final all = _loadAll();
    return all.where((m) {
      final t = DateTime.parse(m.timestamp);
      return t.year == date.year && t.month == date.month && t.day == date.day;
    }).toList()
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  }

  @override
  Future<void> addMeal(MealEntryModel meal) async {
    final all = _loadAll()..add(meal);
    await _saveAll(all);
  }

  @override
  Future<void> removeMeal(String mealId) async {
    final all = _loadAll()..removeWhere((m) => m.id == mealId);
    await _saveAll(all);
  }

  @override
  Future<List<DateTime>> getDaysWithMeals() async {
    final all = _loadAll();
    final days = all.map((m) {
      final t = DateTime.parse(m.timestamp);
      return DateTime(t.year, t.month, t.day);
    }).toSet().toList()
      ..sort((a, b) => b.compareTo(a));
    return days;
  }
}

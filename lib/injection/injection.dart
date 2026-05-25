import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/services/home_widget_service.dart';
import '../core/theme/theme_cubit.dart';
import '../features/dashboard/presentation/cubits/dashboard_cubit.dart';
import 'injection.config.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> configureDependencies() async {
  final prefs = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => prefs);

  getIt.init();

  getIt.registerLazySingleton<HomeWidgetService>(() => HomeWidgetService());
  getIt.registerLazySingleton<ThemeCubit>(() => ThemeCubit(getIt()));
  getIt.registerLazySingleton<DashboardCubit>(
    () => DashboardCubit(
      getMeals: getIt(),
      addMeal: getIt(),
      removeMeal: getIt(),
      getProfile: getIt(),
      homeWidget: getIt(),
    ),
  );
}

ThemeMode get currentThemeMode => getIt<ThemeCubit>().state;

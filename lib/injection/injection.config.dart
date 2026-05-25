// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../core/network/dio_client.dart' as _i393;
import '../features/dashboard/data/datasources/meal_local_datasource.dart'
    as _i886;
import '../features/dashboard/data/datasources/meal_local_datasource_impl.dart'
    as _i254;
import '../features/dashboard/data/repositories/meal_repository_impl.dart'
    as _i216;
import '../features/dashboard/domain/repositories/meal_repository.dart'
    as _i172;
import '../features/dashboard/domain/usecases/add_meal_usecase.dart' as _i1;
import '../features/dashboard/domain/usecases/get_daily_meals_usecase.dart'
    as _i510;
import '../features/dashboard/domain/usecases/get_days_with_meals_usecase.dart'
    as _i480;
import '../features/dashboard/domain/usecases/remove_meal_usecase.dart'
    as _i891;
import '../features/onboarding/data/datasources/user_profile_local_datasource.dart'
    as _i286;
import '../features/onboarding/data/datasources/user_profile_local_datasource_impl.dart'
    as _i654;
import '../features/onboarding/data/repositories/user_profile_repository_impl.dart'
    as _i210;
import '../features/onboarding/domain/repositories/user_profile_repository.dart'
    as _i749;
import '../features/onboarding/domain/usecases/calculate_daily_goal_usecase.dart'
    as _i559;
import '../features/onboarding/domain/usecases/get_user_profile_usecase.dart'
    as _i34;
import '../features/onboarding/domain/usecases/save_user_profile_usecase.dart'
    as _i99;
import '../features/scanner/data/datasources/food_remote_datasource.dart'
    as _i115;
import '../features/scanner/data/datasources/gemini_vision_datasource.dart'
    as _i1007;
import '../features/scanner/data/repositories/food_repository_impl.dart'
    as _i530;
import '../features/scanner/domain/repositories/food_repository.dart' as _i761;
import '../features/scanner/domain/usecases/scan_food_usecase.dart' as _i698;

extension GetItInjectableX on _i174.GetIt {
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i559.CalculateDailyGoalUseCase>(
        () => const _i559.CalculateDailyGoalUseCase());
    gh.lazySingleton<_i393.DioClient>(() => _i393.DioClient());
    gh.lazySingleton<_i286.IUserProfileLocalDatasource>(() =>
        _i654.UserProfileLocalDatasourceImpl(gh<_i460.SharedPreferences>()));
    gh.factory<_i115.IFoodRemoteDatasource>(
      () => _i1007.GeminiVisionDatasourceImpl(),
      instanceName: 'remote',
    );
    gh.lazySingleton<_i761.IFoodRepository>(() => _i530.FoodRepositoryImpl(
        gh<_i115.IFoodRemoteDatasource>(instanceName: 'remote')));
    gh.lazySingleton<_i886.IMealLocalDatasource>(
        () => _i254.MealLocalDatasourceImpl(gh<_i460.SharedPreferences>()));
    gh.factory<_i698.ScanFoodUseCase>(
        () => _i698.ScanFoodUseCase(gh<_i761.IFoodRepository>()));
    gh.lazySingleton<_i749.IUserProfileRepository>(() =>
        _i210.UserProfileRepositoryImpl(
            gh<_i286.IUserProfileLocalDatasource>()));
    gh.lazySingleton<_i172.IMealRepository>(
        () => _i216.MealRepositoryImpl(gh<_i886.IMealLocalDatasource>()));
    gh.factory<_i34.GetUserProfileUseCase>(
        () => _i34.GetUserProfileUseCase(gh<_i749.IUserProfileRepository>()));
    gh.factory<_i99.SaveUserProfileUseCase>(
        () => _i99.SaveUserProfileUseCase(gh<_i749.IUserProfileRepository>()));
    gh.factory<_i1.AddMealUseCase>(
        () => _i1.AddMealUseCase(gh<_i172.IMealRepository>()));
    gh.factory<_i510.GetDailyMealsUseCase>(
        () => _i510.GetDailyMealsUseCase(gh<_i172.IMealRepository>()));
    gh.factory<_i480.GetDaysWithMealsUseCase>(
        () => _i480.GetDaysWithMealsUseCase(gh<_i172.IMealRepository>()));
    gh.factory<_i891.RemoveMealUseCase>(
        () => _i891.RemoveMealUseCase(gh<_i172.IMealRepository>()));
    return this;
  }
}

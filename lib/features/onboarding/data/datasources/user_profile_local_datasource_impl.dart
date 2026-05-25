import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/exceptions.dart';
import '../models/user_profile_model.dart';
import 'user_profile_local_datasource.dart';

const String _kProfileKey = 'user_profile';
const String _kOnboardingKey = 'onboarding_done';

@LazySingleton(as: IUserProfileLocalDatasource)
class UserProfileLocalDatasourceImpl implements IUserProfileLocalDatasource {
  final SharedPreferences _prefs;
  const UserProfileLocalDatasourceImpl(this._prefs);

  @override
  Future<UserProfileModel> getProfile() async {
    final jsonStr = _prefs.getString(_kProfileKey);
    if (jsonStr == null) throw const CacheException('Perfil não encontrado.');
    return UserProfileModel.fromJson(
        jsonDecode(jsonStr) as Map<String, dynamic>);
  }

  @override
  Future<void> saveProfile(UserProfileModel model) async =>
      await _prefs.setString(_kProfileKey, jsonEncode(model.toJson()));

  @override
  Future<bool> hasCompletedOnboarding() async =>
      _prefs.getBool(_kOnboardingKey) ?? false;

  @override
  Future<void> setOnboardingDone() async =>
      await _prefs.setBool(_kOnboardingKey, true);
}

import '../models/user_profile_model.dart';

abstract class IUserProfileLocalDatasource {
  Future<UserProfileModel> getProfile();
  Future<void> saveProfile(UserProfileModel model);
  Future<bool> hasCompletedOnboarding();
  Future<void> setOnboardingDone();
}

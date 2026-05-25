import '../../../../core/utils/enums.dart';
import '../../../onboarding/domain/entities/user_profile_entity.dart';

class ProfileState {
  final ProfileStatus status;
  final UserProfileEntity? profile;
  final String? errorMessage;

  const ProfileState({
    this.status = ProfileStatus.initial,
    this.profile,
    this.errorMessage,
  });

  ProfileState copyWith({
    ProfileStatus? status,
    UserProfileEntity? profile,
    String? errorMessage,
  }) =>
      ProfileState(
        status: status ?? this.status,
        profile: profile ?? this.profile,
        errorMessage: errorMessage,
      );
}

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../onboarding/domain/usecases/get_user_profile_usecase.dart';
import '../../../../core/utils/enums.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetUserProfileUseCase _getProfile;

  ProfileCubit({required GetUserProfileUseCase getProfile})
      : _getProfile = getProfile,
        super(const ProfileState());

  Future<void> loadProfile() async {
    emit(state.copyWith(status: ProfileStatus.loading));
    final result = await _getProfile();
    result.fold(
      (failure) => emit(state.copyWith(
        status: ProfileStatus.error,
        errorMessage: failure.message,
      )),
      (profile) => emit(state.copyWith(
        status: ProfileStatus.loaded,
        profile: profile,
      )),
    );
  }
}

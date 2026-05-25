import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user_profile_entity.dart';
import '../repositories/user_profile_repository.dart';

@injectable
class SaveUserProfileUseCase implements UseCase<Unit, UserProfileEntity> {
  final IUserProfileRepository _repository;
  const SaveUserProfileUseCase(this._repository);

  @override
  Future<Either<Failure, Unit>> call(UserProfileEntity params) =>
      _repository.saveProfile(params);
}

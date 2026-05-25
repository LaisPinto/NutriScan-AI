import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_profile_entity.dart';

abstract class IUserProfileRepository {
  Future<Either<Failure, UserProfileEntity>> getProfile();
  Future<Either<Failure, Unit>> saveProfile(UserProfileEntity profile);
  Future<bool> hasCompletedOnboarding();
}

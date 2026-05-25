import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../../domain/repositories/user_profile_repository.dart';
import '../datasources/user_profile_local_datasource.dart';
import '../models/user_profile_model.dart';

@LazySingleton(as: IUserProfileRepository)
class UserProfileRepositoryImpl implements IUserProfileRepository {
  final IUserProfileLocalDatasource _datasource;
  const UserProfileRepositoryImpl(this._datasource);

  @override
  Future<Either<Failure, UserProfileEntity>> getProfile() async {
    try {
      final model = await _datasource.getProfile();
      return Right(model.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (_) {
      return const Left(UnexpectedFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> saveProfile(UserProfileEntity profile) async {
    try {
      await _datasource.saveProfile(UserProfileModel.fromEntity(profile));
      await _datasource.setOnboardingDone();
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (_) {
      return const Left(UnexpectedFailure());
    }
  }

  @override
  Future<bool> hasCompletedOnboarding() => _datasource.hasCompletedOnboarding();
}

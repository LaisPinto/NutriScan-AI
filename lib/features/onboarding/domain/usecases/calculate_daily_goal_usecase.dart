import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/enums.dart';
import '../entities/user_profile_entity.dart';

@injectable
class CalculateDailyGoalUseCase implements UseCase<int, UserProfileEntity> {
  const CalculateDailyGoalUseCase();

  @override
  Future<Either<Failure, int>> call(UserProfileEntity params) async {
    try {
      final tmb = _calculateTMB(params);
      final tdee = (tmb * params.activityLevel.factor).round();
      final goal = tdee + params.goal.calorieAdjustment;
      return Right(goal.clamp(1200, 4000));
    } catch (_) {
      return const Left(UnexpectedFailure('Erro ao calcular meta calórica.'));
    }
  }

  double _calculateTMB(UserProfileEntity p) {
    if (p.sex == Sex.male) {
      return (10 * p.weightKg) + (6.25 * p.heightCm) - (5 * p.age) + 5;
    } else {
      return (10 * p.weightKg) + (6.25 * p.heightCm) - (5 * p.age) - 161;
    }
  }
}

import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Sem conexão com a internet.']);
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Erro no servidor. Tente novamente.']);
}

class TimeoutFailure extends Failure {
  const TimeoutFailure([super.message = 'A requisição demorou muito. Tente novamente.']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Erro ao acessar dados locais.']);
}

class PermissionFailure extends Failure {
  const PermissionFailure([super.message = 'Permissão negada.']);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'Ocorreu um erro inesperado.']);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

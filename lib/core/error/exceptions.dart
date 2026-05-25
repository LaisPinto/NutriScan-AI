class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = 'Sem conexão com a internet.']);
}

class ServerException implements Exception {
  final String message;
  final int? statusCode;
  const ServerException({this.message = 'Erro no servidor.', this.statusCode});
}

class TimeoutException implements Exception {
  final String message;
  const TimeoutException([this.message = 'Tempo de requisição esgotado.']);
}

class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'Erro ao acessar cache local.']);
}

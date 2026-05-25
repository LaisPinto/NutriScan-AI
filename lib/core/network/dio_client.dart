import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../error/exceptions.dart';

@lazySingleton
class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
      ),
    )
      ..interceptors.add(_LogInterceptor())
      ..interceptors.add(_ErrorInterceptor());
  }
}

class _LogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    assert(() {
      return true;
    }());
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    assert(() {
      return true;
    }());
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    assert(() {
      return true;
    }());
    handler.next(err);
  }
}

class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final mapped = switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        _wrap(err, const TimeoutException()),
      DioExceptionType.connectionError =>
        _wrap(err, const NetworkException()),
      DioExceptionType.badResponse =>
        _wrap(
          err,
          ServerException(
            message: _extractMessage(err.response),
            statusCode: err.response?.statusCode,
          ),
        ),
      _ => _wrap(
          err,
          NetworkException(err.message ?? 'Erro de rede desconhecido.'),
        ),
    };
    handler.next(mapped);
  }

  DioException _wrap(DioException original, Exception domainError) =>
      DioException(
        requestOptions: original.requestOptions,
        response: original.response,
        type: DioExceptionType.unknown,
        error: domainError,
        message: original.message,
      );

  String _extractMessage(Response<dynamic>? response) {
    if (response == null) return 'Erro no servidor.';
    try {
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return (data['message'] ?? data['error'])?.toString() ??
            'Erro no servidor. Status: ${response.statusCode}';
      }
    } catch (_) {}
    return 'Erro no servidor. Status: ${response.statusCode}';
  }
}
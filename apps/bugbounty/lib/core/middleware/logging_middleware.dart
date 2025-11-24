import 'package:dio/dio.dart';
import '../utils/logger.dart';

/// Middleware для логирования
class LoggingMiddleware implements RequestMiddleware, ResponseMiddleware, ErrorMiddleware {
  final bool logRequest;
  final bool logResponse;
  final bool logError;

  LoggingMiddleware({
    this.logRequest = true,
    this.logResponse = true,
    this.logError = true,
  });

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (logRequest) {
      AppLogger.d('REQUEST[${options.method}] => PATH: ${options.path}');
      if (options.queryParameters.isNotEmpty) {
        AppLogger.d('Query Parameters: ${options.queryParameters}');
      }
      if (options.data != null) {
        AppLogger.d('Request Body: ${options.data}');
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    if (logResponse) {
      AppLogger.i(
        'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
      );
      AppLogger.d('Response Data: ${response.data}');
    }
    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    if (logError) {
      AppLogger.e(
        'ERROR[${error.response?.statusCode}] => PATH: ${error.requestOptions.path}',
        error,
        error.stackTrace,
      );
      if (error.response != null) {
        AppLogger.e('Error Response: ${error.response?.data}');
      }
    }
    handler.next(error);
  }
}

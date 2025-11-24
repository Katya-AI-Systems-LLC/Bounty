import 'package:dio/dio.dart';
import '../utils/logger.dart';

/// Интерцептор для логирования HTTP запросов
class LoggingInterceptor extends Interceptor {
  final bool logRequest;
  final bool logResponse;
  final bool logError;

  LoggingInterceptor({
    this.logRequest = true,
    this.logResponse = true,
    this.logError = true,
  });

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (logRequest) {
      AppLogger.d(
        'REQUEST[${options.method}] => PATH: ${options.path}',
      );
      if (options.queryParameters.isNotEmpty) {
        AppLogger.d('Query Parameters: ${options.queryParameters}');
      }
      if (options.data != null) {
        AppLogger.d('Request Body: ${options.data}');
      }
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (logResponse) {
      AppLogger.i(
        'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
      );
      AppLogger.d('Response Data: ${response.data}');
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (logError) {
      AppLogger.e(
        'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}',
        err,
        err.stackTrace,
      );
      if (err.response != null) {
        AppLogger.e('Error Response: ${err.response?.data}');
      }
    }
    super.onError(err, handler);
  }
}


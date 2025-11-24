import 'package:dio/dio.dart';
import '../utils/retry_helper.dart';
import '../error/error_handler.dart';

/// Интерцептор для автоматических повторных попыток
class RetryInterceptor extends Interceptor {
  final int maxRetries;
  final Duration retryDelay;
  final bool Function(DioException)? shouldRetry;

  RetryInterceptor({
    this.maxRetries = 3,
    this.retryDelay = const Duration(seconds: 1),
    this.shouldRetry,
  });

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final failure = ErrorHandler.handleError(err);

    // Проверить, нужно ли повторять попытку
    final canRetry = shouldRetry?.call(err) ??
        (err.type == DioExceptionType.connectionTimeout ||
            err.type == DioExceptionType.receiveTimeout ||
            (err.response?.statusCode != null &&
                err.response!.statusCode! >= 500));

    if (!canRetry) {
      return super.onError(err, handler);
    }

    // Выполнить повторную попытку
    try {
      final response = await RetryHelper.retry(
        operation: () => _retryRequest(err.requestOptions),
        maxAttempts: maxRetries,
        delay: retryDelay,
        shouldRetry: (error) => error is DioException && canRetry,
      );

      return handler.resolve(response);
    } catch (e) {
      return super.onError(err, handler);
    }
  }

  Future<Response> _retryRequest(RequestOptions options) async {
    final dio = Dio();
    return await dio.request(
      options.path,
      data: options.data,
      queryParameters: options.queryParameters,
      options: Options(
        method: options.method,
        headers: options.headers,
      ),
    );
  }
}


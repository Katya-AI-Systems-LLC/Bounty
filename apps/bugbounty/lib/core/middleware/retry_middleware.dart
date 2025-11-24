import 'package:dio/dio.dart';
import '../utils/retry_helper.dart';
import '../error/error_handler.dart';

/// Middleware для повторных попыток
class RetryMiddleware implements ErrorMiddleware {
  final int maxRetries;
  final Duration retryDelay;
  final bool Function(DioException)? shouldRetry;

  RetryMiddleware({
    this.maxRetries = 3,
    this.retryDelay = const Duration(seconds: 1),
    this.shouldRetry,
  });

  @override
  Future<void> onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    final failure = ErrorHandler.handleError(error);

    // Проверить, нужно ли повторять попытку
    final canRetry = shouldRetry?.call(error) ??
        (error.type == DioExceptionType.connectionTimeout ||
            error.type == DioExceptionType.receiveTimeout ||
            (error.response?.statusCode != null &&
                error.response!.statusCode! >= 500));

    if (!canRetry) {
      return handler.next(error);
    }

    // Выполнить повторную попытку
    try {
      final response = await RetryHelper.retry(
        operation: () => _retryRequest(error.requestOptions),
        maxAttempts: maxRetries,
        delay: retryDelay,
        shouldRetry: (error) => error is DioException && canRetry,
      );

      return handler.resolve(response);
    } catch (e) {
      return handler.next(error);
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


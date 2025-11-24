import 'package:dio/dio.dart';
import '../error/error_handler.dart';
import '../utils/result.dart';

/// Middleware для обработки ошибок
class ErrorHandlingMiddleware implements ErrorMiddleware {
  @override
  Future<void> onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    // Преобразовать ошибку в Failure
    final failure = ErrorHandler.handleError(error);

    // Создать новый ответ с ошибкой
    final errorResponse = Response(
      requestOptions: error.requestOptions,
      statusCode: failure.code ?? 500,
      statusMessage: failure.message,
      data: {
        'error': failure.message,
        'code': failure.code,
      },
    );

    handler.resolve(errorResponse);
  }
}

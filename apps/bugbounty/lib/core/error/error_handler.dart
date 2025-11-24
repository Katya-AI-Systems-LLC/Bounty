import 'package:dio/dio.dart';
import '../utils/result.dart';
import 'failures.dart';

class ErrorHandler {
  /// Преобразовать исключение в Failure
  static Failure handleError(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    } else if (error is Failure) {
      return error;
    } else {
      return UnknownFailure(
        message: error.toString(),
        originalError: error,
      );
    }
  }

  /// Преобразовать исключение в Result
  static Result<T> handleErrorToResult<T>(dynamic error) {
    final failure = handleError(error);
    return ResultFailure(
      message: failure.message,
      code: failure.code,
      error: failure.originalError,
    );
  }

  /// Обработать Dio ошибки
  static Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkFailure(
          message: 'Connection timeout. Please check your internet connection.',
          code: error.response?.statusCode,
          originalError: error,
        );

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final message = error.response?.data?['message'] as String? ??
            error.response?.statusMessage ??
            'Server error occurred';

        if (statusCode == 401) {
          return AuthFailure(
            message: 'Unauthorized. Please login again.',
            code: statusCode,
            originalError: error,
          );
        } else if (statusCode == 403) {
          return PermissionFailure(
            message: 'Access denied. You don\'t have permission.',
            code: statusCode,
            originalError: error,
          );
        } else if (statusCode != null && statusCode >= 500) {
          return ServerFailure(
            message: 'Server error. Please try again later.',
            code: statusCode,
            originalError: error,
          );
        } else {
          return ServerFailure(
            message: message,
            code: statusCode,
            originalError: error,
          );
        }

      case DioExceptionType.cancel:
        return NetworkFailure(
          message: 'Request was cancelled.',
          originalError: error,
        );

      case DioExceptionType.unknown:
      default:
        if (error.error is FormatException) {
          return ServerFailure(
            message: 'Invalid response format from server.',
            originalError: error,
          );
        }
        return NetworkFailure(
          message: 'Network error. Please check your connection.',
          originalError: error,
        );
    }
  }

  /// Получить пользовательское сообщение об ошибке
  static String getUserMessage(Failure failure) {
    return failure.message;
  }

  /// Проверить, является ли ошибка сетевой
  static bool isNetworkError(Failure failure) {
    return failure is NetworkFailure;
  }

  /// Проверить, является ли ошибка авторизационной
  static bool isAuthError(Failure failure) {
    return failure is AuthFailure;
  }

  /// Проверить, является ли ошибка серверной
  static bool isServerError(Failure failure) {
    return failure is ServerFailure;
  }
}


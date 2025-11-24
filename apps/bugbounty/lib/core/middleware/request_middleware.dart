import 'package:dio/dio.dart';

/// Middleware для обработки запросов
abstract class RequestMiddleware {
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler);
}

/// Middleware для обработки ответов
abstract class ResponseMiddleware {
  Future<void> onResponse(Response response, ResponseInterceptorHandler handler);
}

/// Middleware для обработки ошибок
abstract class ErrorMiddleware {
  Future<void> onError(DioException error, ErrorInterceptorHandler handler);
}

/// Композитный middleware
class CompositeMiddleware {
  final List<RequestMiddleware> requestMiddlewares = [];
  final List<ResponseMiddleware> responseMiddlewares = [];
  final List<ErrorMiddleware> errorMiddlewares = [];

  void addRequestMiddleware(RequestMiddleware middleware) {
    requestMiddlewares.add(middleware);
  }

  void addResponseMiddleware(ResponseMiddleware middleware) {
    responseMiddlewares.add(middleware);
  }

  void addErrorMiddleware(ErrorMiddleware middleware) {
    errorMiddlewares.add(middleware);
  }

  Future<void> handleRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    for (final middleware in requestMiddlewares) {
      await middleware.onRequest(options, handler);
    }
  }

  Future<void> handleResponse(Response response, ResponseInterceptorHandler handler) async {
    for (final middleware in responseMiddlewares) {
      await middleware.onResponse(response, handler);
    }
  }

  Future<void> handleError(DioException error, ErrorInterceptorHandler handler) async {
    for (final middleware in errorMiddlewares) {
      await middleware.onError(error, handler);
    }
  }
}


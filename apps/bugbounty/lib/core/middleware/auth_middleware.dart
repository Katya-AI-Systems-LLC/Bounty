import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Middleware для авторизации
class AuthMiddleware implements RequestMiddleware, ErrorMiddleware {
  final FlutterSecureStorage _storage;
  final String _tokenKey;
  final String _refreshTokenKey;

  AuthMiddleware(
    this._storage, {
    String tokenKey = 'auth_token',
    String refreshTokenKey = 'refresh_token',
  })  : _tokenKey = tokenKey,
        _refreshTokenKey = refreshTokenKey;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Добавить токен авторизации
    final token = await _storage.read(key: _tokenKey);
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    // Если получили 401, попытаться обновить токен
    if (error.response?.statusCode == 401) {
      final refreshed = await _refreshToken();
      if (refreshed) {
        // Повторить запрос с новым токеном
        final token = await _storage.read(key: _tokenKey);
        if (token != null) {
          error.requestOptions.headers['Authorization'] = 'Bearer $token';
          // TODO: Повторить запрос
        }
      } else {
        // Очистить токены и перенаправить на логин
        await _storage.delete(key: _tokenKey);
        await _storage.delete(key: _refreshTokenKey);
      }
    }

    handler.next(error);
  }

  Future<bool> _refreshToken() async {
    // TODO: Реализовать обновление токена
    return false;
  }
}


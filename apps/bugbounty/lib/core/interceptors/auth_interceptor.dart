import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Интерцептор для добавления токена авторизации
class AuthInterceptor extends Interceptor {
  final FlutterSecureStorage _storage;
  final String _tokenKey;

  AuthInterceptor(
    this._storage, {
    String tokenKey = 'auth_token',
  }) : _tokenKey = tokenKey;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storage.read(key: _tokenKey);
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Если получили 401, очистить токен
    if (err.response?.statusCode == 401) {
      await _storage.delete(key: _tokenKey);
    }
    super.onError(err, handler);
  }
}


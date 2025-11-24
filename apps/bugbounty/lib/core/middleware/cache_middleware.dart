import 'package:dio/dio.dart';
import '../cache/cache_manager.dart';
import '../utils/result.dart';

/// Middleware для кеширования запросов
class CacheMiddleware implements RequestMiddleware, ResponseMiddleware {
  final CacheManager _cacheManager;
  final Duration _defaultCacheDuration;
  final Set<String> _cacheableMethods;

  CacheMiddleware(
    this._cacheManager, {
    Duration? defaultCacheDuration,
    Set<String>? cacheableMethods,
  })  : _defaultCacheDuration = defaultCacheDuration ?? const Duration(hours: 1),
        _cacheableMethods = cacheableMethods ?? {'GET'};

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Проверить, можно ли кешировать запрос
    if (!_cacheableMethods.contains(options.method)) {
      return handler.next(options);
    }

    // Проверить, есть ли данные в кеше
    final cacheKey = _getCacheKey(options);
    final cached = _cacheManager.get<Response>(cacheKey);

    if (cached.isSuccess && cached.dataOrNull != null) {
      // Вернуть кешированный ответ
      return handler.resolve(cached.dataOrNull!);
    }

    // Продолжить запрос
    handler.next(options);
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    // Сохранить ответ в кеш
    if (_cacheableMethods.contains(response.requestOptions.method)) {
      final cacheKey = _getCacheKey(response.requestOptions);
      await _cacheManager.save(
        key: cacheKey,
        data: response,
        expiration: _defaultCacheDuration,
      );
    }

    handler.next(response);
  }

  String _getCacheKey(RequestOptions options) {
    return '${options.method}:${options.uri}';
  }
}


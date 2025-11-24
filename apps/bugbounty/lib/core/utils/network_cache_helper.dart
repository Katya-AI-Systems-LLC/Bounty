import 'package:dio/dio.dart';
import '../cache/cache_manager.dart';
import '../utils/result.dart';

/// Помощник для кеширования сетевых запросов
class NetworkCacheHelper {
  final CacheManager _cacheManager;
  final Duration _defaultCacheDuration;

  NetworkCacheHelper(
    this._cacheManager, {
    Duration? defaultCacheDuration,
  }) : _defaultCacheDuration = defaultCacheDuration ?? const Duration(hours: 1);

  /// Получить данные из кеша или выполнить запрос
  Future<Result<T>> getCachedOrFetch<T>({
    required String cacheKey,
    required Future<T> Function() fetchFunction,
    Duration? cacheDuration,
    bool forceRefresh = false,
  }) async {
    // Если не требуется принудительное обновление, проверить кеш
    if (!forceRefresh) {
      final cached = _cacheManager.get<T>(cacheKey);
      if (cached.isSuccess && cached.dataOrNull != null) {
        return cached;
      }
    }

    // Выполнить запрос
    final result = await tryCatch(fetchFunction);

    // Сохранить в кеш при успехе
    if (result.isSuccess && result.dataOrNull != null) {
      await _cacheManager.save(
        key: cacheKey,
        data: result.dataOrNull!,
        expiration: cacheDuration ?? _defaultCacheDuration,
      );
    }

    return result;
  }

  /// Очистить кеш для ключа
  Future<Result<void>> clearCache(String key) async {
    return await _cacheManager.delete(key);
  }

  /// Очистить весь кеш
  Future<Result<void>> clearAllCache() async {
    return await _cacheManager.clear();
  }
}


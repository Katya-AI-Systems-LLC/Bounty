import '../cache/cache_manager.dart';
import '../utils/result.dart';

/// Mixin для кешируемых объектов
mixin CacheableMixin {
  String get cacheKey;

  /// Сохранить в кеш
  Future<Result<void>> saveToCache(
    CacheManager cacheManager,
    dynamic data, {
    Duration? expiration,
  }) async {
    return await cacheManager.save(
      key: cacheKey,
      data: data,
      expiration: expiration,
    );
  }

  /// Загрузить из кеша
  Result<T?> loadFromCache<T>(CacheManager cacheManager) {
    return cacheManager.get<T>(cacheKey);
  }

  /// Удалить из кеша
  Future<Result<void>> removeFromCache(CacheManager cacheManager) async {
    return await cacheManager.delete(cacheKey);
  }
}


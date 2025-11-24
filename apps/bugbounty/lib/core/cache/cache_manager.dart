import 'package:hive/hive.dart';
import '../utils/result.dart';

/// Менеджер кеша для управления данными в Hive
class CacheManager {
  final Box<Map> _box;
  final Duration _defaultExpiration;

  CacheManager(
    this._box, {
    Duration? defaultExpiration,
  }) : _defaultExpiration = defaultExpiration ?? const Duration(hours: 1);

  /// Сохранить данные в кеш
  Future<Result<void>> save<T>({
    required String key,
    required T data,
    Duration? expiration,
  }) async {
    try {
      final expirationTime = DateTime.now()
          .add(expiration ?? _defaultExpiration)
          .toIso8601String();

      await _box.put(key, {
        'data': data,
        'expiration': expirationTime,
        'cachedAt': DateTime.now().toIso8601String(),
      });

      return success(null);
    } catch (e) {
      return failure(
        'Failed to save to cache: ${e.toString()}',
        error: e,
      );
    }
  }

  /// Получить данные из кеша
  Result<T?> get<T>(String key) {
    try {
      final cached = _box.get(key);
      if (cached == null) {
        return success(null);
      }

      final expirationStr = cached['expiration'] as String?;
      if (expirationStr != null) {
        final expiration = DateTime.parse(expirationStr);
        if (DateTime.now().isAfter(expiration)) {
          _box.delete(key);
          return success(null);
        }
      }

      return success(cached['data'] as T?);
    } catch (e) {
      return failure(
        'Failed to get from cache: ${e.toString()}',
        error: e,
      );
    }
  }

  /// Удалить данные из кеша
  Future<Result<void>> delete(String key) async {
    try {
      await _box.delete(key);
      return success(null);
    } catch (e) {
      return failure(
        'Failed to delete from cache: ${e.toString()}',
        error: e,
      );
    }
  }

  /// Очистить весь кеш
  Future<Result<void>> clear() async {
    try {
      await _box.clear();
      return success(null);
    } catch (e) {
      return failure(
        'Failed to clear cache: ${e.toString()}',
        error: e,
      );
    }
  }

  /// Проверить, существует ли ключ в кеше
  bool containsKey(String key) {
    return _box.containsKey(key);
  }

  /// Получить все ключи
  List<String> getAllKeys() {
    return _box.keys.cast<String>().toList();
  }

  /// Очистить истекшие записи
  Future<Result<int>> clearExpired() async {
    try {
      int cleared = 0;
      final now = DateTime.now();

      for (final key in _box.keys) {
        final cached = _box.get(key);
        if (cached != null) {
          final expirationStr = cached['expiration'] as String?;
          if (expirationStr != null) {
            final expiration = DateTime.parse(expirationStr);
            if (now.isAfter(expiration)) {
              await _box.delete(key);
              cleared++;
            }
          }
        }
      }

      return success(cleared);
    } catch (e) {
      return failure(
        'Failed to clear expired cache: ${e.toString()}',
        error: e,
      );
    }
  }
}


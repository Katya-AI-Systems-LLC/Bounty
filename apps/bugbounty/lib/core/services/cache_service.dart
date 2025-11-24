import 'dart:async';
import '../utils/result.dart';
import '../cache/cache_manager.dart';

/// Продвинутый сервис кэширования
class CacheService {
  final CacheManager _cacheManager;
  final Map<String, DateTime> _cacheTimestamps = {};
  Timer? _cleanupTimer;

  CacheService({
    required CacheManager cacheManager,
  }) : _cacheManager = cacheManager;

  /// Инициализация сервиса
  Future<void> initialize() {
    // Настроить периодическую очистку кэша
    _cleanupTimer = Timer.periodic(const Duration(hours: 1), (_) {
      cleanupExpired();
    });
  }

  /// Получить данные из кэша
  Future<Result<T?>> get<T>({
    required String key,
    Duration? maxAge,
  }) async {
    try {
      final data = await _cacheManager.get<T>(key);
      
      if (data == null) {
        return success(null);
      }

      // Проверить возраст кэша
      if (maxAge != null) {
        final timestamp = _cacheTimestamps[key];
        if (timestamp != null) {
          final age = DateTime.now().difference(timestamp);
          if (age > maxAge) {
            await _cacheManager.remove(key);
            _cacheTimestamps.remove(key);
            return success(null);
          }
        }
      }

      return success(data);
    } catch (e) {
      return failure('Failed to get from cache: ${e.toString()}');
    }
  }

  /// Сохранить данные в кэш
  Future<Result<void>> set<T>({
    required String key,
    required T value,
    Duration? expiration,
  }) async {
    try {
      await _cacheManager.set(key, value, duration: expiration);
      _cacheTimestamps[key] = DateTime.now();
      return success(null);
    } catch (e) {
      return failure('Failed to set cache: ${e.toString()}');
    }
  }

  /// Удалить данные из кэша
  Future<Result<void>> remove(String key) async {
    try {
      await _cacheManager.remove(key);
      _cacheTimestamps.remove(key);
      return success(null);
    } catch (e) {
      return failure('Failed to remove from cache: ${e.toString()}');
    }
  }

  /// Очистить весь кэш
  Future<Result<void>> clear() async {
    try {
      await _cacheManager.clear();
      _cacheTimestamps.clear();
      return success(null);
    } catch (e) {
      return failure('Failed to clear cache: ${e.toString()}');
    }
  }

  /// Получить или вычислить значение
  Future<Result<T>> getOrCompute<T>({
    required String key,
    required Future<T> Function() compute,
    Duration? maxAge,
  }) async {
    final cached = await get<T>(key: key, maxAge: maxAge);
    if (cached.isSuccess && cached.dataOrNull != null) {
      return success(cached.dataOrNull!);
    }

    try {
      final value = await compute();
      await set(key: key, value: value);
      return success(value);
    } catch (e) {
      return failure('Failed to compute value: ${e.toString()}');
    }
  }

  /// Инвалидировать кэш по паттерну
  Future<Result<void>> invalidatePattern(String pattern) async {
    try {
      // Здесь должна быть логика поиска ключей по паттерну
      // и их удаления
      return success(null);
    } catch (e) {
      return failure('Failed to invalidate pattern: ${e.toString()}');
    }
  }

  /// Очистить истекшие записи
  Future<void> cleanupExpired() async {
    final now = DateTime.now();
    final expiredKeys = <String>[];

    for (final entry in _cacheTimestamps.entries) {
      // Предполагаем, что записи старше 7 дней истекли
      final age = now.difference(entry.value);
      if (age > const Duration(days: 7)) {
        expiredKeys.add(entry.key);
      }
    }

    for (final key in expiredKeys) {
      await _cacheManager.remove(key);
      _cacheTimestamps.remove(key);
    }
  }

  /// Получить статистику кэша
  Map<String, dynamic> getStats() {
    return {
      'total_entries': _cacheTimestamps.length,
      'oldest_entry': _cacheTimestamps.values.isNotEmpty
          ? _cacheTimestamps.values.reduce((a, b) => a.isBefore(b) ? a : b).toIso8601String()
          : null,
      'newest_entry': _cacheTimestamps.values.isNotEmpty
          ? _cacheTimestamps.values.reduce((a, b) => a.isAfter(b) ? a : b).toIso8601String()
          : null,
    };
  }

  /// Очистка ресурсов
  void dispose() {
    _cleanupTimer?.cancel();
  }
}


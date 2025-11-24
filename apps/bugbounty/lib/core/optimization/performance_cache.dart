import 'dart:async';
import 'package:flutter/foundation.dart';

/// Кэш для оптимизации производительности
class PerformanceCache {
  static final PerformanceCache _instance = PerformanceCache._internal();
  factory PerformanceCache() => _instance;
  PerformanceCache._internal();

  final Map<String, _CacheEntry> _cache = {};
  Timer? _cleanupTimer;

  /// Получить значение из кэша
  T? get<T>(String key) {
    final entry = _cache[key];
    if (entry == null) return null;

    if (entry.isExpired) {
      _cache.remove(key);
      return null;
    }

    return entry.value as T?;
  }

  /// Сохранить значение в кэш
  void set<T>(String key, T value, {Duration? ttl}) {
    _cache[key] = _CacheEntry(
      value: value,
      expiresAt: ttl != null ? DateTime.now().add(ttl) : null,
    );

    _startCleanupTimer();
  }

  /// Проверить наличие ключа
  bool containsKey(String key) {
    final entry = _cache[key];
    if (entry == null) return false;
    if (entry.isExpired) {
      _cache.remove(key);
      return false;
    }
    return true;
  }

  /// Удалить значение
  void remove(String key) {
    _cache.remove(key);
  }

  /// Очистить весь кэш
  void clear() {
    _cache.clear();
  }

  /// Очистить истекшие записи
  void clearExpired() {
    final now = DateTime.now();
    _cache.removeWhere((key, entry) => entry.isExpired);
  }

  /// Получить размер кэша
  int get size => _cache.length;

  /// Запустить таймер очистки
  void _startCleanupTimer() {
    _cleanupTimer?.cancel();
    _cleanupTimer = Timer.periodic(const Duration(minutes: 5), (_) {
      clearExpired();
    });
  }

  /// Очистить ресурсы
  void dispose() {
    _cleanupTimer?.cancel();
    clear();
  }
}

class _CacheEntry {
  final dynamic value;
  final DateTime? expiresAt;

  _CacheEntry({
    required this.value,
    this.expiresAt,
  });

  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }
}

/// Мемоизация функции
T Function(A) memoize<A, T>(T Function(A) function) {
  final cache = <A, T>{};
  return (A arg) {
    if (cache.containsKey(arg)) {
      return cache[arg]!;
    }
    final result = function(arg);
    cache[arg] = result;
    return result;
  };
}

/// Мемоизация асинхронной функции
Future<T> Function(A) memoizeAsync<A, T>(
  Future<T> Function(A) function, {
  Duration? ttl,
}) {
  final cache = <A, _AsyncCacheEntry<T>>{};
  return (A arg) async {
    final entry = cache[arg];
    if (entry != null && !entry.isExpired) {
      return entry.value;
    }

    final result = await function(arg);
    cache[arg] = _AsyncCacheEntry(
      value: result,
      expiresAt: ttl != null ? DateTime.now().add(ttl) : null,
    );

    return result;
  };
}

class _AsyncCacheEntry<T> {
  final T value;
  final DateTime? expiresAt;

  _AsyncCacheEntry({
    required this.value,
    this.expiresAt,
  });

  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }
}


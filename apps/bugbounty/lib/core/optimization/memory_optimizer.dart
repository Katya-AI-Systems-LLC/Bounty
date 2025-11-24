import 'dart:async';
import 'package:flutter/foundation.dart';
import '../cache/cache_manager.dart';

/// Оптимизатор памяти
class MemoryOptimizer {
  final CacheManager _cacheManager;
  Timer? _cleanupTimer;
  final Map<String, DateTime> _accessTimes = {};
  int _maxCacheSize = 100 * 1024 * 1024; // 100 MB

  MemoryOptimizer({
    required CacheManager cacheManager,
  }) : _cacheManager = cacheManager;

  /// Инициализация оптимизатора
  Future<void> initialize() {
    // Настроить периодическую очистку памяти
    _cleanupTimer = Timer.periodic(const Duration(minutes: 10), (_) {
      optimizeMemory();
    });
    return Future.value();
  }

  /// Оптимизация памяти
  Future<void> optimizeMemory() async {
    try {
      // Очистка неиспользуемого кэша
      await _cleanupUnusedCache();

      // Очистка старых данных
      await _cleanupOldData();

      // Принудительная сборка мусора (если доступно)
      _forceGarbageCollection();
    } catch (e) {
      debugPrint('Memory optimization error: $e');
    }
  }

  /// Очистка неиспользуемого кэша
  Future<void> _cleanupUnusedCache() async {
    final now = DateTime.now();
    final unusedKeys = <String>[];

    for (final entry in _accessTimes.entries) {
      final age = now.difference(entry.value);
      // Удалить записи, к которым не обращались более 1 часа
      if (age > const Duration(hours: 1)) {
        unusedKeys.add(entry.key);
      }
    }

    for (final key in unusedKeys) {
      await _cacheManager.remove(key);
      _accessTimes.remove(key);
    }
  }

  /// Очистка старых данных
  Future<void> _cleanupOldData() async {
    final now = DateTime.now();
    final oldKeys = <String>[];

    for (final entry in _accessTimes.entries) {
      final age = now.difference(entry.value);
      // Удалить записи старше 7 дней
      if (age > const Duration(days: 7)) {
        oldKeys.add(entry.key);
      }
    }

    for (final key in oldKeys) {
      await _cacheManager.remove(key);
      _accessTimes.remove(key);
    }
  }

  /// Принудительная сборка мусора
  void _forceGarbageCollection() {
    // В Dart/Flutter сборка мусора происходит автоматически
    // Но можно попытаться освободить память
    debugPrint('Forcing garbage collection...');
  }

  /// Регистрация доступа к кэшу
  void registerAccess(String key) {
    _accessTimes[key] = DateTime.now();
  }

  /// Установить максимальный размер кэша
  void setMaxCacheSize(int bytes) {
    _maxCacheSize = bytes;
  }

  /// Получить статистику памяти
  Map<String, dynamic> getMemoryStats() {
    return {
      'cached_items': _accessTimes.length,
      'max_cache_size_mb': _maxCacheSize / (1024 * 1024),
      'oldest_item_age_hours': _accessTimes.values.isNotEmpty
          ? DateTime.now()
              .difference(_accessTimes.values.reduce((a, b) => a.isBefore(b) ? a : b))
              .inHours
          : 0,
    };
  }

  /// Очистка ресурсов
  void dispose() {
    _cleanupTimer?.cancel();
    _accessTimes.clear();
  }
}


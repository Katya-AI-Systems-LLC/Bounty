import 'package:flutter/widgets.dart';

/// Кэш для виджетов
class WidgetCache {
  static final WidgetCache _instance = WidgetCache._internal();
  factory WidgetCache() => _instance;
  WidgetCache._internal();

  final Map<String, Widget> _cache = {};
  final Map<String, DateTime> _timestamps = {};

  /// Получить виджет из кэша
  Widget? get(String key) {
    return _cache[key];
  }

  /// Сохранить виджет в кэш
  void set(String key, Widget widget) {
    _cache[key] = widget;
    _timestamps[key] = DateTime.now();
  }

  /// Проверить наличие виджета
  bool contains(String key) {
    return _cache.containsKey(key);
  }

  /// Удалить виджет
  void remove(String key) {
    _cache.remove(key);
    _timestamps.remove(key);
  }

  /// Очистить весь кэш
  void clear() {
    _cache.clear();
    _timestamps.clear();
  }

  /// Очистить старые виджеты (старше указанного времени)
  void clearOld(Duration maxAge) {
    final now = DateTime.now();
    final keysToRemove = <String>[];

    _timestamps.forEach((key, timestamp) {
      if (now.difference(timestamp) > maxAge) {
        keysToRemove.add(key);
      }
    });

    for (final key in keysToRemove) {
      remove(key);
    }
  }

  /// Получить размер кэша
  int get size => _cache.length;
}

/// Виджет с кэшированием
class CachedWidget extends StatelessWidget {
  final String cacheKey;
  final Widget Function() builder;
  final bool useCache;

  const CachedWidget({
    super.key,
    required this.cacheKey,
    required this.builder,
    this.useCache = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!useCache) {
      return builder();
    }

    final cache = WidgetCache();
    if (cache.contains(cacheKey)) {
      return cache.get(cacheKey)!;
    }

    final widget = builder();
    cache.set(cacheKey, widget);
    return widget;
  }
}


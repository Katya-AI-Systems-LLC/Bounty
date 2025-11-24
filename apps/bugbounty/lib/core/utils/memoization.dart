/// Мемоизация для кеширования результатов функций
class Memoization {
  static final Map<String, dynamic> _cache = {};

  /// Мемоизировать функцию с одним параметром
  static R Function(T) memoize1<T, R>(R Function(T) function) {
    return (T arg) {
      final key = '$function-$arg';
      if (_cache.containsKey(key)) {
        return _cache[key] as R;
      }
      final result = function(arg);
      _cache[key] = result;
      return result;
    };
  }

  /// Мемоизировать функцию с двумя параметрами
  static R Function(T1, T2) memoize2<T1, T2, R>(
    R Function(T1, T2) function,
  ) {
    return (T1 arg1, T2 arg2) {
      final key = '$function-$arg1-$arg2';
      if (_cache.containsKey(key)) {
        return _cache[key] as R;
      }
      final result = function(arg1, arg2);
      _cache[key] = result;
      return result;
    };
  }

  /// Очистить кеш мемоизации
  static void clearCache() {
    _cache.clear();
  }

  /// Удалить конкретный ключ из кеша
  static void removeFromCache(String key) {
    _cache.remove(key);
  }
}


import 'dart:collection';

/// LRU (Least Recently Used) кеш
class LRUCache<K, V> {
  final int maxSize;
  final LinkedHashMap<K, V> _cache = LinkedHashMap();

  LRUCache({required this.maxSize});

  /// Получить значение
  V? get(K key) {
    final value = _cache.remove(key);
    if (value != null) {
      _cache[key] = value; // Переместить в конец (самый недавно использованный)
    }
    return value;
  }

  /// Установить значение
  void put(K key, V value) {
    if (_cache.containsKey(key)) {
      _cache.remove(key);
    } else if (_cache.length >= maxSize) {
      _cache.remove(_cache.keys.first); // Удалить самый старый
    }
    _cache[key] = value;
  }

  /// Удалить значение
  void remove(K key) {
    _cache.remove(key);
  }

  /// Очистить кеш
  void clear() {
    _cache.clear();
  }

  /// Получить размер
  int get size => _cache.length;

  /// Проверить, содержит ли ключ
  bool containsKey(K key) => _cache.containsKey(key);

  /// Получить все ключи
  Iterable<K> get keys => _cache.keys;

  /// Получить все значения
  Iterable<V> get values => _cache.values;
}


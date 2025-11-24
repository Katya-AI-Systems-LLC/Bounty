/// Расширенные утилиты для работы с Map
class MapUtilsAdvanced {
  /// Получить значение по ключу с дефолтным значением
  static T getOrDefault<T>(Map<String, dynamic> map, String key, T defaultValue) {
    final value = map[key];
    if (value is T) {
      return value;
    }
    return defaultValue;
  }

  /// Получить значение по ключу или null
  static T? getOrNull<T>(Map<String, dynamic> map, String key) {
    final value = map[key];
    if (value is T) {
      return value;
    }
    return null;
  }

  /// Получить значение по пути (например, "user.name")
  static dynamic getValueByPath(Map<String, dynamic> map, String path) {
    final keys = path.split('.');
    dynamic value = map;

    for (final key in keys) {
      if (value is Map<String, dynamic>) {
        value = value[key];
      } else {
        return null;
      }
    }

    return value;
  }

  /// Установить значение по пути
  static void setValueByPath(Map<String, dynamic> map, String path, dynamic value) {
    final keys = path.split('.');
    dynamic current = map;

    for (int i = 0; i < keys.length - 1; i++) {
      final key = keys[i];
      if (current[key] is! Map<String, dynamic>) {
        current[key] = <String, dynamic>{};
      }
      current = current[key];
    }

    current[keys.last] = value;
  }

  /// Удалить значение по пути
  static void removeValueByPath(Map<String, dynamic> map, String path) {
    final keys = path.split('.');
    dynamic current = map;

    for (int i = 0; i < keys.length - 1; i++) {
      final key = keys[i];
      if (current[key] is! Map<String, dynamic>) {
        return;
      }
      current = current[key];
    }

    current.remove(keys.last);
  }

  /// Проверить существование пути
  static bool hasPath(Map<String, dynamic> map, String path) {
    return getValueByPath(map, path) != null;
  }

  /// Объединить два Map
  static Map<String, dynamic> merge(
    Map<String, dynamic> map1,
    Map<String, dynamic> map2,
  ) {
    final result = Map<String, dynamic>.from(map1);
    map2.forEach((key, value) {
      if (value is Map<String, dynamic> && result[key] is Map<String, dynamic>) {
        result[key] = merge(result[key] as Map<String, dynamic>, value);
      } else {
        result[key] = value;
      }
    });
    return result;
  }

  /// Фильтровать по ключам
  static Map<String, dynamic> filterKeys(
    Map<String, dynamic> map,
    List<String> allowedKeys,
  ) {
    final result = <String, dynamic>{};
    map.forEach((key, value) {
      if (allowedKeys.contains(key)) {
        result[key] = value;
      }
    });
    return result;
  }

  /// Фильтровать по значениям
  static Map<String, dynamic> filterValues(
    Map<String, dynamic> map,
    bool Function(dynamic) test,
  ) {
    final result = <String, dynamic>{};
    map.forEach((key, value) {
      if (test(value)) {
        result[key] = value;
      }
    });
    return result;
  }

  /// Преобразовать в плоскую структуру
  static Map<String, dynamic> flatten(Map<String, dynamic> map, {String prefix = ''}) {
    final result = <String, dynamic>{};
    map.forEach((key, value) {
      final fullKey = prefix.isEmpty ? key : '$prefix.$key';
      if (value is Map<String, dynamic>) {
        result.addAll(flatten(value, prefix: fullKey));
      } else {
        result[fullKey] = value;
      }
    });
    return result;
  }

  /// Преобразовать плоскую структуру в вложенную
  static Map<String, dynamic> unflatten(Map<String, dynamic> flatMap) {
    final result = <String, dynamic>{};
    flatMap.forEach((key, value) {
      setValueByPath(result, key, value);
    });
    return result;
  }

  /// Клонировать Map
  static Map<String, dynamic> clone(Map<String, dynamic> map) {
    return Map<String, dynamic>.from(map);
  }

  /// Глубокое клонирование
  static Map<String, dynamic> deepClone(Map<String, dynamic> map) {
    final result = <String, dynamic>{};
    map.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        result[key] = deepClone(value);
      } else if (value is List) {
        result[key] = List.from(value);
      } else {
        result[key] = value;
      }
    });
    return result;
  }

  /// Инвертировать Map (ключи становятся значениями)
  static Map<dynamic, String> invert(Map<String, dynamic> map) {
    final result = <dynamic, String>{};
    map.forEach((key, value) {
      result[value] = key;
    });
    return result;
  }

  /// Получить все ключи рекурсивно
  static List<String> getAllKeys(Map<String, dynamic> map, {String prefix = ''}) {
    final keys = <String>[];
    map.forEach((key, value) {
      final fullKey = prefix.isEmpty ? key : '$prefix.$key';
      keys.add(fullKey);
      if (value is Map<String, dynamic>) {
        keys.addAll(getAllKeys(value, prefix: fullKey));
      }
    });
    return keys;
  }

  /// Получить все значения
  static List<dynamic> getAllValues(Map<String, dynamic> map) {
    final values = <dynamic>[];
    map.forEach((key, value) {
      values.add(value);
      if (value is Map<String, dynamic>) {
        values.addAll(getAllValues(value));
      }
    });
    return values;
  }

  /// Сравнить два Map
  static bool areEqual(Map<String, dynamic> map1, Map<String, dynamic> map2) {
    if (map1.length != map2.length) return false;

    for (final key in map1.keys) {
      if (!map2.containsKey(key)) return false;
      if (map1[key] != map2[key]) return false;
    }

    return true;
  }

  /// Глубокое сравнение
  static bool deepEqual(Map<String, dynamic> map1, Map<String, dynamic> map2) {
    if (map1.length != map2.length) return false;

    for (final key in map1.keys) {
      if (!map2.containsKey(key)) return false;

      final value1 = map1[key];
      final value2 = map2[key];

      if (value1 is Map<String, dynamic> && value2 is Map<String, dynamic>) {
        if (!deepEqual(value1, value2)) return false;
      } else if (value1 != value2) {
        return false;
      }
    }

    return true;
  }

  /// Преобразовать Map в список пар ключ-значение
  static List<MapEntry<String, dynamic>> toEntries(Map<String, dynamic> map) {
    return map.entries.toList();
  }

  /// Преобразовать список пар в Map
  static Map<String, dynamic> fromEntries(List<MapEntry<String, dynamic>> entries) {
    final result = <String, dynamic>{};
    for (final entry in entries) {
      result[entry.key] = entry.value;
    }
    return result;
  }

  /// Сортировать по ключам
  static Map<String, dynamic> sortByKeys(Map<String, dynamic> map) {
    final sortedKeys = map.keys.toList()..sort();
    final result = <String, dynamic>{};
    for (final key in sortedKeys) {
      result[key] = map[key];
    }
    return result;
  }

  /// Сортировать по значениям
  static Map<String, dynamic> sortByValues(Map<String, dynamic> map) {
    final entries = map.entries.toList();
    entries.sort((a, b) {
      if (a.value is Comparable && b.value is Comparable) {
        return (a.value as Comparable).compareTo(b.value as Comparable);
      }
      return a.value.toString().compareTo(b.value.toString());
    });
    return fromEntries(entries);
  }

  /// Группировать список по ключу
  static Map<K, List<T>> groupBy<T, K>(
    List<T> list,
    K Function(T) keySelector,
  ) {
    final map = <K, List<T>>{};
    for (final item in list) {
      final key = keySelector(item);
      map.putIfAbsent(key, () => []).add(item);
    }
    return map;
  }

  /// Подсчитать количество элементов по значению
  static Map<dynamic, int> countByValue(Map<String, dynamic> map) {
    final counts = <dynamic, int>{};
    map.forEach((key, value) {
      counts[value] = (counts[value] ?? 0) + 1;
    });
    return counts;
  }
}


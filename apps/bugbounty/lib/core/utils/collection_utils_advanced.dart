/// Расширенные утилиты для работы с коллекциями
class CollectionUtilsAdvanced {
  /// Объединить несколько списков
  static List<T> combine<T>(List<List<T>> lists) {
    return lists.expand((list) => list).toList();
  }

  /// Разделить список на части
  static List<List<T>> partition<T>(List<T> list, int size) {
    final result = <List<T>>[];
    for (int i = 0; i < list.length; i += size) {
      result.add(list.sublist(
        i,
        i + size > list.length ? list.length : i + size,
      ));
    }
    return result;
  }

  /// Получить уникальные элементы
  static List<T> unique<T>(List<T> list) {
    return list.toSet().toList();
  }

  /// Получить уникальные элементы по ключу
  static List<T> uniqueBy<T, K>(List<T> list, K Function(T) keySelector) {
    final seen = <K>{};
    return list.where((item) => seen.add(keySelector(item))).toList();
  }

  /// Группировать по ключу
  static Map<K, List<T>> groupBy<T, K>(List<T> list, K Function(T) keySelector) {
    final map = <K, List<T>>{};
    for (final item in list) {
      final key = keySelector(item);
      map.putIfAbsent(key, () => []).add(item);
    }
    return map;
  }

  /// Сортировать по ключу
  static List<T> sortBy<T, K extends Comparable<K>>(
    List<T> list,
    K Function(T) keySelector, {
    bool ascending = true,
  }) {
    final sorted = List<T>.from(list);
    sorted.sort((a, b) {
      final keyA = keySelector(a);
      final keyB = keySelector(b);
      return ascending ? keyA.compareTo(keyB) : keyB.compareTo(keyA);
    });
    return sorted;
  }

  /// Перемешать
  static List<T> shuffle<T>(List<T> list) {
    final shuffled = List<T>.from(list);
    shuffled.shuffle();
    return shuffled;
  }

  /// Получить случайный элемент
  static T? random<T>(List<T> list) {
    if (list.isEmpty) return null;
    return list[(DateTime.now().millisecondsSinceEpoch % list.length)];
  }

  /// Получить случайные элементы
  static List<T> randomItems<T>(List<T> list, int count) {
    if (list.isEmpty || count <= 0) return [];
    final shuffled = shuffle(list);
    return shuffled.take(count).toList();
  }

  /// Разделить на два списка по условию
  static (List<T>, List<T>) partitionBy<T>(
    List<T> list,
    bool Function(T) test,
  ) {
    final trueList = <T>[];
    final falseList = <T>[];
    for (final item in list) {
      if (test(item)) {
        trueList.add(item);
      } else {
        falseList.add(item);
      }
    }
    return (trueList, falseList);
  }

  /// Объединить списки
  static List<T> flatten<T>(List<List<T>> lists) {
    return lists.expand((list) => list).toList();
  }

  /// Получить пересечение
  static List<T> intersect<T>(List<T> list1, List<T> list2) {
    return list1.where((item) => list2.contains(item)).toList();
  }

  /// Получить разность
  static List<T> difference<T>(List<T> list1, List<T> list2) {
    return list1.where((item) => !list2.contains(item)).toList();
  }

  /// Получить объединение
  static List<T> union<T>(List<T> list1, List<T> list2) {
    return [...list1, ...list2].toSet().toList();
  }

  /// Разделить по индексу
  static (List<T>, List<T>) splitAt<T>(List<T> list, int index) {
    if (index < 0 || index > list.length) {
      return (list, []);
    }
    return (list.sublist(0, index), list.sublist(index));
  }

  /// Получить первые N
  static List<T> take<T>(List<T> list, int count) {
    return list.take(count).toList();
  }

  /// Получить последние N
  static List<T> takeLast<T>(List<T> list, int count) {
    if (count >= list.length) return list;
    return list.sublist(list.length - count);
  }

  /// Пропустить первые N
  static List<T> skip<T>(List<T> list, int count) {
    return list.skip(count).toList();
  }

  /// Пропустить последние N
  static List<T> skipLast<T>(List<T> list, int count) {
    if (count >= list.length) return [];
    return list.sublist(0, list.length - count);
  }

  /// Получить по индексам
  static List<T> getByIndices<T>(List<T> list, List<int> indices) {
    return indices
        .where((i) => i >= 0 && i < list.length)
        .map((i) => list[i])
        .toList();
  }

  /// Переместить элемент
  static List<T> move<T>(List<T> list, int fromIndex, int toIndex) {
    if (fromIndex < 0 ||
        fromIndex >= list.length ||
        toIndex < 0 ||
        toIndex >= list.length) {
      return list;
    }
    final newList = List<T>.from(list);
    final item = newList.removeAt(fromIndex);
    newList.insert(toIndex, item);
    return newList;
  }

  /// Обменять элементы
  static List<T> swap<T>(List<T> list, int index1, int index2) {
    if (index1 < 0 ||
        index1 >= list.length ||
        index2 < 0 ||
        index2 >= list.length) {
      return list;
    }
    final newList = List<T>.from(list);
    final temp = newList[index1];
    newList[index1] = newList[index2];
    newList[index2] = temp;
    return newList;
  }

  /// Вставить элемент
  static List<T> insert<T>(List<T> list, int index, T item) {
    final newList = List<T>.from(list);
    newList.insert(index.clamp(0, newList.length), item);
    return newList;
  }

  /// Удалить по индексу
  static List<T> removeAt<T>(List<T> list, int index) {
    if (index < 0 || index >= list.length) return list;
    final newList = List<T>.from(list);
    newList.removeAt(index);
    return newList;
  }

  /// Обновить по индексу
  static List<T> updateAt<T>(List<T> list, int index, T Function(T) updater) {
    if (index < 0 || index >= list.length) return list;
    final newList = List<T>.from(list);
    newList[index] = updater(newList[index]);
    return newList;
  }

  /// Найти индекс
  static int? findIndex<T>(List<T> list, bool Function(T) test) {
    for (int i = 0; i < list.length; i++) {
      if (test(list[i])) return i;
    }
    return null;
  }

  /// Найти последний индекс
  static int? findLastIndex<T>(List<T> list, bool Function(T) test) {
    for (int i = list.length - 1; i >= 0; i--) {
      if (test(list[i])) return i;
    }
    return null;
  }

  /// Проверить содержит все
  static bool containsAll<T>(List<T> list, List<T> other) {
    return other.every((item) => list.contains(item));
  }

  /// Проверить содержит хотя бы один
  static bool containsAny<T>(List<T> list, List<T> other) {
    return other.any((item) => list.contains(item));
  }

  /// Подсчитать
  static int count<T>(List<T> list, bool Function(T) test) {
    return list.where(test).length;
  }

  /// Сумма
  static num sum<T extends num>(List<T> list) {
    return list.fold(0, (sum, item) => sum + item);
  }

  /// Среднее
  static double average<T extends num>(List<T> list) {
    if (list.isEmpty) return 0;
    return sum(list) / list.length;
  }

  /// Максимум
  static T? max<T extends Comparable<T>>(List<T> list) {
    if (list.isEmpty) return null;
    return list.reduce((a, b) => a.compareTo(b) > 0 ? a : b);
  }

  /// Минимум
  static T? min<T extends Comparable<T>>(List<T> list) {
    if (list.isEmpty) return null;
    return list.reduce((a, b) => a.compareTo(b) < 0 ? a : b);
  }

  /// Получить все ключи из Map
  static List<K> getKeys<K, V>(Map<K, V> map) {
    return map.keys.toList();
  }

  /// Получить все значения из Map
  static List<V> getValues<K, V>(Map<K, V> map) {
    return map.values.toList();
  }

  /// Преобразовать Map в список пар
  static List<MapEntry<K, V>> toEntries<K, V>(Map<K, V> map) {
    return map.entries.toList();
  }

  /// Преобразовать список пар в Map
  static Map<K, V> fromEntries<K, V>(List<MapEntry<K, V>> entries) {
    final result = <K, V>{};
    for (final entry in entries) {
      result[entry.key] = entry.value;
    }
    return result;
  }

  /// Инвертировать Map
  static Map<V, K> invert<K, V>(Map<K, V> map) {
    final result = <V, K>{};
    map.forEach((key, value) {
      result[value] = key;
    });
    return result;
  }

  /// Фильтровать Map по ключам
  static Map<K, V> filterKeys<K, V>(Map<K, V> map, bool Function(K) test) {
    final result = <K, V>{};
    map.forEach((key, value) {
      if (test(key)) {
        result[key] = value;
      }
    });
    return result;
  }

  /// Фильтровать Map по значениям
  static Map<K, V> filterValues<K, V>(Map<K, V> map, bool Function(V) test) {
    final result = <K, V>{};
    map.forEach((key, value) {
      if (test(value)) {
        result[key] = value;
      }
    });
    return result;
  }
}


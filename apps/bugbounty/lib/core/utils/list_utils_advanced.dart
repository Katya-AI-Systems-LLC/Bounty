/// Расширенные утилиты для работы со списками
class ListUtilsAdvanced {
  /// Разделить список на части
  static List<List<T>> chunk<T>(List<T> list, int size) {
    final chunks = <List<T>>[];
    for (int i = 0; i < list.length; i += size) {
      chunks.add(list.sublist(i, i + size > list.length ? list.length : i + size));
    }
    return chunks;
  }

  /// Удалить дубликаты
  static List<T> removeDuplicates<T>(List<T> list) {
    return list.toSet().toList();
  }

  /// Удалить дубликаты по ключу
  static List<T> removeDuplicatesBy<T, K>(List<T> list, K Function(T) keySelector) {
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

  /// Перемешать список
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
  static (List<T>, List<T>) partition<T>(List<T> list, bool Function(T) test) {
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

  /// Получить уникальные элементы
  static List<T> distinct<T>(List<T> list) {
    return list.toSet().toList();
  }

  /// Получить пересечение двух списков
  static List<T> intersect<T>(List<T> list1, List<T> list2) {
    return list1.where((item) => list2.contains(item)).toList();
  }

  /// Получить разность двух списков
  static List<T> difference<T>(List<T> list1, List<T> list2) {
    return list1.where((item) => !list2.contains(item)).toList();
  }

  /// Получить объединение двух списков
  static List<T> union<T>(List<T> list1, List<T> list2) {
    return [...list1, ...list2].toSet().toList();
  }

  /// Разделить список на два по индексу
  static (List<T>, List<T>) splitAt<T>(List<T> list, int index) {
    if (index < 0 || index > list.length) {
      return (list, []);
    }
    return (list.sublist(0, index), list.sublist(index));
  }

  /// Получить первые N элементов
  static List<T> take<T>(List<T> list, int count) {
    return list.take(count).toList();
  }

  /// Получить последние N элементов
  static List<T> takeLast<T>(List<T> list, int count) {
    if (count >= list.length) return list;
    return list.sublist(list.length - count);
  }

  /// Пропустить первые N элементов
  static List<T> skip<T>(List<T> list, int count) {
    return list.skip(count).toList();
  }

  /// Пропустить последние N элементов
  static List<T> skipLast<T>(List<T> list, int count) {
    if (count >= list.length) return [];
    return list.sublist(0, list.length - count);
  }

  /// Получить элементы по индексам
  static List<T> getByIndices<T>(List<T> list, List<int> indices) {
    return indices.where((i) => i >= 0 && i < list.length).map((i) => list[i]).toList();
  }

  /// Переместить элемент
  static List<T> move<T>(List<T> list, int fromIndex, int toIndex) {
    if (fromIndex < 0 || fromIndex >= list.length || toIndex < 0 || toIndex >= list.length) {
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

  /// Удалить элемент по индексу
  static List<T> removeAt<T>(List<T> list, int index) {
    if (index < 0 || index >= list.length) return list;
    final newList = List<T>.from(list);
    newList.removeAt(index);
    return newList;
  }

  /// Обновить элемент по индексу
  static List<T> updateAt<T>(List<T> list, int index, T Function(T) updater) {
    if (index < 0 || index >= list.length) return list;
    final newList = List<T>.from(list);
    newList[index] = updater(newList[index]);
    return newList;
  }

  /// Найти индекс первого элемента по условию
  static int? findIndex<T>(List<T> list, bool Function(T) test) {
    for (int i = 0; i < list.length; i++) {
      if (test(list[i])) return i;
    }
    return null;
  }

  /// Найти индекс последнего элемента по условию
  static int? findLastIndex<T>(List<T> list, bool Function(T) test) {
    for (int i = list.length - 1; i >= 0; i--) {
      if (test(list[i])) return i;
    }
    return null;
  }

  /// Проверить, содержит ли список все элементы другого списка
  static bool containsAll<T>(List<T> list, List<T> other) {
    return other.every((item) => list.contains(item));
  }

  /// Проверить, содержит ли список хотя бы один элемент другого списка
  static bool containsAny<T>(List<T> list, List<T> other) {
    return other.any((item) => list.contains(item));
  }

  /// Подсчитать количество элементов по условию
  static int count<T>(List<T> list, bool Function(T) test) {
    return list.where(test).length;
  }

  /// Получить сумму числовых значений
  static num sum<T extends num>(List<T> list) {
    return list.fold(0, (sum, item) => sum + item);
  }

  /// Получить среднее значение
  static double average<T extends num>(List<T> list) {
    if (list.isEmpty) return 0;
    return sum(list) / list.length;
  }

  /// Получить максимальное значение
  static T? max<T extends Comparable<T>>(List<T> list) {
    if (list.isEmpty) return null;
    return list.reduce((a, b) => a.compareTo(b) > 0 ? a : b);
  }

  /// Получить минимальное значение
  static T? min<T extends Comparable<T>>(List<T> list) {
    if (list.isEmpty) return null;
    return list.reduce((a, b) => a.compareTo(b) < 0 ? a : b);
  }
}


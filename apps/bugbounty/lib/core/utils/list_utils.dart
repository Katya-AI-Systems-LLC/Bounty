/// Утилиты для работы со списками
class ListUtils {
  /// Разделить список на чанки
  static List<List<T>> chunk<T>(List<T> list, int size) {
    final chunks = <List<T>>[];
    for (int i = 0; i < list.length; i += size) {
      chunks.add(list.sublist(
        i,
        i + size > list.length ? list.length : i + size,
      ));
    }
    return chunks;
  }

  /// Удалить дубликаты из списка
  static List<T> removeDuplicates<T>(List<T> list) {
    return list.toSet().toList();
  }

  /// Удалить дубликаты с использованием функции сравнения
  static List<T> removeDuplicatesBy<T, K>(
    List<T> list,
    K Function(T) keySelector,
  ) {
    final seen = <K>{};
    return list.where((item) {
      final key = keySelector(item);
      if (seen.contains(key)) {
        return false;
      }
      seen.add(key);
      return true;
    }).toList();
  }

  /// Группировать список по ключу
  static Map<K, List<T>> groupBy<T, K>(
    List<T> list,
    K Function(T) keySelector,
  ) {
    final grouped = <K, List<T>>{};
    for (final item in list) {
      final key = keySelector(item);
      grouped.putIfAbsent(key, () => []).add(item);
    }
    return grouped;
  }

  /// Сортировать список по ключу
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

  /// Получить уникальные элементы
  static List<T> unique<T>(List<T> list) {
    return list.toSet().toList();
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

  /// Получить первые N элементов
  static List<T> takeFirst<T>(List<T> list, int count) {
    return list.take(count).toList();
  }

  /// Получить последние N элементов
  static List<T> takeLast<T>(List<T> list, int count) {
    if (list.length <= count) return list;
    return list.sublist(list.length - count);
  }

  /// Разделить список на два по условию
  static ({List<T> trueList, List<T> falseList}) partition<T>(
    List<T> list,
    bool Function(T) predicate,
  ) {
    final trueList = <T>[];
    final falseList = <T>[];

    for (final item in list) {
      if (predicate(item)) {
        trueList.add(item);
      } else {
        falseList.add(item);
      }
    }

    return (trueList: trueList, falseList: falseList);
  }

  /// Объединить несколько списков
  static List<T> flatten<T>(List<List<T>> lists) {
    return lists.expand((list) => list).toList();
  }

  /// Получить пересечение двух списков
  static List<T> intersection<T>(List<T> list1, List<T> list2) {
    return list1.where((item) => list2.contains(item)).toList();
  }

  /// Получить разность двух списков
  static List<T> difference<T>(List<T> list1, List<T> list2) {
    return list1.where((item) => !list2.contains(item)).toList();
  }

  /// Проверить, содержат ли списки одинаковые элементы
  static bool haveSameElements<T>(List<T> list1, List<T> list2) {
    if (list1.length != list2.length) return false;
    return list1.toSet().difference(list2.toSet()).isEmpty;
  }

  /// Получить индекс первого элемента, удовлетворяющего условию
  static int? indexWhereOrNull<T>(List<T> list, bool Function(T) test) {
    final index = list.indexWhere(test);
    return index == -1 ? null : index;
  }

  /// Получить первый элемент, удовлетворяющий условию, или null
  static T? firstWhereOrNull<T>(List<T> list, bool Function(T) test) {
    try {
      return list.firstWhere(test);
    } catch (e) {
      return null;
    }
  }

  /// Получить последний элемент, удовлетворяющий условию, или null
  static T? lastWhereOrNull<T>(List<T> list, bool Function(T) test) {
    try {
      return list.lastWhere(test);
    } catch (e) {
      return null;
    }
  }
}


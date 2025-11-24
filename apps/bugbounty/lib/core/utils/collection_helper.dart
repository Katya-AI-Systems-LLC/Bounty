/// Помощник для работы с коллекциями
class CollectionHelper {
  /// Получить первый элемент или значение по умолчанию
  static T? firstOrNull<T>(Iterable<T> collection) {
    try {
      return collection.first;
    } catch (e) {
      return null;
    }
  }

  /// Получить последний элемент или значение по умолчанию
  static T? lastOrNull<T>(Iterable<T> collection) {
    try {
      return collection.last;
    } catch (e) {
      return null;
    }
  }

  /// Получить элемент по индексу или значение по умолчанию
  static T? elementAtOrNull<T>(List<T> list, int index) {
    if (index >= 0 && index < list.length) {
      return list[index];
    }
    return null;
  }

  /// Проверить, пуста ли коллекция
  static bool isEmpty(Iterable collection) {
    return collection.isEmpty;
  }

  /// Проверить, не пуста ли коллекция
  static bool isNotEmpty(Iterable collection) {
    return collection.isNotEmpty;
  }

  /// Получить размер коллекции
  static int size(Iterable collection) {
    return collection.length;
  }

  /// Проверить, содержит ли коллекция элемент
  static bool contains<T>(Iterable<T> collection, T element) {
    return collection.contains(element);
  }

  /// Найти элемент по условию
  static T? find<T>(Iterable<T> collection, bool Function(T) test) {
    try {
      return collection.firstWhere(test);
    } catch (e) {
      return null;
    }
  }

  /// Найти индекс элемента
  static int? findIndex<T>(List<T> list, bool Function(T) test) {
    for (int i = 0; i < list.length; i++) {
      if (test(list[i])) {
        return i;
      }
    }
    return null;
  }

  /// Подсчитать элементы по условию
  static int count<T>(Iterable<T> collection, bool Function(T) test) {
    return collection.where(test).length;
  }

  /// Проверить, все ли элементы удовлетворяют условию
  static bool all<T>(Iterable<T> collection, bool Function(T) test) {
    return collection.every(test);
  }

  /// Проверить, хотя бы один элемент удовлетворяет условию
  static bool any<T>(Iterable<T> collection, bool Function(T) test) {
    return collection.any(test);
  }

  /// Получить уникальные элементы
  static List<T> distinct<T>(Iterable<T> collection) {
    return collection.toSet().toList();
  }

  /// Получить уникальные элементы по ключу
  static List<T> distinctBy<T, K>(Iterable<T> collection, K Function(T) keySelector) {
    final seen = <K>{};
    return collection.where((item) {
      final key = keySelector(item);
      if (seen.contains(key)) {
        return false;
      }
      seen.add(key);
      return true;
    }).toList();
  }
}


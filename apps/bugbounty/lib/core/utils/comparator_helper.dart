/// Помощник для сравнения объектов
class ComparatorHelper {
  /// Сравнить два объекта
  static int compare<T>(T a, T b) {
    if (a is Comparable && b is Comparable) {
      return (a as Comparable).compareTo(b);
    }
    return a.toString().compareTo(b.toString());
  }

  /// Сравнить по ключу
  static int compareBy<T, K extends Comparable<K>>(
    T a,
    T b,
    K Function(T) keySelector,
  ) {
    return keySelector(a).compareTo(keySelector(b));
  }

  /// Сравнить по нескольким ключам
  static int compareByMultiple<T>(
    T a,
    T b,
    List<int Function(T, T)> comparators,
  ) {
    for (final comparator in comparators) {
      final result = comparator(a, b);
      if (result != 0) return result;
    }
    return 0;
  }

  /// Создать компаратор для сортировки
  static int Function(T, T) createComparator<T, K extends Comparable<K>>(
    K Function(T) keySelector, {
    bool ascending = true,
  }) {
    return (T a, T b) {
      final result = keySelector(a).compareTo(keySelector(b));
      return ascending ? result : -result;
    };
  }
}


/// Mixin для сравнимых объектов
mixin ComparableMixin<T> implements Comparable<T> {
  /// Сравнить с другим объектом
  int compareTo(T other);

  /// Проверить, меньше ли
  bool operator <(T other) => compareTo(other) < 0;

  /// Проверить, больше ли
  bool operator >(T other) => compareTo(other) > 0;

  /// Проверить, меньше или равно
  bool operator <=(T other) => compareTo(other) <= 0;

  /// Проверить, больше или равно
  bool operator >=(T other) => compareTo(other) >= 0;
}


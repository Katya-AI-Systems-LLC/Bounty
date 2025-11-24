/// Расширения для Comparable
extension ComparableExtensions<T extends Comparable<T>> on T {
  /// Проверить, находится ли между двумя значениями
  bool isBetween(T min, T max) {
    return compareTo(min) >= 0 && compareTo(max) <= 0;
  }

  /// Проверить, меньше ли чем значение
  bool isLessThan(T other) => compareTo(other) < 0;

  /// Проверить, больше ли чем значение
  bool isGreaterThan(T other) => compareTo(other) > 0;

  /// Проверить, меньше или равно
  bool isLessThanOrEqual(T other) => compareTo(other) <= 0;

  /// Проверить, больше или равно
  bool isGreaterThanOrEqual(T other) => compareTo(other) >= 0;

  /// Ограничить значение между min и max
  T clampBetween(T min, T max) {
    if (compareTo(min) < 0) return min;
    if (compareTo(max) > 0) return max;
    return this;
  }
}


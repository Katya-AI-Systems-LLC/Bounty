import '../utils/collection_helper.dart';

/// Расширения для Iterable
extension IterableExtensions<T> on Iterable<T> {
  /// Получить первый элемент или null
  T? get firstOrNull => CollectionHelper.firstOrNull(this);

  /// Получить последний элемент или null
  T? get lastOrNull => CollectionHelper.lastOrNull(this);

  /// Найти элемент
  T? find(bool Function(T) test) => CollectionHelper.find(this, test);

  /// Подсчитать элементы
  int count(bool Function(T) test) => CollectionHelper.count(this, test);

  /// Проверить, все ли элементы удовлетворяют условию
  bool all(bool Function(T) test) => CollectionHelper.all(this, test);

  /// Проверить, хотя бы один элемент удовлетворяет условию
  bool anyElement(bool Function(T) test) => CollectionHelper.any(this, test);

  /// Получить уникальные элементы
  List<T> get distinct => CollectionHelper.distinct(this);

  /// Получить уникальные элементы по ключу
  List<T> distinctBy<K>(K Function(T) keySelector) {
    return CollectionHelper.distinctBy(this, keySelector);
  }
}


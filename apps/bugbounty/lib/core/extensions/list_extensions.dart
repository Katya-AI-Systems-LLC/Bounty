import '../utils/list_utils.dart';
import '../utils/collection_helper.dart';

/// Расширения для List
extension ListExtensions<T> on List<T> {
  /// Разделить на чанки
  List<List<T>> chunk(int size) => ListUtils.chunk(this, size);

  /// Удалить дубликаты
  List<T> get unique => ListUtils.removeDuplicates(this);

  /// Удалить дубликаты по ключу
  List<T> uniqueBy<K>(K Function(T) keySelector) {
    return ListUtils.removeDuplicatesBy(this, keySelector);
  }

  /// Группировать по ключу
  Map<K, List<T>> groupBy<K>(K Function(T) keySelector) {
    return ListUtils.groupBy(this, keySelector);
  }

  /// Сортировать по ключу
  List<T> sortBy<K extends Comparable<K>>(
    K Function(T) keySelector, {
    bool ascending = true,
  }) {
    return ListUtils.sortBy(this, keySelector, ascending: ascending);
  }

  /// Перемешать
  List<T> get shuffled => ListUtils.shuffle(this);

  /// Получить случайный элемент
  T? get random => ListUtils.random(this);

  /// Получить первые N элементов
  List<T> takeFirst(int count) => ListUtils.takeFirst(this, count);

  /// Получить последние N элементов
  List<T> takeLast(int count) => ListUtils.takeLast(this, count);

  /// Разделить на две части по условию
  ({List<T> trueList, List<T> falseList}) partition(bool Function(T) predicate) {
    return ListUtils.partition(this, predicate);
  }

  /// Получить пересечение
  List<T> intersection(List<T> other) => ListUtils.intersection(this, other);

  /// Получить разность
  List<T> difference(List<T> other) => ListUtils.difference(this, other);

  /// Проверить, содержат ли одинаковые элементы
  bool haveSameElements(List<T> other) => ListUtils.haveSameElements(this, other);

  /// Получить индекс первого элемента или null
  int? indexWhereOrNull(bool Function(T) test) {
    return ListUtils.indexWhereOrNull(this, test);
  }

  /// Получить первый элемент или null
  T? firstWhereOrNull(bool Function(T) test) {
    return ListUtils.firstWhereOrNull(this, test);
  }

  /// Получить последний элемент или null
  T? lastWhereOrNull(bool Function(T) test) {
    return ListUtils.lastWhereOrNull(this, test);
  }

  /// Получить элемент по индексу или null
  T? elementAtOrNull(int index) => CollectionHelper.elementAtOrNull(this, index);

  /// Найти элемент
  T? find(bool Function(T) test) => CollectionHelper.find(this, test);

  /// Найти индекс
  int? findIndex(bool Function(T) test) => CollectionHelper.findIndex(this, test);

  /// Подсчитать элементы
  int count(bool Function(T) test) => CollectionHelper.count(this, test);

  /// Проверить, все ли элементы удовлетворяют условию
  bool all(bool Function(T) test) => CollectionHelper.all(this, test);

  /// Проверить, хотя бы один элемент удовлетворяет условию
  bool anyElement(bool Function(T) test) => CollectionHelper.any(this, test);
}

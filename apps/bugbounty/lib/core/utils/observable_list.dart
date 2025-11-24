import 'dart:async';

/// Наблюдаемый список с уведомлениями об изменениях
class ObservableList<T> {
  final List<T> _items = [];
  final StreamController<List<T>> _controller = StreamController<List<T>>.broadcast();

  /// Stream изменений
  Stream<List<T>> get stream => _controller.stream;

  /// Получить список
  List<T> get items => List.unmodifiable(_items);

  /// Добавить элемент
  void add(T item) {
    _items.add(item);
    _controller.add(List.unmodifiable(_items));
  }

  /// Добавить несколько элементов
  void addAll(Iterable<T> items) {
    _items.addAll(items);
    _controller.add(List.unmodifiable(_items));
  }

  /// Удалить элемент
  bool remove(T item) {
    final removed = _items.remove(item);
    if (removed) {
      _controller.add(List.unmodifiable(_items));
    }
    return removed;
  }

  /// Очистить список
  void clear() {
    _items.clear();
    _controller.add(List.unmodifiable(_items));
  }

  /// Получить размер
  int get length => _items.length;

  /// Получить элемент по индексу
  T operator [](int index) => _items[index];

  /// Установить элемент по индексу
  void operator []=(int index, T value) {
    _items[index] = value;
    _controller.add(List.unmodifiable(_items));
  }

  /// Очистить ресурсы
  void dispose() {
    _controller.close();
  }
}


/// Кольцевой буфер фиксированного размера
class CircularBuffer<T> {
  final int _size;
  final List<T?> _buffer;
  int _writeIndex = 0;
  int _count = 0;

  CircularBuffer(this._size) : _buffer = List<T?>.filled(_size, null);

  /// Добавить элемент
  void add(T item) {
    _buffer[_writeIndex] = item;
    _writeIndex = (_writeIndex + 1) % _size;
    if (_count < _size) {
      _count++;
    }
  }

  /// Получить элемент по индексу
  T? get(int index) {
    if (index < 0 || index >= _count) return null;
    final actualIndex = (_writeIndex - _count + index) % _size;
    return _buffer[actualIndex];
  }

  /// Получить все элементы
  List<T> toList() {
    final result = <T>[];
    for (int i = 0; i < _count; i++) {
      final item = get(i);
      if (item != null) {
        result.add(item);
      }
    }
    return result;
  }

  /// Очистить буфер
  void clear() {
    _writeIndex = 0;
    _count = 0;
    for (int i = 0; i < _size; i++) {
      _buffer[i] = null;
    }
  }

  /// Получить размер
  int get length => _count;

  /// Проверить, пуст ли буфер
  bool get isEmpty => _count == 0;

  /// Проверить, полон ли буфер
  bool get isFull => _count == _size;
}


/// Ленивая инициализация значения
class Lazy<T> {
  T? _value;
  final T Function() _initializer;
  bool _initialized = false;

  Lazy(this._initializer);

  T get value {
    if (!_initialized) {
      _value = _initializer();
      _initialized = true;
    }
    return _value!;
  }

  /// Сбросить значение (при следующем обращении будет переинициализировано)
  void reset() {
    _initialized = false;
    _value = null;
  }

  /// Проверить, инициализировано ли значение
  bool get isInitialized => _initialized;
}

/// Ленивая инициализация с возможностью переинициализации
class LazyMutable<T> {
  T? _value;
  T Function() _initializer;
  bool _initialized = false;

  LazyMutable(this._initializer);

  T get value {
    if (!_initialized) {
      _value = _initializer();
      _initialized = true;
    }
    return _value!;
  }

  set value(T newValue) {
    _value = newValue;
    _initialized = true;
  }

  /// Сбросить значение
  void reset() {
    _initialized = false;
    _value = null;
  }

  /// Изменить инициализатор
  void setInitializer(T Function() initializer) {
    _initializer = initializer;
    reset();
  }

  bool get isInitialized => _initialized;
}


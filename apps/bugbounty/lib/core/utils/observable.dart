import 'dart:async';

/// Наблюдаемый объект для паттерна Observer
class Observable<T> {
  T _value;
  final _controller = StreamController<T>.broadcast();

  Observable(this._value);

  T get value => _value;

  set value(T newValue) {
    if (_value != newValue) {
      _value = newValue;
      _controller.add(newValue);
    }
  }

  Stream<T> get stream => _controller.stream;

  void dispose() {
    _controller.close();
  }

  /// Подписаться на изменения
  StreamSubscription<T> listen(void Function(T) onData) {
    return stream.listen(onData);
  }

  /// Обновить значение без уведомления
  void setValueSilently(T newValue) {
    _value = newValue;
  }
}

/// Расширение для создания Observable из значения
extension ObservableExtension<T> on T {
  Observable<T> toObservable() => Observable(this);
}


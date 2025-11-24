import 'dart:async';
import '../utils/observable.dart';

/// Mixin для наблюдаемых объектов
mixin ObservableMixin<T> {
  final Observable<T> _observable = Observable<T>(null as T);

  T get value => _observable.value;
  set value(T newValue) => _observable.value = newValue;

  Stream<T> get stream => _observable.stream;

  /// Подписаться на изменения
  StreamSubscription<T> listen(void Function(T) onData) {
    return _observable.listen(onData);
  }

  /// Обновить значение без уведомления
  void setValueSilently(T newValue) {
    _observable.setValueSilently(newValue);
  }

  /// Освободить ресурсы
  void dispose() {
    _observable.dispose();
  }
}


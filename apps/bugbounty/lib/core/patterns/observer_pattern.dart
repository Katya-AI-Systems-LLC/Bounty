import 'dart:async';

/// Интерфейс наблюдателя
abstract class Observer<T> {
  void onUpdate(T data);
}

/// Интерфейс субъекта
abstract class Subject<T> {
  void attach(Observer<T> observer);
  void detach(Observer<T> observer);
  void notify(T data);
}

/// Реализация субъекта
class ObservableSubject<T> implements Subject<T> {
  final List<Observer<T>> _observers = [];

  @override
  void attach(Observer<T> observer) {
    if (!_observers.contains(observer)) {
      _observers.add(observer);
    }
  }

  @override
  void detach(Observer<T> observer) {
    _observers.remove(observer);
  }

  @override
  void notify(T data) {
    for (final observer in _observers) {
      observer.onUpdate(data);
    }
  }

  /// Очистить всех наблюдателей
  void clear() {
    _observers.clear();
  }

  /// Получить количество наблюдателей
  int get observerCount => _observers.length;
}

/// Наблюдатель на основе Stream
class StreamObserver<T> implements Observer<T> {
  final StreamController<T> _controller = StreamController<T>.broadcast();

  Stream<T> get stream => _controller.stream;

  @override
  void onUpdate(T data) {
    if (!_controller.isClosed) {
      _controller.add(data);
    }
  }

  void dispose() {
    _controller.close();
  }
}

/// Наблюдатель с фильтрацией
class FilteredObserver<T> implements Observer<T> {
  final Observer<T> _observer;
  final bool Function(T data) _filter;

  FilteredObserver(this._observer, this._filter);

  @override
  void onUpdate(T data) {
    if (_filter(data)) {
      _observer.onUpdate(data);
    }
  }
}

/// Наблюдатель с трансформацией
class TransformedObserver<T, R> implements Observer<T> {
  final Observer<R> _observer;
  final R Function(T data) _transform;

  TransformedObserver(this._observer, this._transform);

  @override
  void onUpdate(T data) {
    _observer.onUpdate(_transform(data));
  }
}


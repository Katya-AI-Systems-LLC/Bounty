import 'dart:async';

/// Расширения для StreamController
extension StreamControllerExtensions<T> on StreamController<T> {
  /// Добавить значение безопасно
  void addSafely(T value) {
    if (!isClosed) {
      add(value);
    }
  }

  /// Добавить ошибку безопасно
  void addErrorSafely(Object error, [StackTrace? stackTrace]) {
    if (!isClosed) {
      addError(error, stackTrace);
    }
  }

  /// Закрыть безопасно
  Future<void> closeSafely() async {
    if (!isClosed) {
      return close();
    }
  }

  /// Проверить, закрыт ли контроллер
  bool get isClosed => this.isClosed;

  /// Проверить, есть ли подписчики
  bool get hasSubscribers => !isClosed && hasListener;
}


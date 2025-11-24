/// Расширения для Function
extension FunctionExtensions on Function {
  /// Получить имя функции
  String get functionName => toString().split(' ').last.split('(').first;

  /// Вызвать функцию безопасно
  R? callSafely<R>() {
    try {
      if (this is R Function()) {
        return (this as R Function())();
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}

/// Расширения для создания функций
extension FunctionCreators on Object {
  /// Создать функцию-обертку
  R Function() wrap<R>(R Function() function) => function;

  /// Создать функцию с задержкой
  Future<R> Function() delay<R>(R Function() function, Duration delay) {
    return () async {
      await Future.delayed(delay);
      return function();
    };
  }
}


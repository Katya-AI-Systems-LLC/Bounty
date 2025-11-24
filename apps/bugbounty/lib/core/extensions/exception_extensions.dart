import 'dart:async';

/// Расширения для Exception
extension ExceptionExtensions on Exception {
  /// Получить сообщение об ошибке
  String get message => toString();

  /// Получить тип ошибки
  String get type => runtimeType.toString();

  /// Проверить, является ли определенным типом
  bool isType<T>() => this is T;

  /// Преобразовать в строку с деталями
  String toDetailedString() {
    return 'Exception: $type\nMessage: $message';
  }
}

/// Расширения для Error
extension ErrorExtensions on Error {
  /// Получить сообщение об ошибке
  String get message => toString();

  /// Получить тип ошибки
  String get type => runtimeType.toString();

  /// Получить стек трейс
  StackTrace? get stackTrace => stackTrace;

  /// Преобразовать в строку с деталями
  String toDetailedString() {
    return 'Error: $type\nMessage: $message\nStackTrace: $stackTrace';
  }
}

/// Расширения для Object (для обработки любых ошибок)
extension ObjectErrorExtensions on Object {
  /// Проверить, является ли ошибкой
  bool get isError => this is Error || this is Exception;

  /// Получить сообщение об ошибке
  String get errorMessage {
    if (this is Exception || this is Error) {
      return toString();
    }
    return 'Unknown error: $this';
  }

  /// Получить стек трейс, если есть
  StackTrace? get errorStackTrace {
    if (this is Error) {
      return (this as Error).stackTrace;
    }
    return null;
  }
}


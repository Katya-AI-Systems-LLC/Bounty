/// Результат операции, который может быть успешным или неудачным
sealed class Result<T> {
  const Result();
}

/// Успешный результат
class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Success<T> && other.data == data;
  }

  @override
  int get hashCode => data.hashCode;
}

/// Неудачный результат
class ResultFailure<T> extends Result<T> {
  final String message;
  final int? code;
  final dynamic error;

  const ResultFailure({
    required this.message,
    this.code,
    this.error,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ResultFailure<T> &&
        other.message == message &&
        other.code == code;
  }

  @override
  int get hashCode => message.hashCode ^ code.hashCode;
}

/// Расширения для Result
extension ResultExtensions<T> on Result<T> {
  /// Проверка, является ли результат успешным
  bool get isSuccess => this is Success<T>;

  /// Проверка, является ли результат неудачным
  bool get isFailure => this is ResultFailure<T>;

  /// Получить данные, если результат успешен
  T? get dataOrNull => switch (this) {
        Success<T>(:final data) => data,
        _ => null,
      };

  /// Получить ошибку, если результат неудачен
  ResultFailure<T>? get failureOrNull => switch (this) {
        ResultFailure<T>() => this as ResultFailure<T>,
        _ => null,
      };

  /// Выполнить функцию для успешного результата
  Result<R> map<R>(R Function(T data) mapper) {
    return switch (this) {
      Success<T>(:final data) => Success(mapper(data)),
      ResultFailure<T>() => this as ResultFailure<R>,
    };
  }

  /// Выполнить асинхронную функцию для успешного результата
  Future<Result<R>> mapAsync<R>(Future<R> Function(T data) mapper) async {
    return switch (this) {
      Success<T>(:final data) => Success(await mapper(data)),
      ResultFailure<T>() => this as ResultFailure<R>,
    };
  }

  /// Выполнить функцию для неудачного результата
  Result<T> mapError(String Function(String message) mapper) {
    return switch (this) {
      Success<T>() => this,
      ResultFailure<T>(:final message, :final code, :final error) =>
        ResultFailure(message: mapper(message), code: code, error: error),
    };
  }

  /// Обработать оба случая
  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(String message, int? code, dynamic error) onFailure,
  }) {
    return switch (this) {
      Success<T>(:final data) => onSuccess(data),
      ResultFailure<T>(:final message, :final code, :final error) =>
        onFailure(message, code, error),
    };
  }
}

/// Создать успешный результат
Result<T> success<T>(T data) => Success(data);

/// Создать неудачный результат
Result<T> failure<T>(String message, {int? code, dynamic error}) =>
    ResultFailure(message: message, code: code, error: error);

/// Выполнить функцию и обернуть результат
Future<Result<T>> tryCatch<T>(
  Future<T> Function() function, {
  String? errorMessage,
}) async {
  try {
    final data = await function();
    return Success(data);
  } catch (e, stackTrace) {
    return ResultFailure(
      message: errorMessage ?? e.toString(),
      error: e,
    );
  }
}

/// Выполнить синхронную функцию и обернуть результат
Result<T> tryCatchSync<T>(
  T Function() function, {
  String? errorMessage,
}) {
  try {
    final data = function();
    return Success(data);
  } catch (e) {
    return ResultFailure(
      message: errorMessage ?? e.toString(),
      error: e,
    );
  }
}


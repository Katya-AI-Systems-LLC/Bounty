import 'result.dart';

/// Хелперы для работы с Result
extension ResultHelpers<T> on Result<T> {
  /// Получить значение или null
  T? get valueOrNull => isSuccess ? value : null;

  /// Получить значение или значение по умолчанию
  T valueOr(T defaultValue) => isSuccess ? value! : defaultValue;

  /// Получить сообщение об ошибке или null
  String? get errorMessage => isFailure ? error : null;

  /// Выполнить действие при успехе
  Result<T> onSuccess(void Function(T value) action) {
    if (isSuccess) {
      action(value!);
    }
    return this;
  }

  /// Выполнить действие при ошибке
  Result<T> onFailure(void Function(String error) action) {
    if (isFailure) {
      action(error);
    }
    return this;
  }

  /// Преобразовать значение
  Result<R> map<R>(R Function(T value) mapper) {
    if (isSuccess) {
      return success(mapper(value!));
    }
    return failure(error);
  }

  /// Преобразовать значение асинхронно
  Future<Result<R>> mapAsync<R>(Future<R> Function(T value) mapper) async {
    if (isSuccess) {
      try {
        final result = await mapper(value!);
        return success(result);
      } catch (e) {
        return failure(e.toString());
      }
    }
    return failure(error);
  }

  /// Объединить два Result
  Result<R> flatMap<R>(Result<R> Function(T value) mapper) {
    if (isSuccess) {
      return mapper(value!);
    }
    return failure(error);
  }
}


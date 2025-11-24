import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/empty_state_widget.dart';

/// Расширения для AsyncValue для упрощения работы с UI
extension AsyncValueUI<T> on AsyncValue<T> {
  /// Показать виджет на основе состояния
  Widget whenUI({
    required Widget Function(T data) data,
    Widget Function()? loading,
    Widget Function(Object error, StackTrace stackTrace)? error,
    Widget Function()? empty,
    bool Function(T data)? isEmpty,
  }) {
    return when(
      data: (value) {
        if (isEmpty != null && isEmpty(value)) {
          return empty ?? const SizedBox.shrink();
        }
        return data(value);
      },
      loading: () => loading ?? const LoadingWidget(),
      error: (err, stack) => error?.call(err, stack) ??
          ErrorDisplayWidget(
            message: err.toString(),
          ),
    );
  }

  /// Показать данные или загрузку/ошибку
  Widget whenDataOr({
    required Widget Function(T data) data,
    Widget Function()? loading,
    Widget Function(Object error, StackTrace stackTrace)? error,
  }) {
    return when(
      data: data,
      loading: () => loading ?? const LoadingWidget(),
      error: (err, stack) => error?.call(err, stack) ??
          ErrorDisplayWidget(
            message: err.toString(),
          ),
    );
  }

  /// Получить данные или null
  T? get valueOrNull => value;

  /// Получить данные или значение по умолчанию
  T valueOr(T defaultValue) => value ?? defaultValue;

  /// Проверить, загружается ли
  bool get isLoading => this is AsyncLoading<T>;

  /// Проверить, есть ли ошибка
  bool get hasError => this is AsyncError<T>;

  /// Проверить, есть ли данные
  bool get hasValue => this is AsyncData<T>;
}


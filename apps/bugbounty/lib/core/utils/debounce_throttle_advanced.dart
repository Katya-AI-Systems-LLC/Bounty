import 'dart:async';

/// Продвинутый дебаунсер с дополнительными возможностями
class AdvancedDebouncer {
  Timer? _timer;
  final Duration delay;
  final void Function()? onExecute;
  final void Function()? onCancel;

  AdvancedDebouncer({
    required this.delay,
    this.onExecute,
    this.onCancel,
  });

  /// Вызвать функцию с дебаунсом
  void call(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, () {
      action();
      onExecute?.call();
    });
  }

  /// Отменить текущий вызов
  void cancel() {
    _timer?.cancel();
    onCancel?.call();
  }

  /// Немедленно выполнить и отменить ожидание
  void flush() {
    _timer?.cancel();
  }

  /// Проверить, активен ли дебаунсер
  bool get isActive => _timer?.isActive ?? false;

  /// Очистка ресурсов
  void dispose() {
    _timer?.cancel();
  }
}

/// Продвинутый троттлер с дополнительными возможностями
class AdvancedThrottler {
  Timer? _timer;
  final Duration delay;
  DateTime? _lastExecution;
  final void Function()? onExecute;
  final void Function()? onThrottle;

  AdvancedThrottler({
    required this.delay,
    this.onExecute,
    this.onThrottle,
  });

  /// Вызвать функцию с троттлингом
  void call(void Function() action) {
    final now = DateTime.now();

    if (_lastExecution == null ||
        now.difference(_lastExecution!) >= delay) {
      action();
      _lastExecution = now;
      onExecute?.call();
    } else {
      onThrottle?.call();
    }
  }

  /// Сбросить троттлер
  void reset() {
    _lastExecution = null;
    _timer?.cancel();
  }

  /// Проверить, можно ли выполнить действие
  bool get canExecute {
    if (_lastExecution == null) return true;
    return DateTime.now().difference(_lastExecution!) >= delay;
  }

  /// Очистка ресурсов
  void dispose() {
    _timer?.cancel();
  }
}

/// Дебаунсер для асинхронных функций
class AsyncDebouncer {
  Timer? _timer;
  final Duration delay;
  Completer? _completer;

  AsyncDebouncer({required this.delay});

  /// Вызвать асинхронную функцию с дебаунсом
  Future<T> call<T>(Future<T> Function() action) async {
    _timer?.cancel();
    _completer?.completeError('Cancelled');

    _completer = Completer<T>();

    _timer = Timer(delay, () async {
      try {
        final result = await action();
        _completer?.complete(result);
      } catch (e) {
        _completer?.completeError(e);
      }
    });

    return _completer!.future;
  }

  /// Отменить текущий вызов
  void cancel() {
    _timer?.cancel();
    _completer?.completeError('Cancelled');
  }

  /// Очистка ресурсов
  void dispose() {
    _timer?.cancel();
    _completer?.completeError('Disposed');
  }
}

/// Троттлер для асинхронных функций
class AsyncThrottler {
  final Duration delay;
  DateTime? _lastExecution;
  Future? _lastFuture;

  AsyncThrottler({required this.delay});

  /// Вызвать асинхронную функцию с троттлингом
  Future<T> call<T>(Future<T> Function() action) async {
    final now = DateTime.now();

    if (_lastExecution == null ||
        now.difference(_lastExecution!) >= delay) {
      _lastExecution = now;
      _lastFuture = action();
      return _lastFuture as Future<T>;
    } else {
      return _lastFuture as Future<T>;
    }
  }

  /// Сбросить троттлер
  void reset() {
    _lastExecution = null;
    _lastFuture = null;
  }
}


import 'dart:async';

/// Mixin для объектов, которые нужно освобождать
mixin DisposableMixin {
  final List<StreamSubscription> _subscriptions = [];
  final List<Timer> _timers = [];
  final List<Function> _disposables = [];

  /// Добавить подписку для автоматической отмены
  void addSubscription(StreamSubscription subscription) {
    _subscriptions.add(subscription);
  }

  /// Добавить таймер для автоматической отмены
  void addTimer(Timer timer) {
    _timers.add(timer);
  }

  /// Добавить функцию для вызова при dispose
  void addDisposable(Function disposable) {
    _disposables.add(disposable);
  }

  /// Освободить все ресурсы
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _subscriptions.clear();

    for (final timer in _timers) {
      timer.cancel();
    }
    _timers.clear();

    for (final disposable in _disposables) {
      disposable();
    }
    _disposables.clear();
  }
}


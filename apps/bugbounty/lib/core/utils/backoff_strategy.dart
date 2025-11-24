import 'dart:async';
import 'dart:math';

/// Стратегия экспоненциальной задержки
class ExponentialBackoff {
  final Duration initialDelay;
  final double multiplier;
  final Duration maxDelay;
  final Random _random = Random();

  ExponentialBackoff({
    this.initialDelay = const Duration(seconds: 1),
    this.multiplier = 2.0,
    this.maxDelay = const Duration(seconds: 60),
  });

  /// Получить задержку для попытки
  Duration getDelay(int attempt) {
    final delay = Duration(
      milliseconds: (initialDelay.inMilliseconds * pow(multiplier, attempt - 1)).round(),
    );

    if (delay > maxDelay) {
      return maxDelay;
    }

    // Добавить джиттер (случайное отклонение)
    final jitter = Duration(
      milliseconds: _random.nextInt(200),
    );

    return delay + jitter;
  }
}

/// Стратегия линейной задержки
class LinearBackoff {
  final Duration delay;
  final Duration maxDelay;

  LinearBackoff({
    this.delay = const Duration(seconds: 1),
    this.maxDelay = const Duration(seconds: 30),
  });

  Duration getDelay(int attempt) {
    final totalDelay = Duration(
      milliseconds: delay.inMilliseconds * attempt,
    );

    return totalDelay > maxDelay ? maxDelay : totalDelay;
  }
}

/// Стратегия фиксированной задержки
class FixedBackoff {
  final Duration delay;

  FixedBackoff({this.delay = const Duration(seconds: 1)});

  Duration getDelay(int attempt) => delay;
}

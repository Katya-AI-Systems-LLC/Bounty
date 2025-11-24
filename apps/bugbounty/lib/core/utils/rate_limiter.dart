import 'dart:async';

/// Ограничитель частоты запросов
class RateLimiter {
  final int maxRequests;
  final Duration timeWindow;
  final List<DateTime> _requests = [];

  RateLimiter({
    required this.maxRequests,
    required this.timeWindow,
  });

  /// Проверить, можно ли выполнить запрос
  bool canMakeRequest() {
    _cleanOldRequests();
    return _requests.length < maxRequests;
  }

  /// Зарегистрировать запрос
  void recordRequest() {
    _cleanOldRequests();
    if (_requests.length < maxRequests) {
      _requests.add(DateTime.now());
    }
  }

  /// Выполнить запрос, если возможно
  bool tryMakeRequest() {
    if (canMakeRequest()) {
      recordRequest();
      return true;
    }
    return false;
  }

  /// Получить время до следующего возможного запроса
  Duration? getTimeUntilNextRequest() {
    _cleanOldRequests();
    if (_requests.length < maxRequests) {
      return null;
    }

    final oldestRequest = _requests.first;
    final nextAvailable = oldestRequest.add(timeWindow);
    final now = DateTime.now();

    if (nextAvailable.isAfter(now)) {
      return nextAvailable.difference(now);
    }

    return null;
  }

  /// Очистить старые запросы
  void _cleanOldRequests() {
    final now = DateTime.now();
    _requests.removeWhere((request) {
      return now.difference(request) > timeWindow;
    });
  }

  /// Очистить все запросы
  void reset() {
    _requests.clear();
  }

  /// Получить количество оставшихся запросов
  int get remainingRequests {
    _cleanOldRequests();
    return maxRequests - _requests.length;
  }
}

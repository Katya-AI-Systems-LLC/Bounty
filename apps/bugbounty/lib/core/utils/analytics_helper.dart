/// Помощник для аналитики
class AnalyticsHelper {
  /// Логировать событие
  static void logEvent(String eventName, {Map<String, dynamic>? parameters}) {
    // TODO: Интеграция с Firebase Analytics, Mixpanel, etc.
    print('Analytics Event: $eventName');
    if (parameters != null) {
      print('Parameters: $parameters');
    }
  }

  /// Логировать экран
  static void logScreenView(String screenName) {
    logEvent('screen_view', parameters: {'screen_name': screenName});
  }

  /// Логировать действие пользователя
  static void logUserAction(String action, {Map<String, dynamic>? parameters}) {
    logEvent('user_action', parameters: {
      'action': action,
      ...?parameters,
    });
  }

  /// Логировать ошибку
  static void logError(String error, {Map<String, dynamic>? parameters}) {
    logEvent('error', parameters: {
      'error': error,
      ...?parameters,
    });
  }

  /// Установить свойство пользователя
  static void setUserProperty(String name, String value) {
    // TODO: Установить свойство пользователя
    print('User Property: $name = $value');
  }

  /// Установить ID пользователя
  static void setUserId(String userId) {
    // TODO: Установить ID пользователя
    print('User ID: $userId');
  }
}


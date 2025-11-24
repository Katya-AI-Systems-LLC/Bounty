import 'package:flutter/foundation.dart';

/// Конфигурация сборки
class BuildConfig {
  static const bool isDebug = kDebugMode;
  static const bool isProfile = kProfileMode;
  static const bool isRelease = kReleaseMode;

  /// Получить конфигурацию окружения
  static String get environment {
    if (isDebug) return 'debug';
    if (isProfile) return 'profile';
    return 'release';
  }

  /// Проверить, включена ли отладка
  static bool get isDebugMode => isDebug;

  /// Получить базовый URL API в зависимости от окружения
  static String getApiBaseUrl() {
    if (isDebug) {
      return 'https://api-dev.example.com';
    } else if (isProfile) {
      return 'https://api-staging.example.com';
    } else {
      return 'https://api.example.com';
    }
  }

  /// Включить ли логирование
  static bool get enableLogging => isDebug || isProfile;

  /// Включить ли аналитику
  static bool get enableAnalytics => isRelease || isProfile;

  /// Включить ли crashlytics
  static bool get enableCrashlytics => isRelease || isProfile;
}


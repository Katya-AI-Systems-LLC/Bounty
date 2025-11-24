/// Конфигурация окружения приложения
enum Environment {
  development,
  staging,
  production,
}

class AppEnvironment {
  static Environment _current = Environment.development;
  static Environment get current => _current;

  static void setEnvironment(Environment env) {
    _current = env;
  }

  static bool get isDevelopment => _current == Environment.development;
  static bool get isStaging => _current == Environment.staging;
  static bool get isProduction => _current == Environment.production;

  static String get apiBaseUrl {
    switch (_current) {
      case Environment.development:
        return 'https://dev-api.example.com';
      case Environment.staging:
        return 'https://staging-api.example.com';
      case Environment.production:
        return 'https://api.example.com';
    }
  }

  static String get appName {
    switch (_current) {
      case Environment.development:
        return 'Bug Bounty Hunter (Dev)';
      case Environment.staging:
        return 'Bug Bounty Hunter (Staging)';
      case Environment.production:
        return 'Bug Bounty Hunter';
    }
  }

  static bool get enableLogging => !isProduction;
  static bool get enableAnalytics => isProduction || isStaging;
  static bool get enableCrashReporting => isProduction || isStaging;
}


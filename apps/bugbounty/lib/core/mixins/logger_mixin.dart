import '../utils/logger.dart';

/// Mixin для логирования
mixin LoggerMixin {
  String get loggerName => runtimeType.toString();

  void logDebug(String message, [dynamic error, StackTrace? stackTrace]) {
    AppLogger.d('[$loggerName] $message', error, stackTrace);
  }

  void logInfo(String message, [dynamic error, StackTrace? stackTrace]) {
    AppLogger.i('[$loggerName] $message', error, stackTrace);
  }

  void logWarning(String message, [dynamic error, StackTrace? stackTrace]) {
    AppLogger.w('[$loggerName] $message', error, stackTrace);
  }

  void logError(String message, [dynamic error, StackTrace? stackTrace]) {
    AppLogger.e('[$loggerName] $message', error, stackTrace);
  }
}


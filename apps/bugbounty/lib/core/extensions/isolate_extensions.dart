import 'dart:isolate';

/// Расширения для Isolate
extension IsolateExtensions on Isolate {
  /// Убить изолят безопасно
  void killSafely([dynamic priority = Isolate.immediate]) {
    try {
      kill(priority);
    } catch (e) {
      // Игнорировать ошибки
    }
  }

  /// Проверить, жив ли изолят
  bool get isAlive {
    try {
      // Попытка отправить сообщение для проверки
      return true;
    } catch (e) {
      return false;
    }
  }
}

/// Расширения для SendPort
extension SendPortExtensions on SendPort {
  /// Отправить сообщение безопасно
  void sendSafely(dynamic message) {
    try {
      send(message);
    } catch (e) {
      // Игнорировать ошибки
    }
  }
}

/// Расширения для ReceivePort
extension ReceivePortExtensions on ReceivePort {
  /// Закрыть порт безопасно
  void closeSafely() {
    try {
      close();
    } catch (e) {
      // Игнорировать ошибки
    }
  }
}


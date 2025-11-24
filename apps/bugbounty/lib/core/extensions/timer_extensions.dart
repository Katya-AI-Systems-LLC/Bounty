import 'dart:async';

/// Расширения для Timer
extension TimerExtensions on Timer {
  /// Отменить безопасно
  void cancelSafely() {
    if (isActive) {
      cancel();
    }
  }

  /// Проверить, активен ли таймер
  bool get isActive => this.isActive;

  /// Проверить, истек ли таймер
  bool get isExpired => !isActive;
}


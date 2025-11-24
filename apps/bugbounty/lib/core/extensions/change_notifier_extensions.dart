import 'package:flutter/foundation.dart';

/// Расширения для ChangeNotifier
extension ChangeNotifierExtensions on ChangeNotifier {
  /// Уведомить слушателей безопасно
  void notifyListenersSafely() {
    if (hasListeners) {
      notifyListeners();
    }
  }

  /// Проверить, есть ли слушатели
  bool get hasListeners => this.hasListeners;
}


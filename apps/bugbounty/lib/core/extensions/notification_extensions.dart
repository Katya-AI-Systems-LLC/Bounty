import 'package:flutter/material.dart';

/// Расширения для Notification
extension NotificationExtensions on Notification {
  /// Обработать уведомление
  bool handle<T extends Notification>(bool Function(T notification) handler) {
    if (this is T) {
      return handler(this as T);
    }
    return false;
  }
}


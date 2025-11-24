import 'package:flutter/material.dart';

/// Расширения для OverscrollNotification
extension OverscrollNotificationExtensions on OverscrollNotification {
  /// Получить направление переполнения
  bool get isOverscrollingUp => overscroll < 0;

  /// Получить направление переполнения
  bool get isOverscrollingDown => overscroll > 0;

  /// Получить абсолютное значение переполнения
  double get absOverscroll => overscroll.abs();
}


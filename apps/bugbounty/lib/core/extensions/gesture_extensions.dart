import 'package:flutter/gestures.dart';

/// Расширения для Gesture
extension GestureExtensions on GestureRecognizer {
  /// Отменить распознавание
  void cancel() {
    rejectGesture(0);
  }

  /// Принять распознавание
  void accept() {
    resolve(GestureDisposition.accepted);
  }
}


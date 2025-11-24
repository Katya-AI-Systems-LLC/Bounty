import 'package:flutter/material.dart';

/// Расширения для FocusNode
extension FocusNodeExtensions on FocusNode {
  /// Установить фокус
  void requestFocusDelayed([Duration delay = const Duration(milliseconds: 100)]) {
    Future.delayed(delay, () {
      if (canRequestFocus) {
        requestFocus();
      }
    });
  }

  /// Убрать фокус
  void unfocus() {
    unfocus();
  }

  /// Переключить фокус
  void toggleFocus() {
    if (hasFocus) {
      unfocus();
    } else {
      requestFocus();
    }
  }
}


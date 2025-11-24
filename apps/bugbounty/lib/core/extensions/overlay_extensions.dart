import 'package:flutter/material.dart';

/// Расширения для Overlay
extension OverlayExtensions on BuildContext {
  /// Показать overlay
  OverlayEntry showOverlay(Widget child) {
    final overlay = Overlay.of(this);
    final entry = OverlayEntry(builder: (_) => child);
    overlay.insert(entry);
    return entry;
  }

  /// Скрыть overlay
  void hideOverlay(OverlayEntry entry) {
    entry.remove();
  }
}


import 'package:flutter/material.dart';

/// Расширения для IconData
extension IconDataExtensions on IconData {
  /// Создать иконку
  Widget toIcon({
    double? size,
    Color? color,
    String? semanticLabel,
  }) {
    return Icon(
      this,
      size: size,
      color: color,
      semanticLabel: semanticLabel,
    );
  }
}


import 'package:flutter/material.dart';

/// Расширения для InputDecoration
extension InputDecorationExtensions on InputDecoration {
  /// Создать копию с изменениями
  InputDecoration copyWith({
    String? labelText,
    String? helperText,
    String? hintText,
    String? errorText,
    Widget? icon,
    Widget? prefixIcon,
    Widget? suffixIcon,
    Color? fillColor,
    bool? filled,
    InputBorder? border,
    InputBorder? enabledBorder,
    InputBorder? focusedBorder,
    InputBorder? errorBorder,
    InputBorder? focusedErrorBorder,
    EdgeInsetsGeometry? contentPadding,
  }) {
    return InputDecoration(
      labelText: labelText ?? this.labelText,
      helperText: helperText ?? this.helperText,
      hintText: hintText ?? this.hintText,
      errorText: errorText ?? this.errorText,
      icon: icon ?? this.icon,
      prefixIcon: prefixIcon ?? this.prefixIcon,
      suffixIcon: suffixIcon ?? this.suffixIcon,
      fillColor: fillColor ?? this.fillColor,
      filled: filled ?? this.filled,
      border: border ?? this.border,
      enabledBorder: enabledBorder ?? this.enabledBorder,
      focusedBorder: focusedBorder ?? this.focusedBorder,
      errorBorder: errorBorder ?? this.errorBorder,
      focusedErrorBorder: focusedErrorBorder ?? this.focusedErrorBorder,
      contentPadding: contentPadding ?? this.contentPadding,
    );
  }

  /// Добавить иконку
  InputDecoration withIcon(Widget icon) => copyWith(icon: icon);

  /// Добавить префикс иконку
  InputDecoration withPrefixIcon(Widget icon) => copyWith(prefixIcon: icon);

  /// Добавить суффикс иконку
  InputDecoration withSuffixIcon(Widget icon) => copyWith(suffixIcon: icon);

  /// Добавить подсказку
  InputDecoration withHint(String hint) => copyWith(hintText: hint);

  /// Добавить метку
  InputDecoration withLabel(String label) => copyWith(labelText: label);

  /// Добавить ошибку
  InputDecoration withError(String error) => copyWith(errorText: error);
}


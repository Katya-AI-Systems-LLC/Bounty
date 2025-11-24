import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

/// Помощник для accessibility
class AccessibilityHelper {
  /// Обернуть виджет в Semantics с базовыми свойствами
  static Widget makeAccessible({
    required Widget child,
    String? label,
    String? value,
    String? hint,
    bool? button,
    bool? header,
    bool? image,
    bool? textField,
    bool? link,
    bool? selected,
    bool? enabled,
    bool? checked,
    bool? toggled,
    bool? focused,
    bool? obscured,
    bool? readOnly,
    bool? required,
    bool? hidden,
    VoidCallback? onTap,
    VoidCallback? onLongPress,
  }) {
    return Semantics(
      label: label,
      value: value,
      hint: hint,
      button: button,
      header: header,
      image: image,
      textField: textField,
      link: link,
      selected: selected,
      enabled: enabled,
      checked: checked,
      toggled: toggled,
      focused: focused,
      obscured: obscured,
      readOnly: readOnly,
      required: required,
      hidden: hidden,
      onTap: onTap,
      onLongPress: onLongPress,
      child: child,
    );
  }

  /// Сделать кнопку доступной
  static Widget makeButtonAccessible({
    required Widget child,
    required String label,
    String? hint,
    VoidCallback? onTap,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      button: true,
      onTap: onTap,
      child: child,
    );
  }

  /// Сделать текстовое поле доступным
  static Widget makeTextFieldAccessible({
    required Widget child,
    required String label,
    String? hint,
    String? value,
    bool? readOnly,
    bool? required,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      value: value,
      textField: true,
      readOnly: readOnly,
      required: required,
      child: child,
    );
  }

  /// Сделать изображение доступным
  static Widget makeImageAccessible({
    required Widget child,
    required String label,
  }) {
    return Semantics(
      label: label,
      image: true,
      child: child,
    );
  }
}

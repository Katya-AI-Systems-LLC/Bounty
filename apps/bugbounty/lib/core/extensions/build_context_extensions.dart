import 'package:flutter/material.dart';
import '../utils/theme_helper.dart';
import '../utils/device_info.dart';
import '../widgets/responsive_builder.dart';

/// Расширения для BuildContext
extension BuildContextExtensions on BuildContext {
  /// Получить тему
  ThemeData get theme => Theme.of(this);

  /// Получить цветовую схему
  ColorScheme get colorScheme => theme.colorScheme;

  /// Получить текстовую тему
  TextTheme get textTheme => theme.textTheme;

  /// Получить медиа запрос
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  /// Получить размер экрана
  Size get screenSize => mediaQuery.size;

  /// Получить ширину экрана
  double get screenWidth => screenSize.width;

  /// Получить высоту экрана
  double get screenHeight => screenSize.height;

  /// Получить padding
  EdgeInsets get padding => mediaQuery.padding;

  /// Получить view padding
  EdgeInsets get viewPadding => mediaQuery.viewPadding;

  /// Получить view insets
  EdgeInsets get viewInsets => mediaQuery.viewInsets;

  /// Проверить, является ли мобильным
  bool get isMobile => ResponsiveExtension(this).isMobile;

  /// Проверить, является ли планшетом
  bool get isTablet => ResponsiveExtension(this).isTablet;

  /// Проверить, является ли десктопом
  bool get isDesktop => ResponsiveExtension(this).isDesktop;

  /// Получить цвет поверхности
  Color get surfaceColor => ThemeHelper.getSurfaceColor(this);

  /// Получить цвет фона
  Color get backgroundColor => ThemeHelper.getBackgroundColor(this);

  /// Получить цвет текста
  Color get textColor => ThemeHelper.getTextColor(this);

  /// Получить цвет заголовка
  Color get titleColor => ThemeHelper.getTitleColor(this);

  /// Получить цвет ошибки
  Color get errorColor => ThemeHelper.getErrorColor(this);

  /// Получить цвет успеха
  Color get successColor => ThemeHelper.getSuccessColor(this);

  /// Проверить, является ли тема темной
  bool get isDarkTheme => ThemeHelper.isDarkTheme(this);

  /// Показать snackbar
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? errorColor : colorScheme.primary,
      ),
    );
  }

  /// Показать диалог
  Future<T?> showDialog<T>({
    required Widget Function(BuildContext) builder,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: this,
      barrierDismissible: barrierDismissible,
      builder: builder,
    );
  }

  /// Показать bottom sheet
  Future<T?> showBottomSheet<T>({
    required Widget Function(BuildContext) builder,
    bool isDismissible = true,
    bool enableDrag = true,
  }) {
    return showModalBottomSheet<T>(
      context: this,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      builder: builder,
    );
  }

  /// Навигация назад
  void pop<T>([T? result]) {
    Navigator.of(this).pop(result);
  }

  /// Перейти на страницу
  Future<T?> push<T>(Widget page) {
    return Navigator.of(this).push<T>(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  /// Заменить страницу
  Future<T?> pushReplacement<T>(Widget page) {
    return Navigator.of(this).pushReplacement<T, void>(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  /// Перейти и удалить все предыдущие
  Future<T?> pushAndRemoveUntil<T>(Widget page) {
    return Navigator.of(this).pushAndRemoveUntil<T>(
      MaterialPageRoute(builder: (_) => page),
      (route) => false,
    );
  }
}


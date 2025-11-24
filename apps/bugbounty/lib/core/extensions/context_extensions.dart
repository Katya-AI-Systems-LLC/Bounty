import 'package:flutter/material.dart';
import '../utils/theme_helper.dart';
import '../widgets/responsive_builder.dart';

/// Расширения для BuildContext
extension ContextExtensions on BuildContext {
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

  /// Проверить, является ли мобильным
  bool get isMobile => screenWidth < Breakpoints.mobile;

  /// Проверить, является ли планшетом
  bool get isTablet =>
      screenWidth >= Breakpoints.mobile && screenWidth < Breakpoints.desktop;

  /// Проверить, является ли десктопом
  bool get isDesktop => screenWidth >= Breakpoints.desktop;

  /// Получить цвет по brightness
  Color getColorByBrightness(Color lightColor, Color darkColor) {
    return ThemeHelper.getColorByBrightness(this, lightColor, darkColor);
  }

  /// Получить контрастный цвет
  Color getContrastColor(Color color) => ThemeHelper.getContrastColor(color);

  /// Проверить, является ли тема темной
  bool get isDarkTheme => ThemeHelper.isDarkTheme(this);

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
    required WidgetBuilder builder,
    bool barrierDismissible = true,
    Color? barrierColor,
    String? barrierLabel,
    bool useSafeArea = true,
    bool useRootNavigator = false,
    RouteSettings? routeSettings,
  }) {
    return showDialog<T>(
      context: this,
      builder: builder,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      barrierLabel: barrierLabel,
      useSafeArea: useSafeArea,
      useRootNavigator: useRootNavigator,
      routeSettings: routeSettings,
    );
  }

  /// Показать bottom sheet
  Future<T?> showBottomSheet<T>({
    required WidgetBuilder builder,
    Color? backgroundColor,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    Color? barrierColor,
    bool isScrollControlled = false,
    bool useRootNavigator = false,
    bool isDismissible = true,
    bool enableDrag = true,
    RouteSettings? routeSettings,
    AnimationController? transitionAnimationController,
    Offset? anchorPoint,
  }) {
    return showModalBottomSheet<T>(
      context: this,
      builder: builder,
      backgroundColor: backgroundColor,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      barrierColor: barrierColor,
      isScrollControlled: isScrollControlled,
      useRootNavigator: useRootNavigator,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      routeSettings: routeSettings,
      transitionAnimationController: transitionAnimationController,
      anchorPoint: anchorPoint,
    );
  }

  /// Навигация назад
  void pop<T>([T? result]) {
    Navigator.of(this).pop(result);
  }

  /// Перейти на страницу
  Future<T?> push<T>(Route<T> route) {
    return Navigator.of(this).push(route);
  }

  /// Заменить текущую страницу
  Future<T?> pushReplacement<T>(Route<T> newRoute, {T? result}) {
    return Navigator.of(this).pushReplacement(newRoute, result: result);
  }

  /// Перейти и удалить все предыдущие
  Future<T?> pushAndRemoveUntil<T>(
    Route<T> newRoute,
    bool Function(Route) predicate,
  ) {
    return Navigator.of(this).pushAndRemoveUntil(newRoute, predicate);
  }
}


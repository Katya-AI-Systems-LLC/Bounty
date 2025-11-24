import 'package:flutter/material.dart';

/// Расширения для Widget
extension WidgetExtensions on Widget {
  /// Обернуть в Padding
  Widget padding(EdgeInsetsGeometry padding) {
    return Padding(padding: padding, child: this);
  }

  /// Обернуть в Center
  Widget get centered => Center(child: this);

  /// Обернуть в Expanded
  Widget get expanded => Expanded(child: this);

  /// Обернуть в Flexible
  Widget flexible({int flex = 1}) => Flexible(flex: flex, child: this);

  /// Обернуть в SizedBox
  Widget sized({double? width, double? height}) {
    return SizedBox(width: width, height: height, child: this);
  }

  /// Обернуть в Container
  Widget container({
    Color? color,
    Decoration? decoration,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? margin,
    double? width,
    double? height,
  }) {
    return Container(
      color: color,
      decoration: decoration,
      padding: padding,
      margin: margin,
      width: width,
      height: height,
      child: this,
    );
  }

  /// Обернуть в Card
  Widget card({
    Color? color,
    EdgeInsetsGeometry? margin,
    double? elevation,
  }) {
    return Card(
      color: color,
      margin: margin,
      elevation: elevation,
      child: this,
    );
  }

  /// Обернуть в InkWell
  Widget inkWell({
    VoidCallback? onTap,
    VoidCallback? onLongPress,
  }) {
    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      child: this,
    );
  }

  /// Обернуть в GestureDetector
  Widget gesture({
    VoidCallback? onTap,
    VoidCallback? onDoubleTap,
    VoidCallback? onLongPress,
  }) {
    return GestureDetector(
      onTap: onTap,
      onDoubleTap: onDoubleTap,
      onLongPress: onLongPress,
      child: this,
    );
  }

  /// Обернуть в Opacity
  Widget opacity(double opacity) {
    return Opacity(opacity: opacity, child: this);
  }

  /// Обернуть в Visibility
  Widget visible(bool visible) {
    return Visibility(visible: visible, child: this);
  }

  /// Обернуть в SafeArea
  Widget safeArea({
    bool top = true,
    bool bottom = true,
    bool left = true,
    bool right = true,
  }) {
    return SafeArea(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: this,
    );
  }

  /// Обернуть в Hero
  Widget hero(String tag) {
    return Hero(tag: tag, child: this);
  }

  /// Обернуть в Tooltip
  Widget tooltip(String message) {
    return Tooltip(message: message, child: this);
  }

  /// Обернуть в Semantics
  Widget semantics({
    String? label,
    String? hint,
    bool? button,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      button: button,
      child: this,
    );
  }
}


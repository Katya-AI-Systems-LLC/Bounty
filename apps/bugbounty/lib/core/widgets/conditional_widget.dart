import 'package:flutter/material.dart';

/// Виджет, который условно показывает один из двух виджетов
class ConditionalWidget extends StatelessWidget {
  final bool condition;
  final Widget trueWidget;
  final Widget falseWidget;

  const ConditionalWidget({
    super.key,
    required this.condition,
    required this.trueWidget,
    required this.falseWidget,
  });

  @override
  Widget build(BuildContext context) {
    return condition ? trueWidget : falseWidget;
  }
}

/// Виджет, который условно показывает виджет или ничего
class ConditionalVisibility extends StatelessWidget {
  final bool visible;
  final Widget child;
  final Widget? replacement;

  const ConditionalVisibility({
    super.key,
    required this.visible,
    required this.child,
    this.replacement,
  });

  @override
  Widget build(BuildContext context) {
    if (visible) {
      return child;
    }
    return replacement ?? const SizedBox.shrink();
  }
}


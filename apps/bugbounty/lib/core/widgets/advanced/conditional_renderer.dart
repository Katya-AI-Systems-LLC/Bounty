import 'package:flutter/material.dart';

/// Виджет для условного рендеринга с поддержкой нескольких условий
class ConditionalRenderer extends StatelessWidget {
  final bool condition;
  final Widget trueWidget;
  final Widget? falseWidget;
  final Widget? loadingWidget;
  final bool isLoading;

  const ConditionalRenderer({
    super.key,
    required this.condition,
    required this.trueWidget,
    this.falseWidget,
    this.loadingWidget,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading && loadingWidget != null) {
      return loadingWidget!;
    }
    return condition ? trueWidget : (falseWidget ?? const SizedBox.shrink());
  }
}

/// Виджет для множественного условного рендеринга
class MultiConditionalRenderer extends StatelessWidget {
  final List<ConditionalCase> cases;
  final Widget? defaultWidget;

  const MultiConditionalRenderer({
    super.key,
    required this.cases,
    this.defaultWidget,
  });

  @override
  Widget build(BuildContext context) {
    for (final case_ in cases) {
      if (case_.condition()) {
        return case_.widget;
      }
    }
    return defaultWidget ?? const SizedBox.shrink();
  }
}

/// Кейс для условного рендеринга
class ConditionalCase {
  final bool Function() condition;
  final Widget widget;

  ConditionalCase({
    required this.condition,
    required this.widget,
  });
}

/// Виджет для рендеринга на основе значения
class ValueRenderer<T> extends StatelessWidget {
  final T value;
  final Map<T, Widget Function()> builders;
  final Widget Function()? defaultBuilder;

  const ValueRenderer({
    super.key,
    required this.value,
    required this.builders,
    this.defaultBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final builder = builders[value];
    if (builder != null) {
      return builder();
    }
    return defaultBuilder?.call() ?? const SizedBox.shrink();
  }
}


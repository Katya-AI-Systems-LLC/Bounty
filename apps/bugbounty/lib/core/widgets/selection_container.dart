import 'package:flutter/material.dart';

/// Контейнер для выделения текста
class SelectionContainer extends StatelessWidget {
  final Widget child;
  final SelectionContainerDelegate? delegate;

  const SelectionContainer({
    super.key,
    required this.child,
    this.delegate,
  });

  @override
  Widget build(BuildContext context) {
    return SelectionContainer.maybeOf(context) != null
        ? child
        : SelectionContainer(
            delegate: delegate ?? DefaultSelectionContainerDelegate(),
            child: child,
          );
  }
}


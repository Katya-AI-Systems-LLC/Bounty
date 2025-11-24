import 'package:flutter/material.dart';

/// Виджет, исключающий семантику
class ExcludeSemanticsWidget extends StatelessWidget {
  final Widget child;
  final bool excluding;

  const ExcludeSemanticsWidget({
    super.key,
    required this.child,
    this.excluding = true,
  });

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      excluding: excluding,
      child: child,
    );
  }
}


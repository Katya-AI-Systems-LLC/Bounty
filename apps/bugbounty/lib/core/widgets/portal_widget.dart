import 'package:flutter/material.dart';

/// Виджет для портала (отображение поверх всего)
class PortalWidget extends StatelessWidget {
  final Widget child;
  final String? portalName;

  const PortalWidget({
    super.key,
    required this.child,
    this.portalName,
  });

  @override
  Widget build(BuildContext context) {
    return Overlay(
      initialEntries: [
        OverlayEntry(
          builder: (context) => child,
        ),
      ],
    );
  }
}


import 'package:flutter/material.dart';
import '../widgets/context_menu.dart';

/// Расширения для контекстного меню
extension ContextMenuExtensions on Widget {
  /// Добавить контекстное меню
  Widget withContextMenu(List<ContextMenuItem> items) {
    return ContextMenu(
      items: items,
      child: this,
    );
  }
}


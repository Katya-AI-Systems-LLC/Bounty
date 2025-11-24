import 'package:flutter/material.dart';

/// Виджет списка карточек
class CardListWidget<T> extends StatelessWidget {
  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final EdgeInsets? padding;
  final double? spacing;
  final ScrollPhysics? physics;
  final bool shrinkWrap;
  final Widget? separator;

  const CardListWidget({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.padding,
    this.spacing,
    this.physics,
    this.shrinkWrap = false,
    this.separator,
  });

  @override
  Widget build(BuildContext context) {
    if (separator != null) {
      return ListView.separated(
        padding: padding ?? const EdgeInsets.all(16),
        physics: physics,
        shrinkWrap: shrinkWrap,
        itemCount: items.length,
        separatorBuilder: (context, index) => separator!,
        itemBuilder: (context, index) {
          return itemBuilder(context, items[index], index);
        },
      );
    }

    return ListView.builder(
      padding: padding ?? const EdgeInsets.all(16),
      physics: physics,
      shrinkWrap: shrinkWrap,
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(bottom: spacing ?? 12),
          child: itemBuilder(context, items[index], index),
        );
      },
    );
  }
}


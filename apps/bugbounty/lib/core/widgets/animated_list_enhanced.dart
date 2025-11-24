import 'package:flutter/material.dart';

/// Улучшенный AnimatedList
class AnimatedListEnhanced extends StatelessWidget {
  final AnimatedListStateKey key;
  final Widget Function(BuildContext context, int index, Animation<double> animation) itemBuilder;
  final int? initialItemCount;
  final ScrollController? controller;
  final bool reverse;
  final ScrollPhysics? physics;
  final bool shrinkWrap;
  final EdgeInsetsGeometry? padding;
  final Clip clipBehavior;
  final Axis scrollDirection;

  const AnimatedListEnhanced({
    super.key,
    required this.key,
    required this.itemBuilder,
    this.initialItemCount,
    this.controller,
    this.reverse = false,
    this.physics,
    this.shrinkWrap = false,
    this.padding,
    this.clipBehavior = Clip.hardEdge,
    this.scrollDirection = Axis.vertical,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedList(
      key: key,
      initialItemCount: initialItemCount,
      itemBuilder: itemBuilder,
      controller: controller,
      reverse: reverse,
      physics: physics,
      shrinkWrap: shrinkWrap,
      padding: padding,
      clipBehavior: clipBehavior,
      scrollDirection: scrollDirection,
    );
  }
}


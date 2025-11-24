import 'package:flutter/material.dart';

/// Оптимизатор для списков
class ListOptimizer {
  /// Создать оптимизированный ListView
  static Widget optimizedListView({
    required int itemCount,
    required Widget Function(BuildContext, int) itemBuilder,
    ScrollController? controller,
    EdgeInsets? padding,
    bool shrinkWrap = false,
    bool reverse = false,
    ScrollPhysics? physics,
  }) {
    return ListView.builder(
      controller: controller,
      padding: padding,
      shrinkWrap: shrinkWrap,
      reverse: reverse,
      physics: physics,
      itemCount: itemCount,
      itemBuilder: itemBuilder,
      cacheExtent: 250, // Оптимизация кэширования
      addAutomaticKeepAlives: false, // Отключить автоматическое сохранение состояния
      addRepaintBoundaries: true, // Добавить границы перерисовки
    );
  }

  /// Создать оптимизированный GridView
  static Widget optimizedGridView({
    required int itemCount,
    required Widget Function(BuildContext, int) itemBuilder,
    required int crossAxisCount,
    double? crossAxisSpacing,
    double? mainAxisSpacing,
    double? childAspectRatio,
    ScrollController? controller,
    EdgeInsets? padding,
    bool shrinkWrap = false,
    ScrollPhysics? physics,
  }) {
    return GridView.builder(
      controller: controller,
      padding: padding,
      shrinkWrap: shrinkWrap,
      physics: physics,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: crossAxisSpacing ?? 0,
        mainAxisSpacing: mainAxisSpacing ?? 0,
        childAspectRatio: childAspectRatio ?? 1,
      ),
      itemCount: itemCount,
      itemBuilder: itemBuilder,
      cacheExtent: 250,
      addAutomaticKeepAlives: false,
      addRepaintBoundaries: true,
    );
  }

  /// Создать оптимизированный SliverList
  static Widget optimizedSliverList({
    required int itemCount,
    required Widget Function(BuildContext, int) itemBuilder,
  }) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        itemBuilder,
        childCount: itemCount,
        addAutomaticKeepAlives: false,
        addRepaintBoundaries: true,
      ),
    );
  }

  /// Создать оптимизированный SliverGrid
  static Widget optimizedSliverGrid({
    required int itemCount,
    required Widget Function(BuildContext, int) itemBuilder,
    required int crossAxisCount,
    double? crossAxisSpacing,
    double? mainAxisSpacing,
    double? childAspectRatio,
  }) {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        itemBuilder,
        childCount: itemCount,
        addAutomaticKeepAlives: false,
        addRepaintBoundaries: true,
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: crossAxisSpacing ?? 0,
        mainAxisSpacing: mainAxisSpacing ?? 0,
        childAspectRatio: childAspectRatio ?? 1,
      ),
    );
  }
}

/// Оптимизированный виджет для элементов списка
class OptimizedListItem extends StatelessWidget {
  final Widget child;
  final bool keepAlive;

  const OptimizedListItem({
    super.key,
    required this.child,
    this.keepAlive = false,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: keepAlive
          ? KeepAlive(child: child)
          : child,
    );
  }
}

/// KeepAlive обертка
class KeepAlive extends StatefulWidget {
  final Widget child;

  const KeepAlive({super.key, required this.child});

  @override
  State<KeepAlive> createState() => _KeepAliveState();
}

class _KeepAliveState extends State<KeepAlive>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}


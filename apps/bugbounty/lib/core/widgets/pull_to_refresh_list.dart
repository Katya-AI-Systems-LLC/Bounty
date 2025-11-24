import 'package:flutter/material.dart';

/// Список с pull-to-refresh функциональностью
class PullToRefreshList<T> extends StatelessWidget {
  final List<T> items;
  final Future<void> Function() onRefresh;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget? emptyWidget;
  final Widget? loadingWidget;
  final ScrollController? controller;
  final EdgeInsets? padding;

  const PullToRefreshList({
    super.key,
    required this.items,
    required this.onRefresh,
    required this.itemBuilder,
    this.emptyWidget,
    this.loadingWidget,
    this.controller,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.7,
            child: emptyWidget ?? const Center(
              child: Text('No items found'),
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        controller: controller,
        padding: padding,
        itemCount: items.length,
        itemBuilder: (context, index) {
          return itemBuilder(context, items[index], index);
        },
      ),
    );
  }
}


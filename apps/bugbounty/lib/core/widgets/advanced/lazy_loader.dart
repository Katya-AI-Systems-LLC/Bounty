import 'package:flutter/material.dart';

/// Виджет для ленивой загрузки контента
class LazyLoader extends StatefulWidget {
  final Future<Widget> Function() loader;
  final Widget? loadingWidget;
  final Widget? errorWidget;
  final Duration? delay;

  const LazyLoader({
    super.key,
    required this.loader,
    this.loadingWidget,
    this.errorWidget,
    this.delay,
  });

  @override
  State<LazyLoader> createState() => _LazyLoaderState();
}

class _LazyLoaderState extends State<LazyLoader> {
  Future<Widget>? _future;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    setState(() {
      _isLoading = true;
    });

    Future<Widget> loadFuture = widget.loader();

    if (widget.delay != null) {
      loadFuture = Future.delayed(widget.delay!, () => widget.loader());
    }

    setState(() {
      _future = loadFuture;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return widget.loadingWidget ?? const CircularProgressIndicator();
    }

    if (_future == null) {
      return widget.errorWidget ?? const SizedBox.shrink();
    }

    return FutureBuilder<Widget>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return widget.loadingWidget ?? const CircularProgressIndicator();
        }

        if (snapshot.hasError) {
          return widget.errorWidget ?? 
            Center(child: Text('Error: ${snapshot.error}'));
        }

        if (snapshot.hasData) {
          return snapshot.data!;
        }

        return widget.errorWidget ?? const SizedBox.shrink();
      },
    );
  }
}

/// Виджет для ленивой загрузки списка
class LazyListLoader<T> extends StatefulWidget {
  final Future<List<T>> Function() loader;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget? loadingWidget;
  final Widget? errorWidget;
  final Widget? emptyWidget;

  const LazyListLoader({
    super.key,
    required this.loader,
    required this.itemBuilder,
    this.loadingWidget,
    this.errorWidget,
    this.emptyWidget,
  });

  @override
  State<LazyListLoader> createState() => _LazyListLoaderState<T>();
}

class _LazyListLoaderState<T> extends State<LazyListLoader<T>> {
  Future<List<T>>? _future;

  @override
  void initState() {
    super.initState();
    _future = widget.loader();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<T>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return widget.loadingWidget ?? const CircularProgressIndicator();
        }

        if (snapshot.hasError) {
          return widget.errorWidget ?? 
            Center(child: Text('Error: ${snapshot.error}'));
        }

        if (snapshot.hasData) {
          final items = snapshot.data!;
          if (items.isEmpty) {
            return widget.emptyWidget ?? 
              const Center(child: Text('No items'));
          }
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              return widget.itemBuilder(context, items[index], index);
            },
          );
        }

        return widget.errorWidget ?? const SizedBox.shrink();
      },
    );
  }
}


import 'package:flutter/material.dart';

/// Виджет для бесконечной прокрутки
class InfiniteScroll<T> extends StatefulWidget {
  final Future<List<T>> Function(int page, int pageSize) loadMore;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget? loadingWidget;
  final Widget? errorWidget;
  final Widget? emptyWidget;
  final int pageSize;
  final ScrollController? controller;

  const InfiniteScroll({
    super.key,
    required this.loadMore,
    required this.itemBuilder,
    this.loadingWidget,
    this.errorWidget,
    this.emptyWidget,
    this.pageSize = 20,
    this.controller,
  });

  @override
  State<InfiniteScroll<T>> createState() => _InfiniteScrollState<T>();
}

class _InfiniteScrollState<T> extends State<InfiniteScroll<T>> {
  final List<T> _items = [];
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 1;
  String? _error;

  @override
  void initState() {
    super.initState();
    (widget.controller ?? _scrollController).addListener(_onScroll);
    _loadMore();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _scrollController.dispose();
    } else {
      _scrollController.removeListener(_onScroll);
    }
    super.dispose();
  }

  void _onScroll() {
    final controller = widget.controller ?? _scrollController;
    if (controller.position.pixels >= controller.position.maxScrollExtent * 0.8) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    if (_isLoading || !_hasMore) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final newItems = await widget.loadMore(_currentPage, widget.pageSize);
      
      setState(() {
        if (newItems.isEmpty) {
          _hasMore = false;
        } else {
          _items.addAll(newItems);
          _currentPage++;
        }
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty && _isLoading) {
      return widget.loadingWidget ?? const Center(child: CircularProgressIndicator());
    }

    if (_items.isEmpty && _error != null) {
      return widget.errorWidget ?? 
        Center(child: Text('Error: $_error'));
    }

    if (_items.isEmpty) {
      return widget.emptyWidget ?? 
        const Center(child: Text('No items'));
    }

    return ListView.builder(
      controller: widget.controller ?? _scrollController,
      itemCount: _items.length + (_hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= _items.length) {
          return _isLoading
              ? (widget.loadingWidget ?? const Center(child: CircularProgressIndicator()))
              : const SizedBox.shrink();
        }
        return widget.itemBuilder(context, _items[index], index);
      },
    );
  }
}


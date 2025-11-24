import 'package:flutter/material.dart';

/// Продвинутый StatefulBuilder с дополнительными возможностями
class AdvancedStatefulBuilder extends StatefulWidget {
  final Widget Function(BuildContext context, AdvancedStateSetter setState) builder;
  final VoidCallback? onInit;
  final VoidCallback? onDispose;
  final List<Object?>? keys;

  const AdvancedStatefulBuilder({
    super.key,
    required this.builder,
    this.onInit,
    this.onDispose,
    this.keys,
  });

  @override
  State<AdvancedStatefulBuilder> createState() => _AdvancedStatefulBuilderState();
}

class _AdvancedStatefulBuilderState extends State<AdvancedStatefulBuilder> {
  @override
  void initState() {
    super.initState();
    widget.onInit?.call();
  }

  @override
  void dispose() {
    widget.onDispose?.call();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(
      context,
      (VoidCallback fn) {
        if (mounted) {
          setState(fn);
        }
      },
    );
  }
}

/// Расширенный setter для состояния
typedef AdvancedStateSetter = void Function(VoidCallback fn);

/// StatefulBuilder с поддержкой ключей
class KeyedStatefulBuilder extends StatefulWidget {
  final Widget Function(BuildContext context, VoidCallback setState) builder;
  final List<Object?> keys;

  const KeyedStatefulBuilder({
    super.key,
    required this.builder,
    required this.keys,
  });

  @override
  State<KeyedStatefulBuilder> createState() => _KeyedStatefulBuilderState();
}

class _KeyedStatefulBuilderState extends State<KeyedStatefulBuilder> {
  @override
  void didUpdateWidget(KeyedStatefulBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.keys != oldWidget.keys) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, () {
      if (mounted) {
        setState(() {});
      }
    });
  }
}


import 'package:flutter/widgets.dart';

/// Виджет, который сохраняет состояние
class KeepAliveWidget extends StatefulWidget {
  final Widget child;
  final bool keepAlive;

  const KeepAliveWidget({
    super.key,
    required this.child,
    this.keepAlive = true,
  });

  @override
  State<KeepAliveWidget> createState() => _KeepAliveWidgetState();
}

class _KeepAliveWidgetState extends State<KeepAliveWidget>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => widget.keepAlive;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}


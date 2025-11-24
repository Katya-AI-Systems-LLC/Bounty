import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Виджет карточки с возможностью раскрытия
class ExpandableCardWidget extends StatefulWidget {
  final String title;
  final Widget child;
  final Widget? leading;
  final Widget? trailing;
  final bool initiallyExpanded;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final VoidCallback? onExpandedChanged;

  const ExpandableCardWidget({
    super.key,
    required this.title,
    required this.child,
    this.leading,
    this.trailing,
    this.initiallyExpanded = false,
    this.padding,
    this.backgroundColor,
    this.onExpandedChanged,
  });

  @override
  State<ExpandableCardWidget> createState() => _ExpandableCardWidgetState();
}

class _ExpandableCardWidgetState extends State<ExpandableCardWidget> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
  }

  void _toggleExpanded() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
    widget.onExpandedChanged?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: widget.backgroundColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: widget.leading,
            title: Text(
              widget.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.trailing != null) widget.trailing!,
                IconButton(
                  icon: Icon(
                    _isExpanded ? Icons.expand_less : Icons.expand_more,
                  ),
                  onPressed: _toggleExpanded,
                ),
              ],
            ),
            onTap: _toggleExpanded,
          ),
          if (_isExpanded)
            Padding(
              padding: widget.padding ?? const EdgeInsets.all(16),
              child: widget.child,
            )
                .animate()
                .fadeIn(duration: 200.ms)
                .slideY(begin: -0.1, end: 0),
        ],
      ),
    );
  }
}


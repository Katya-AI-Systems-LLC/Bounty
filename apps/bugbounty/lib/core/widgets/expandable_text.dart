import 'package:flutter/material.dart';

/// Текст с возможностью раскрытия
class ExpandableText extends StatefulWidget {
  final String text;
  final int maxLength;
  final TextStyle? textStyle;
  final TextStyle? linkStyle;
  final String expandText;
  final String collapseText;

  const ExpandableText({
    super.key,
    required this.text,
    this.maxLength = 100,
    this.textStyle,
    this.linkStyle,
    this.expandText = 'Show more',
    this.collapseText = 'Show less',
  });

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    if (widget.text.length <= widget.maxLength) {
      return Text(
        widget.text,
        style: widget.textStyle,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _isExpanded
              ? widget.text
              : '${widget.text.substring(0, widget.maxLength)}...',
          style: widget.textStyle,
        ),
        const SizedBox(height: 4),
        InkWell(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          child: Text(
            _isExpanded ? widget.collapseText : widget.expandText,
            style: widget.linkStyle ??
                TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ],
    );
  }
}


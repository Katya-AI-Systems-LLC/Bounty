import 'package:flutter/material.dart';

/// Виджет текста с возможностью раскрытия
class ExpandableTextWidget extends StatefulWidget {
  final String text;
  final int maxLines;
  final TextStyle? textStyle;
  final String expandText;
  final String collapseText;
  final Color? linkColor;
  final TextAlign textAlign;

  const ExpandableTextWidget({
    super.key,
    required this.text,
    this.maxLines = 3,
    this.textStyle,
    this.expandText = 'Show more',
    this.collapseText = 'Show less',
    this.linkColor,
    this.textAlign = TextAlign.start,
  });

  @override
  State<ExpandableTextWidget> createState() => _ExpandableTextWidgetState();
}

class _ExpandableTextWidgetState extends State<ExpandableTextWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textStyle = widget.textStyle ?? theme.textTheme.bodyMedium;
    final linkColor = widget.linkColor ?? theme.primaryColor;

    return LayoutBuilder(
      builder: (context, constraints) {
        final textPainter = TextPainter(
          text: TextSpan(text: widget.text, style: textStyle),
          maxLines: widget.maxLines,
          textDirection: TextDirection.ltr,
        );
        textPainter.layout(maxWidth: constraints.maxWidth);

        final isTextOverflowing = textPainter.didExceedMaxLines;

        if (!isTextOverflowing) {
          return Text(
            widget.text,
            style: textStyle,
            textAlign: widget.textAlign,
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.text,
              style: textStyle,
              textAlign: widget.textAlign,
              maxLines: _isExpanded ? null : widget.maxLines,
              overflow: _isExpanded ? null : TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            GestureDetector(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              child: Text(
                _isExpanded ? widget.collapseText : widget.expandText,
                style: textStyle?.copyWith(
                  color: linkColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}


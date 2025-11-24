import 'package:flutter/material.dart';

/// Виджет рейтинга со звездами
class RatingWidget extends StatefulWidget {
  final double rating;
  final int maxRating;
  final ValueChanged<double>? onRatingChanged;
  final bool readOnly;
  final double starSize;
  final Color? starColor;
  final Color? emptyStarColor;
  final IconData filledIcon;
  final IconData emptyIcon;

  const RatingWidget({
    super.key,
    required this.rating,
    this.maxRating = 5,
    this.onRatingChanged,
    this.readOnly = false,
    this.starSize = 24.0,
    this.starColor,
    this.emptyStarColor,
    this.filledIcon = Icons.star,
    this.emptyIcon = Icons.star_border,
  });

  @override
  State<RatingWidget> createState() => _RatingWidgetState();
}

class _RatingWidgetState extends State<RatingWidget> {
  late double _currentRating;

  @override
  void initState() {
    super.initState();
    _currentRating = widget.rating;
  }

  @override
  void didUpdateWidget(RatingWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.rating != widget.rating) {
      _currentRating = widget.rating;
    }
  }

  void _updateRating(double rating) {
    if (widget.readOnly) return;

    setState(() {
      _currentRating = rating;
    });
    widget.onRatingChanged?.call(rating);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final starColor = widget.starColor ?? theme.primaryColor;
    final emptyStarColor = widget.emptyStarColor ?? Colors.grey[300]!;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.maxRating, (index) {
        final ratingValue = index + 1.0;
        final isFilled = ratingValue <= _currentRating;
        final isHalfFilled = ratingValue - 0.5 <= _currentRating && _currentRating < ratingValue;

        return GestureDetector(
          onTap: widget.readOnly ? null : () => _updateRating(ratingValue),
          child: Icon(
            isFilled ? widget.filledIcon : widget.emptyIcon,
            size: widget.starSize,
            color: isFilled || isHalfFilled ? starColor : emptyStarColor,
          ),
        );
      }),
    );
  }
}

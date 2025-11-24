import 'package:flutter/material.dart';

/// IconButton с бейджем
class IconButtonWithBadge extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final int? badgeCount;
  final String? badgeText;
  final Color? badgeColor;
  final Color? iconColor;
  final double? iconSize;

  const IconButtonWithBadge({
    super.key,
    required this.icon,
    this.onPressed,
    this.badgeCount,
    this.badgeText,
    this.badgeColor,
    this.iconColor,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          icon: Icon(icon, color: iconColor, size: iconSize),
          onPressed: onPressed,
        ),
        if (badgeCount != null || badgeText != null)
          Positioned(
            right: 4,
            top: 4,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: badgeColor ?? Colors.red,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(
                minWidth: 16,
                minHeight: 16,
              ),
              child: Center(
                child: Text(
                  badgeText ?? badgeCount.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}


import 'package:flutter/material.dart';

/// Виджет аватара с различными опциями
class AvatarWidget extends StatelessWidget {
  final String? imageUrl;
  final String? initials;
  final IconData? icon;
  final double size;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool showBorder;
  final Color? borderColor;
  final double? borderWidth;
  final Widget? badge;
  final VoidCallback? onTap;

  const AvatarWidget({
    super.key,
    this.imageUrl,
    this.initials,
    this.icon,
    this.size = 40,
    this.backgroundColor,
    this.foregroundColor,
    this.showBorder = false,
    this.borderColor,
    this.borderWidth,
    this.badge,
    this.onTap,
  }) : assert(
          imageUrl != null || initials != null || icon != null,
          'Either imageUrl, initials, or icon must be provided',
        );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor = this.backgroundColor ?? theme.primaryColor;
    final foregroundColor = this.foregroundColor ?? Colors.white;
    final borderColor = this.borderColor ?? theme.dividerColor;

    Widget avatar = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: imageUrl == null ? backgroundColor : null,
        border: showBorder
            ? Border.all(
                color: borderColor,
                width: borderWidth ?? 2,
              )
            : null,
        image: imageUrl != null
            ? DecorationImage(
                image: NetworkImage(imageUrl!),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: imageUrl == null
          ? Center(
              child: initials != null
                  ? Text(
                      initials!,
                      style: TextStyle(
                        color: foregroundColor,
                        fontSize: size * 0.4,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : Icon(
                      icon ?? Icons.person,
                      color: foregroundColor,
                      size: size * 0.6,
                    ),
            )
          : null,
    );

    if (badge != null) {
      avatar = Stack(
        clipBehavior: Clip.none,
        children: [
          avatar,
          Positioned(
            right: -4,
            bottom: -4,
            child: badge!,
          ),
        ],
      );
    }

    if (onTap != null) {
      avatar = InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(size / 2),
        child: avatar,
      );
    }

    return avatar;
  }
}


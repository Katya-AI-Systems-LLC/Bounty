import 'package:flutter/material.dart';

/// Помощник для показа bottom sheets
class BottomSheetHelper {
  /// Показать модальный bottom sheet
  static Future<T?> showModal<T>({
    required BuildContext context,
    required Widget child,
    bool isDismissible = true,
    bool enableDrag = true,
    bool isScrollControlled = false,
    Color? backgroundColor,
    double? elevation,
    ShapeBorder? shape,
    String? title,
    List<Widget>? actions,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      isScrollControlled: isScrollControlled,
      backgroundColor: backgroundColor ?? Theme.of(context).cardColor,
      elevation: elevation,
      shape: shape ??
          const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (title != null || actions != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  if (title != null)
                    Expanded(
                      child: Text(
                        title!,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  if (actions != null) ...actions!,
                ],
              ),
            ),
          Flexible(child: child),
        ],
      ),
    );
  }

  /// Показать persistent bottom sheet
  static PersistentBottomSheetController<T> showPersistent<T>({
    required BuildContext context,
    required Widget child,
    VoidCallback? onClosing,
  }) {
    return Scaffold.of(context).showBottomSheet<T>(
      (context) => child,
      onClosing: onClosing,
    );
  }
}


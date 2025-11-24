import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class BottomSheetWidget extends StatelessWidget {
  final String title;
  final Widget child;
  final List<Widget>? actions;
  final bool isDismissible;
  final bool enableDrag;
  final double? height;

  const BottomSheetWidget({
    super.key,
    required this.title,
    required this.child,
    this.actions,
    this.isDismissible = true,
    this.enableDrag = true,
    this.height,
  });

  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required Widget child,
    List<Widget>? actions,
    bool isDismissible = true,
    bool enableDrag = true,
    double? height,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BottomSheetWidget(
        title: title,
        child: child,
        actions: actions,
        isDismissible: isDismissible,
        enableDrag: enableDrag,
        height: height,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mediaQuery = MediaQuery.of(context);
    final maxHeight = height ?? mediaQuery.size.height * 0.9;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(2),
            ),
          )
              .animate()
              .fadeIn(duration: 200.ms),
          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 100.ms, duration: 300.ms)
                      .slideX(begin: -0.1, end: 0),
                ),
                if (actions != null) ...[
                  ...actions!
                      .map((action) => action
                          .animate()
                          .fadeIn(delay: 200.ms, duration: 300.ms)
                          .scale(delay: 200.ms, duration: 300.ms))
                      .toList(),
                ] else
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  )
                      .animate()
                      .fadeIn(delay: 200.ms, duration: 300.ms)
                      .scale(delay: 200.ms, duration: 300.ms),
              ],
            ),
          ),
          // Content
          Flexible(
            child: child
                .animate()
                .fadeIn(delay: 300.ms, duration: 400.ms)
                .slideY(begin: 0.1, end: 0),
          ),
        ],
      ),
    );
  }
}


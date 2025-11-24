import 'package:flutter/material.dart';

class EmptyStateAdvanced extends StatelessWidget {
  final String title;
  final String? message;
  final IconData icon;
  final Color? iconColor;
  final Widget? action;
  final List<EmptyStateAction>? actions;

  const EmptyStateAdvanced({
    super.key,
    required this.title,
    this.message,
    this.icon = Icons.inbox,
    this.iconColor,
    this.action,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = iconColor ?? theme.primaryColor.withOpacity(0.5);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 80,
              color: color,
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            if (message != null) ...[
              const SizedBox(height: 8),
              Text(
                message!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: 24),
              action!,
            ],
            if (actions != null && actions!.isNotEmpty) ...[
              const SizedBox(height: 24),
              ...actions!.map((action) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: action.button,
                  )),
            ],
          ],
        ),
      ),
    );
  }
}

class EmptyStateAction {
  final Widget button;
  final int priority;

  EmptyStateAction({
    required this.button,
    this.priority = 0,
  });
}


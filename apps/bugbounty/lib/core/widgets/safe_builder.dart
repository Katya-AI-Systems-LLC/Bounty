import 'package:flutter/material.dart';

/// Безопасный билдер для обработки ошибок
class SafeBuilder extends StatelessWidget {
  final Widget Function(BuildContext context) builder;
  final Widget Function(BuildContext context, Object error, StackTrace stackTrace)? errorBuilder;

  const SafeBuilder({
    super.key,
    required this.builder,
    this.errorBuilder,
  });

  @override
  Widget build(BuildContext context) {
    try {
      return builder(context);
    } catch (error, stackTrace) {
      return errorBuilder?.call(context, error, stackTrace) ??
          _defaultErrorWidget(context, error);
    }
  }

  Widget _defaultErrorWidget(BuildContext context, Object error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            'Error: $error',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}


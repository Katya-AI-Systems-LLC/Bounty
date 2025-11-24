import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

enum ToastType {
  success,
  error,
  warning,
  info,
}

class ToastWidget extends StatelessWidget {
  final String message;
  final ToastType type;
  final Duration duration;
  final VoidCallback? onTap;

  const ToastWidget({
    super.key,
    required this.message,
    this.type = ToastType.info,
    this.duration = const Duration(seconds: 3),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = _getColors(theme);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: colors.backgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: colors.borderColor,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: colors.shadowColor,
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _getIcon(),
                color: colors.iconColor,
                size: 20,
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.textColor,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 300.ms)
        .slideY(begin: -0.2, end: 0);
  }

  IconData _getIcon() {
    switch (type) {
      case ToastType.success:
        return Icons.check_circle;
      case ToastType.error:
        return Icons.error;
      case ToastType.warning:
        return Icons.warning;
      case ToastType.info:
        return Icons.info;
    }
  }

  _ToastColors _getColors(ThemeData theme) {
    switch (type) {
      case ToastType.success:
        return _ToastColors(
          backgroundColor: Colors.green.shade50,
          textColor: Colors.green.shade900,
          iconColor: Colors.green,
          borderColor: Colors.green.shade200,
          shadowColor: Colors.green.withOpacity(0.2),
        );
      case ToastType.error:
        return _ToastColors(
          backgroundColor: Colors.red.shade50,
          textColor: Colors.red.shade900,
          iconColor: Colors.red,
          borderColor: Colors.red.shade200,
          shadowColor: Colors.red.withOpacity(0.2),
        );
      case ToastType.warning:
        return _ToastColors(
          backgroundColor: Colors.orange.shade50,
          textColor: Colors.orange.shade900,
          iconColor: Colors.orange,
          borderColor: Colors.orange.shade200,
          shadowColor: Colors.orange.withOpacity(0.2),
        );
      case ToastType.info:
        return _ToastColors(
          backgroundColor: theme.brightness == Brightness.dark
              ? Colors.blue.shade900.withOpacity(0.3)
              : Colors.blue.shade50,
          textColor: theme.brightness == Brightness.dark
              ? Colors.blue.shade100
              : Colors.blue.shade900,
          iconColor: Colors.blue,
          borderColor: theme.brightness == Brightness.dark
              ? Colors.blue.shade700
              : Colors.blue.shade200,
          shadowColor: Colors.blue.withOpacity(0.2),
        );
    }
  }
}

class _ToastColors {
  final Color backgroundColor;
  final Color textColor;
  final Color iconColor;
  final Color borderColor;
  final Color shadowColor;

  _ToastColors({
    required this.backgroundColor,
    required this.textColor,
    required this.iconColor,
    required this.borderColor,
    required this.shadowColor,
  });
}

/// Показ toast сообщения
class Toast {
  static OverlayEntry? _overlayEntry;
  static bool _isShowing = false;

  static void show(
    BuildContext context, {
    required String message,
    ToastType type = ToastType.info,
    Duration duration = const Duration(seconds: 3),
    VoidCallback? onTap,
  }) {
    if (_isShowing) {
      hide();
    }

    _isShowing = true;
    final overlay = Overlay.of(context);
    final renderBox = context.findRenderObject() as RenderBox?;
    final size = renderBox?.size ?? MediaQuery.of(context).size;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 16,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: ToastWidget(
            message: message,
            type: type,
            duration: duration,
            onTap: onTap ?? () => hide(),
          ),
        ),
      ),
    );

    overlay.insert(_overlayEntry!);

    Future.delayed(duration, () {
      hide();
    });
  }

  static void success(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    show(context, message: message, type: ToastType.success, duration: duration);
  }

  static void error(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    show(context, message: message, type: ToastType.error, duration: duration);
  }

  static void warning(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    show(context, message: message, type: ToastType.warning, duration: duration);
  }

  static void info(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    show(context, message: message, type: ToastType.info, duration: duration);
  }

  static void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _isShowing = false;
  }
}


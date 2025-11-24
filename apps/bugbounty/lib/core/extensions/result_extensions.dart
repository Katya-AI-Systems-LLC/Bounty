import '../utils/result.dart';
import 'package:flutter/material.dart';

/// Расширения для Result
extension ResultExtensions<T> on Result<T> {
  /// Показать виджет на основе результата
  Widget whenUI({
    required Widget Function(T data) data,
    Widget Function(String message, int? code, dynamic error)? error,
  }) {
    return fold(
      onSuccess: data,
      onFailure: (message, code, error) => error?.call(message, code, error) ??
          Center(
            child: Text('Error: $message'),
          ),
    );
  }

  /// Показать snackbar при ошибке
  void showErrorSnackBar(BuildContext context) {
    fold(
      onSuccess: (_) {},
      onFailure: (message, _, __) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: Colors.red,
          ),
        );
      },
    );
  }

  /// Показать диалог при ошибке
  Future<void> showErrorDialog(BuildContext context) {
    return fold(
      onSuccess: (_) => Future.value(),
      onFailure: (message, _, __) {
        return showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Error'),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      },
    );
  }
}


import 'package:flutter/material.dart';

/// Обработчик кнопки "Назад" с подтверждением
class BackButtonHandler extends StatelessWidget {
  final Widget child;
  final Future<bool> Function()? onWillPop;
  final String? confirmMessage;

  const BackButtonHandler({
    super.key,
    required this.child,
    this.onWillPop,
    this.confirmMessage,
  });

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop ?? () async {
        if (confirmMessage != null) {
          final shouldPop = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Confirm'),
              content: Text(confirmMessage!),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Yes'),
                ),
              ],
            ),
          );
          return shouldPop ?? false;
        }
        return true;
      },
      child: child,
    );
  }
}


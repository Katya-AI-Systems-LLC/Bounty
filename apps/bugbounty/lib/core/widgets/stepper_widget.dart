import 'package:flutter/material.dart';

/// Виджет степпера (шаги)
class StepperWidget extends StatelessWidget {
  final List<StepData> steps;
  final int currentStep;
  final ValueChanged<int>? onStepTapped;
  final ValueChanged<int>? onStepContinue;
  final ValueChanged<int>? onStepCancel;
  final bool canCancel;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? completedColor;

  const StepperWidget({
    super.key,
    required this.steps,
    required this.currentStep,
    this.onStepTapped,
    this.onStepContinue,
    this.onStepCancel,
    this.canCancel = true,
    this.activeColor,
    this.inactiveColor,
    this.completedColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeColor = this.activeColor ?? theme.primaryColor;
    final inactiveColor = this.inactiveColor ?? Colors.grey[300]!;
    final completedColor = this.completedColor ?? Colors.green;

    return Column(
      children: [
        // Степы
        Row(
          children: List.generate(steps.length, (index) {
            final step = steps[index];
            final isActive = index == currentStep;
            final isCompleted = index < currentStep;
            final isLast = index == steps.length - 1;

            return Expanded(
              child: Column(
                children: [
                  // Круг с номером/иконкой
                  GestureDetector(
                    onTap: onStepTapped != null ? () => onStepTapped!(index) : null,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isCompleted
                            ? completedColor
                            : isActive
                                ? activeColor
                                : inactiveColor,
                      ),
                      child: Center(
                        child: isCompleted
                            ? Icon(Icons.check, color: Colors.white, size: 20)
                            : Text(
                                '${index + 1}',
                                style: TextStyle(
                                  color: isActive ? Colors.white : Colors.grey[700],
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Название
                  Text(
                    step.title,
                    style: TextStyle(
                      color: isActive || isCompleted ? activeColor : Colors.grey[600],
                      fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  // Линия между степами
                  if (!isLast)
                    Positioned(
                      top: 20,
                      left: 40,
                      child: Container(
                        width: double.infinity,
                        height: 2,
                        color: index < currentStep ? completedColor : inactiveColor,
                      ),
                    ),
                ],
              ),
            );
          }),
        ),
        const SizedBox(height: 24),
        // Контент текущего степа
        if (steps[currentStep].content != null) steps[currentStep].content!,
        const SizedBox(height: 24),
        // Кнопки навигации
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (canCancel && currentStep > 0)
              TextButton(
                onPressed: () => onStepCancel?.call(currentStep),
                child: const Text('Back'),
              )
            else
              const SizedBox(),
            ElevatedButton(
              onPressed: currentStep < steps.length - 1
                  ? () => onStepContinue?.call(currentStep)
                  : null,
              child: Text(currentStep < steps.length - 1 ? 'Continue' : 'Finish'),
            ),
          ],
        ),
      ],
    );
  }
}

class StepData {
  final String title;
  final Widget? content;

  const StepData({
    required this.title,
    this.content,
  });
}


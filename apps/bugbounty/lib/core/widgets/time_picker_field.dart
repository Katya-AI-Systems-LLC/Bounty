import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Поле для выбора времени
class TimePickerField extends StatelessWidget {
  final TimeOfDay? initialTime;
  final ValueChanged<TimeOfDay>? onTimeSelected;
  final String? label;
  final String? hint;
  final IconData? icon;
  final DateFormat? timeFormat;

  const TimePickerField({
    super.key,
    this.initialTime,
    this.onTimeSelected,
    this.label,
    this.hint,
    this.icon,
    this.timeFormat,
  });

  Future<void> _selectTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: initialTime ?? TimeOfDay.now(),
    );

    if (picked != null) {
      onTimeSelected?.call(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final format = timeFormat ?? DateFormat('HH:mm');
    final displayText = initialTime != null
        ? format.format(DateTime(
            2000,
            1,
            1,
            initialTime!.hour,
            initialTime!.minute,
          ))
        : (hint ?? 'Select time');

    return InkWell(
      onTap: () => _selectTime(context),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: icon != null ? Icon(icon) : const Icon(Icons.access_time),
          border: const OutlineInputBorder(),
        ),
        child: Text(displayText),
      ),
    );
  }
}


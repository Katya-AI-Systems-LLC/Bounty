import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Поле для выбора даты
class DatePickerField extends StatelessWidget {
  final DateTime? initialDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final ValueChanged<DateTime>? onDateSelected;
  final String? label;
  final String? hint;
  final IconData? icon;
  final DateFormat? dateFormat;

  const DatePickerField({
    super.key,
    this.initialDate,
    this.firstDate,
    this.lastDate,
    this.onDateSelected,
    this.label,
    this.hint,
    this.icon,
    this.dateFormat,
  });

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2100),
    );

    if (picked != null) {
      onDateSelected?.call(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final format = dateFormat ?? DateFormat('yyyy-MM-dd');
    final displayText = initialDate != null
        ? format.format(initialDate!)
        : (hint ?? 'Select date');

    return InkWell(
      onTap: () => _selectDate(context),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: icon != null ? Icon(icon) : const Icon(Icons.calendar_today),
          border: const OutlineInputBorder(),
        ),
        child: Text(displayText),
      ),
    );
  }
}


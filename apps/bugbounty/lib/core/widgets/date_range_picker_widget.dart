import 'package:flutter/material.dart';
import '../utils/date_range_picker_helper.dart';

class DateRangePickerWidget extends StatelessWidget {
  final DateTimeRange? selectedRange;
  final Function(DateTimeRange) onRangeSelected;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final bool showPresets;

  const DateRangePickerWidget({
    super.key,
    this.selectedRange,
    required this.onRangeSelected,
    this.firstDate,
    this.lastDate,
    this.showPresets = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: () => _showPicker(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today,
              size: 20,
              color: theme.primaryColor,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                selectedRange != null
                    ? DateRangePickerHelper.formatDateRange(selectedRange!)
                    : 'Select date range',
                style: theme.textTheme.bodyMedium,
              ),
            ),
            Icon(
              Icons.arrow_drop_down,
              color: Colors.grey[600],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showPicker(BuildContext context) async {
    if (showPresets) {
      final preset = await _showPresetDialog(context);
      if (preset != null) {
        onRangeSelected(preset);
        return;
      }
    }

    final range = await DateRangePickerHelper.showDateRangePickerDialog(
      context,
      initialDateRange: selectedRange,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (range != null) {
      onRangeSelected(range);
    }
  }

  Future<DateTimeRange?> _showPresetDialog(BuildContext context) async {
    final presets = DateRangePickerHelper.getPresets();

    return showModalBottomSheet<DateTimeRange>(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Select',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ...presets.map((preset) => ListTile(
                  title: Text(preset.label),
                  onTap: () => Navigator.pop(context, preset.range),
                )),
            const SizedBox(height: 8),
            ListTile(
              title: const Text('Custom Range'),
              leading: const Icon(Icons.calendar_today),
              onTap: () => Navigator.pop(context, null),
            ),
          ],
        ),
      ),
    );
  }
}


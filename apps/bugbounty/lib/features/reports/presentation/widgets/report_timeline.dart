import 'package:flutter/material.dart';
import '../../domain/entities/report.dart';
import '../../../core/utils/date_formatter.dart';

class ReportTimeline extends StatelessWidget {
  final Report report;

  const ReportTimeline({
    super.key,
    required this.report,
  });

  @override
  Widget build(BuildContext context) {
    final events = <TimelineEvent>[];

    // Created
    events.add(TimelineEvent(
      title: 'Report Created',
      description: 'Report was submitted',
      date: report.createdAt,
      icon: Icons.add_circle,
      color: Colors.blue,
    ));

    // Triaged
    if (report.triagedAt != null) {
      events.add(TimelineEvent(
        title: 'Report Triaged',
        description: 'Report was reviewed and triaged',
        date: report.triagedAt!,
        icon: Icons.assignment,
        color: Colors.orange,
      ));
    }

    // Resolved
    if (report.resolvedAt != null) {
      events.add(TimelineEvent(
        title: 'Report Resolved',
        description: 'Report was resolved',
        date: report.resolvedAt!,
        icon: Icons.check_circle,
        color: Colors.green,
      ));
    }

    // Updated
    if (report.updatedAt != null && report.updatedAt != report.createdAt) {
      events.add(TimelineEvent(
        title: 'Report Updated',
        description: 'Report was updated',
        date: report.updatedAt!,
        icon: Icons.edit,
        color: Colors.purple,
      ));
    }

    if (events.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Timeline',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...events.asMap().entries.map((entry) {
              final index = entry.key;
              final event = entry.value;
              final isLast = index == events.length - 1;

              return _buildTimelineItem(context, event, isLast);
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItem(BuildContext context, TimelineEvent event, bool isLast) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: event.color.withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(color: event.color, width: 2),
              ),
              child: Icon(event.icon, color: event.color, size: 20),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 60,
                color: Colors.grey[300],
                margin: const EdgeInsets.symmetric(vertical: 4),
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: isLast ? 0 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  event.description,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormatter.formatDateTime(event.date),
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class TimelineEvent {
  final String title;
  final String description;
  final DateTime date;
  final IconData icon;
  final Color color;

  TimelineEvent({
    required this.title,
    required this.description,
    required this.date,
    required this.icon,
    required this.color,
  });
}


import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_theme.dart';

class SeverityChart extends StatelessWidget {
  final Map<String, int>? data;

  const SeverityChart({
    super.key,
    this.data,
  });

  @override
  Widget build(BuildContext context) {
    // Default data if not provided
    final chartData = data ?? {
      'Critical': 5,
      'High': 12,
      'Medium': 18,
      'Low': 7,
    };

    final total = chartData.values.fold<int>(0, (sum, count) => sum + count);
    if (total == 0) {
      return const Center(
        child: Text('No data available'),
      );
    }

    final severityColors = {
      'Critical': AppTheme.criticalColor,
      'High': AppTheme.highColor,
      'Medium': AppTheme.mediumColor,
      'Low': AppTheme.lowColor,
      'Info': AppTheme.infoSeverityColor,
    };

    final pieData = chartData.entries.map((entry) {
      final percentage = (entry.value / total * 100).toStringAsFixed(1);
      return PieChartSectionData(
        value: entry.value.toDouble(),
        color: severityColors[entry.key] ?? Colors.grey,
        title: '$percentage%',
        radius: 50,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();

    final legend = chartData.entries.map((entry) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: severityColors[entry.key] ?? Colors.grey,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                entry.key,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            Text(
              '${entry.value}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    }).toList();

    return SizedBox(
      height: 200,
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 40,
                sections: pieData,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: legend,
            ),
          ),
        ],
      ),
    );
  }
}

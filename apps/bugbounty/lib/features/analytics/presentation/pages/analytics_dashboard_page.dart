import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../../core/widgets/loading_widget.dart';
import '../providers/analytics_provider.dart';
import '../widgets/analytics_metric_card.dart';
import '../widgets/analytics_chart.dart';

class AnalyticsDashboardPage extends ConsumerStatefulWidget {
  const AnalyticsDashboardPage({super.key});

  @override
  ConsumerState<AnalyticsDashboardPage> createState() => _AnalyticsDashboardPageState();
}

class _AnalyticsDashboardPageState extends ConsumerState<AnalyticsDashboardPage> {
  DateTimeRange? _selectedDateRange;

  @override
  void initState() {
    super.initState();
    // Load analytics on init
    Future.microtask(() {
      ref.read(analyticsProvider.notifier).loadAnalytics();
    });
  }

  Future<void> _selectDateRange() async {
    final now = DateTime.now();
    final range = await showDateRangePicker(
      context: context,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now,
      initialDateRange: _selectedDateRange,
    );

    if (range != null) {
      setState(() {
        _selectedDateRange = range;
      });
      ref.read(analyticsProvider.notifier).loadAnalytics(
            startDate: range.start,
            endDate: range.end,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final analyticsState = ref.watch(analyticsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),
        actions: [
          IconButton(
            icon: const Icon(Icons.date_range),
            onPressed: _selectDateRange,
            tooltip: 'Select date range',
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(analyticsProvider.notifier).loadAnalytics();
            },
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: analyticsState.isLoading
          ? const LoadingWidget()
          : analyticsState.hasError
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.red[300],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        analyticsState.errorMessage ?? 'Unknown error',
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          ref.read(analyticsProvider.notifier).loadAnalytics();
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(analyticsProvider.notifier).loadAnalytics();
                  },
                  child: CustomScrollView(
                    slivers: [
                      // Date Range Info
                      if (_selectedDateRange != null)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: theme.primaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today,
                                    size: 16,
                                    color: theme.primaryColor,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${_formatDate(_selectedDateRange!.start)} - ${_formatDate(_selectedDateRange!.end)}',
                                    style: TextStyle(
                                      color: theme.primaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                      // Metrics
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Key Metrics',
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: AnalyticsMetricCard(
                                      title: 'Total Reports',
                                      value: analyticsState.totalReports.toString(),
                                      icon: Icons.bug_report,
                                      color: Colors.blue,
                                      trend: analyticsState.reportsTrend,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: AnalyticsMetricCard(
                                      title: 'Total Bounty',
                                      value: '\$${analyticsState.totalBounty.toStringAsFixed(0)}',
                                      icon: Icons.attach_money,
                                      color: Colors.green,
                                      trend: analyticsState.bountyTrend,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: AnalyticsMetricCard(
                                      title: 'Avg Response Time',
                                      value: '${analyticsState.avgResponseTime.toStringAsFixed(1)}h',
                                      icon: Icons.timer,
                                      color: Colors.orange,
                                      trend: analyticsState.responseTimeTrend,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: AnalyticsMetricCard(
                                      title: 'Success Rate',
                                      value: '${(analyticsState.successRate * 100).toStringAsFixed(1)}%',
                                      icon: Icons.check_circle,
                                      color: Colors.purple,
                                      trend: analyticsState.successRateTrend,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Charts
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Reports Over Time',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              AnalyticsChart(
                                data: analyticsState.reportsOverTime,
                                title: 'Reports',
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Severity Distribution
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Severity Distribution',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Container(
                                height: 200,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: theme.cardColor,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: PieChart(
                                  PieChartData(
                                    sections: _buildSeveritySections(analyticsState.severityDistribution),
                                    sectionsSpace: 2,
                                    centerSpaceRadius: 40,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  List<PieChartSectionData> _buildSeveritySections(Map<String, int> distribution) {
    final colors = {
      'critical': Colors.red,
      'high': Colors.orange,
      'medium': Colors.yellow,
      'low': Colors.blue,
      'informational': Colors.grey,
    };

    final total = distribution.values.fold(0, (a, b) => a + b);
    if (total == 0) return [];

    return distribution.entries.map((entry) {
      final percentage = (entry.value / total * 100);
      return PieChartSectionData(
        value: entry.value.toDouble(),
        title: '${percentage.toStringAsFixed(1)}%',
        color: colors[entry.key.toLowerCase()] ?? Colors.grey,
        radius: 60,
      );
    }).toList();
  }
}


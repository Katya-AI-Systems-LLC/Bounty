import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../providers/realtime_provider.dart';
import '../widgets/realtime_activity_feed.dart';
import '../widgets/realtime_stats_card.dart';
import '../widgets/realtime_chart.dart';

class RealtimeDashboardPage extends ConsumerStatefulWidget {
  const RealtimeDashboardPage({super.key});

  @override
  ConsumerState<RealtimeDashboardPage> createState() => _RealtimeDashboardPageState();
}

class _RealtimeDashboardPageState extends ConsumerState<RealtimeDashboardPage> {
  @override
  void initState() {
    super.initState();
    // Start real-time updates
    Future.microtask(() {
      ref.read(realtimeProvider.notifier).startListening();
    });
  }

  @override
  void dispose() {
    ref.read(realtimeProvider.notifier).stopListening();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final realtimeState = ref.watch(realtimeProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Real-time Dashboard'),
        actions: [
          IconButton(
            icon: Icon(
              realtimeState.isConnected
                  ? Icons.wifi
                  : Icons.wifi_off,
              color: realtimeState.isConnected
                  ? Colors.green
                  : Colors.red,
            ),
            onPressed: () {
              if (realtimeState.isConnected) {
                ref.read(realtimeProvider.notifier).stopListening();
              } else {
                ref.read(realtimeProvider.notifier).startListening();
              }
            },
          ),
        ],
      ),
      body: realtimeState.isLoading
          ? const LoadingWidget()
          : realtimeState.hasError
              ? ErrorWidget(message: realtimeState.errorMessage ?? 'Unknown error')
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(realtimeProvider.notifier).refresh();
                  },
                  child: CustomScrollView(
                    slivers: [
                      // Real-time Stats
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Live Statistics',
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: RealtimeStatsCard(
                                      title: 'Active Reports',
                                      value: realtimeState.activeReports.toString(),
                                      icon: Icons.bug_report,
                                      color: Colors.blue,
                                      trend: realtimeState.reportsTrend,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: RealtimeStatsCard(
                                      title: 'New Submissions',
                                      value: realtimeState.newSubmissions.toString(),
                                      icon: Icons.add_circle,
                                      color: Colors.green,
                                      trend: realtimeState.submissionsTrend,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: RealtimeStatsCard(
                                      title: 'Resolved',
                                      value: realtimeState.resolvedReports.toString(),
                                      icon: Icons.check_circle,
                                      color: Colors.orange,
                                      trend: realtimeState.resolvedTrend,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: RealtimeStatsCard(
                                      title: 'Total Bounty',
                                      value: '\$${realtimeState.totalBounty.toStringAsFixed(0)}',
                                      icon: Icons.attach_money,
                                      color: Colors.purple,
                                      trend: realtimeState.bountyTrend,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Real-time Chart
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: RealtimeChart(
                            data: realtimeState.chartData,
                          ),
                        ),
                      ),

                      // Activity Feed
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Live Activity Feed',
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ),

                      // Activity List
                      RealtimeActivityFeed(
                        activities: realtimeState.activities,
                      ),
                    ],
                  ),
                ),
    );
  }
}


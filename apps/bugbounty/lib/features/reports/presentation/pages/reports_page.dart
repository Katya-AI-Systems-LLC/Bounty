import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/reports_provider.dart';
import '../widgets/report_card.dart';
import '../../../core/widgets/loading_widget.dart';
import '../../../core/widgets/error_widget.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../core/widgets/search_bar.dart';
import '../../../core/widgets/filter_chip_group.dart';

class ReportsPage extends ConsumerStatefulWidget {
  const ReportsPage({super.key});

  @override
  ConsumerState<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends ConsumerState<ReportsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _searchController = TextEditingController();
  String? _selectedSeverityFilter;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      final statuses = ['All', 'New', 'Triaged', 'Resolved'];
      final selectedStatus = statuses[_tabController.index];
      ref.read(reportFilterProvider.notifier).setStatus(
        selectedStatus == 'All' ? null : selectedStatus,
      );
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reportsAsync = ref.watch(filteredReportsProvider);

    _searchController.addListener(() {
      ref.read(reportFilterProvider.notifier).setSearchQuery(_searchController.text);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Search is always visible
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              _showFilterDialog(context);
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'New'),
            Tab(text: 'Triaged'),
            Tab(text: 'Resolved'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBar(
              controller: _searchController,
              hintText: 'Search reports...',
              onChanged: (value) {
                ref.read(reportFilterProvider.notifier).setSearchQuery(value);
              },
            ),
          ),

          // Severity Filter Chips
          if (_selectedSeverityFilter != null || reportsAsync.valueOrNull != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FilterChipGroup(
                options: const ['All', 'Critical', 'High', 'Medium', 'Low'],
                selected: _selectedSeverityFilter,
                onSelected: (value) {
                  setState(() {
                    _selectedSeverityFilter = value;
                  });
                  ref.read(reportFilterProvider.notifier).setSeverity(value);
                },
              ),
            ),

          const SizedBox(height: 8),

          // Reports List
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: List.generate(4, (index) {
                return reportsAsync.when(
                  data: (reports) {
                    if (reports.isEmpty) {
                      return EmptyStateWidget(
                        icon: Icons.bug_report_outlined,
                        title: 'No reports found',
                        message: 'Try adjusting your filters or create a new report',
                        action: ElevatedButton.icon(
                          onPressed: () => context.push('/reports/create'),
                          icon: const Icon(Icons.add),
                          label: const Text('Create Report'),
                        ),
                      );
                    }

                    return RefreshIndicator(
                      onRefresh: () async {
                        ref.invalidate(reportsProvider);
                      },
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: reports.length,
                        itemBuilder: (context, index) {
                          return ReportCard(report: reports[index]);
                        },
                      ),
                    );
                  },
                  loading: () => const LoadingWidget(message: 'Loading reports...'),
                  error: (error, stack) => ErrorDisplayWidget(
                    message: error.toString(),
                    onRetry: () {
                      ref.invalidate(reportsProvider);
                    },
                  ),
                );
              }),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/reports/create'),
        icon: const Icon(Icons.add),
        label: const Text('New Report'),
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Reports'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Sort By'),
              subtitle: DropdownButton<String>(
                value: ref.read(reportFilterProvider).sortBy,
                items: const [
                  DropdownMenuItem(value: null, child: Text('None')),
                  DropdownMenuItem(value: 'date', child: Text('Date')),
                  DropdownMenuItem(value: 'severity', child: Text('Severity')),
                  DropdownMenuItem(value: 'bounty', child: Text('Bounty')),
                ],
                onChanged: (value) {
                  ref.read(reportFilterProvider.notifier).setSortBy(value);
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              ref.read(reportFilterProvider.notifier).clearFilters();
              setState(() {
                _selectedSeverityFilter = null;
                _searchController.clear();
              });
              Navigator.pop(context);
            },
            child: const Text('Clear'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}

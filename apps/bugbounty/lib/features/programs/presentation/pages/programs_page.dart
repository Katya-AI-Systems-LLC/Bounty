import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/programs_provider.dart';
import '../widgets/program_card.dart';
import '../../../core/widgets/loading_widget.dart';
import '../../../core/widgets/error_widget.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../core/widgets/search_bar.dart';
import '../../../core/widgets/filter_chip_group.dart';

class ProgramsPage extends ConsumerStatefulWidget {
  const ProgramsPage({super.key});

  @override
  ConsumerState<ProgramsPage> createState() => _ProgramsPageState();
}

class _ProgramsPageState extends ConsumerState<ProgramsPage> {
  final _searchController = TextEditingController();
  String? _selectedFilter;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final programsAsync = ref.watch(filteredProgramsProvider);

    // Update search query when text changes
    _searchController.addListener(() {
      ref.read(programFilterProvider.notifier).setSearchQuery(_searchController.text);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bug Bounty Programs'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              _showFilterDialog(context);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBar(
              controller: _searchController,
              hintText: 'Search programs...',
              onChanged: (value) {
                ref.read(programFilterProvider.notifier).setSearchQuery(value);
              },
            ),
          ),

          // Filter Chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: FilterChipGroup(
              options: const ['All', 'Public', 'Private', 'VDP'],
              selected: _selectedFilter,
              onSelected: (value) {
                setState(() {
                  _selectedFilter = value;
                });
                ref.read(programFilterProvider.notifier).setType(value);
              },
            ),
          ),

          const SizedBox(height: 16),

          // Programs List
          Expanded(
            child: programsAsync.when(
              data: (programs) {
                if (programs.isEmpty) {
                  return EmptyStateWidget(
                    icon: Icons.folder_outlined,
                    title: 'No programs found',
                    message: 'Try adjusting your filters',
                    action: ElevatedButton(
                      onPressed: () {
                        ref.read(programFilterProvider.notifier).clearFilters();
                        setState(() {
                          _selectedFilter = null;
                          _searchController.clear();
                        });
                      },
                      child: const Text('Clear Filters'),
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(programsProvider);
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: programs.length,
                    itemBuilder: (context, index) {
                      return ProgramCard(program: programs[index]);
                    },
                  ),
                );
              },
              loading: () => const LoadingWidget(message: 'Loading programs...'),
              error: (error, stack) => ErrorDisplayWidget(
                message: error.toString(),
                onRetry: () {
                  ref.invalidate(programsProvider);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Programs'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Platform'),
              subtitle: DropdownButton<String>(
                value: ref.read(programFilterProvider).platform,
                items: const [
                  DropdownMenuItem(value: null, child: Text('All')),
                  DropdownMenuItem(value: 'HackerOne', child: Text('HackerOne')),
                  DropdownMenuItem(value: 'Bugcrowd', child: Text('Bugcrowd')),
                ],
                onChanged: (value) {
                  ref.read(programFilterProvider.notifier).setPlatform(value);
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              ref.read(programFilterProvider.notifier).clearFilters();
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

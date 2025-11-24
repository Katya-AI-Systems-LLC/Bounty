import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/widgets/loading_widget.dart';
import '../providers/advanced_osint_provider.dart';
import '../widgets/osint_tool_card.dart';
import '../widgets/osint_result_view.dart';

class AdvancedOSINTPage extends ConsumerStatefulWidget {
  const AdvancedOSINTPage({super.key});

  @override
  ConsumerState<AdvancedOSINTPage> createState() => _AdvancedOSINTPageState();
}

class _AdvancedOSINTPageState extends ConsumerState<AdvancedOSINTPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final osintState = ref.watch(advancedOsintProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced OSINT'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              // TODO: Show search history
            },
            tooltip: 'Search History',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Enter domain, IP, email, or username...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          ref.read(advancedOsintProvider.notifier).clearResults();
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  ref.read(advancedOsintProvider.notifier).search(value.trim());
                }
              },
            ),
          ),

          // OSINT Tools Grid
          if (osintState.results.isEmpty)
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                padding: const EdgeInsets.all(16),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  OSINTToolCard(
                    title: 'Subdomain Enumeration',
                    icon: Icons.dns,
                    color: Colors.blue,
                    onTap: () {
                      _showToolDialog(context, 'Subdomain Enumeration');
                    },
                  ),
                  OSINTToolCard(
                    title: 'DNS Records',
                    icon: Icons.storage,
                    color: Colors.green,
                    onTap: () {
                      _showToolDialog(context, 'DNS Records');
                    },
                  ),
                  OSINTToolCard(
                    title: 'Port Scanner',
                    icon: Icons.network_check,
                    color: Colors.orange,
                    onTap: () {
                      _showToolDialog(context, 'Port Scanner');
                    },
                  ),
                  OSINTToolCard(
                    title: 'SSL/TLS Info',
                    icon: Icons.lock,
                    color: Colors.purple,
                    onTap: () {
                      _showToolDialog(context, 'SSL/TLS Info');
                    },
                  ),
                  OSINTToolCard(
                    title: 'Whois Lookup',
                    icon: Icons.info,
                    color: Colors.teal,
                    onTap: () {
                      _showToolDialog(context, 'Whois Lookup');
                    },
                  ),
                  OSINTToolCard(
                    title: 'Email Verification',
                    icon: Icons.email,
                    color: Colors.red,
                    onTap: () {
                      _showToolDialog(context, 'Email Verification');
                    },
                  ),
                  OSINTToolCard(
                    title: 'Social Media',
                    icon: Icons.people,
                    color: Colors.pink,
                    onTap: () {
                      _showToolDialog(context, 'Social Media Search');
                    },
                  ),
                  OSINTToolCard(
                    title: 'Data Breaches',
                    icon: Icons.warning,
                    color: Colors.amber,
                    onTap: () {
                      _showToolDialog(context, 'Data Breach Check');
                    },
                  ),
                ],
              ),
            )
          else
            // Results View
            Expanded(
              child: osintState.isLoading
                  ? const LoadingWidget()
                  : OSINTResultView(results: osintState.results),
            ),
        ],
      ),
    );
  }

  void _showToolDialog(BuildContext context, String toolName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(toolName),
        content: Text('Enter target for $toolName:'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Implement tool execution
              Navigator.pop(context);
            },
            child: const Text('Run'),
          ),
        ],
      ),
    );
  }
}


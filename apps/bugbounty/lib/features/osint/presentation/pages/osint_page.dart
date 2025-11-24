import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../widgets/osint_result_card.dart';
import '../providers/osint_provider.dart';
import '../../../core/widgets/loading_widget.dart';
import '../../../core/widgets/error_widget.dart';
import '../../../core/utils/validators.dart';

class OSINTPage extends ConsumerStatefulWidget {
  const OSINTPage({super.key});

  @override
  ConsumerState<OSINTPage> createState() => _OSINTPageState();
}

class _OSINTPageState extends ConsumerState<OSINTPage> {
  final _searchController = TextEditingController();
  String _selectedTool = 'Domain';

  final List<Map<String, dynamic>> _tools = [
    {
      'name': 'Domain',
      'icon': Icons.language,
      'color': Colors.blue,
      'description': 'Domain information and subdomain enumeration',
    },
    {
      'name': 'IP Address',
      'icon': Icons.computer,
      'color': Colors.green,
      'description': 'IP address lookup and geolocation',
    },
    {
      'name': 'Email',
      'icon': Icons.email,
      'color': Colors.orange,
      'description': 'Email verification and breach check',
    },
    {
      'name': 'Phone',
      'icon': Icons.phone,
      'color': Colors.purple,
      'description': 'Phone number lookup and carrier info',
    },
    {
      'name': 'Username',
      'icon': Icons.person,
      'color': Colors.red,
      'description': 'Username search across platforms',
    },
    {
      'name': 'Image',
      'icon': Icons.image,
      'color': Colors.teal,
      'description': 'Reverse image search and metadata',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final osintState = ref.watch(osintSearchProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('OSINT Tools'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              // TODO: Show search history
            },
          ),
          IconButton(
            icon: const Icon(Icons.build),
            onPressed: () => context.push('/osint/tools'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: _getHintText(),
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                          });
                          ref.read(osintSearchProvider.notifier).clearResults();
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onSubmitted: (value) {
                if (value.isNotEmpty) {
                  _performSearch(value);
                }
              },
              onChanged: (value) {
                setState(() {});
              },
            ),
          ),

          // Tool Selection
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _tools.length,
              itemBuilder: (context, index) {
                final tool = _tools[index];
                final isSelected = _selectedTool == tool['name'];

                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _selectedTool = tool['name'] as String;
                      });
                    },
                    child: Container(
                      width: 140,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? (tool['color'] as Color).withOpacity(0.1)
                            : Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? tool['color'] as Color
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            tool['icon'] as IconData,
                            color: tool['color'] as Color,
                            size: 32,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            tool['name'] as String,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? tool['color'] as Color
                                  : Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // Search Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: osintState.isSearching
                    ? null
                    : () {
                        if (_searchController.text.isNotEmpty) {
                          _performSearch(_searchController.text);
                        }
                      },
                icon: osintState.isSearching
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.search),
                label: Text(osintState.isSearching ? 'Searching...' : 'Search'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Results
          Expanded(
            child: _buildResults(osintState),
          ),
        ],
      ),
    );
  }

  Widget _buildResults(OSINTSearchState state) {
    if (state.isSearching) {
      return const LoadingWidget(message: 'Searching...');
    }

    if (state.error != null) {
      return ErrorDisplayWidget(
        message: state.error!,
        onRetry: () {
          if (state.query != null) {
            _performSearch(state.query!);
          }
        },
      );
    }

    if (state.result != null) {
      return SingleChildScrollView(
        child: OSINTResultCard(result: state.result!),
      );
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Start a search to see results',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _getHintText(),
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  String _getHintText() {
    switch (_selectedTool) {
      case 'Domain':
        return 'Enter domain (e.g., example.com)';
      case 'IP Address':
        return 'Enter IP address (e.g., 8.8.8.8)';
      case 'Email':
        return 'Enter email address';
      case 'Phone':
        return 'Enter phone number';
      case 'Username':
        return 'Enter username';
      case 'Image':
        return 'Enter image URL';
      default:
        return 'Enter search query...';
    }
  }

  void _performSearch(String query) {
    switch (_selectedTool) {
      case 'Domain':
        if (Validators.domain(query) == null) {
          ref.read(osintSearchProvider.notifier).searchDomain(query);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please enter a valid domain')),
          );
        }
        break;
      case 'IP Address':
        if (Validators.ipAddress(query) == null) {
          ref.read(osintSearchProvider.notifier).searchIP(query);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please enter a valid IP address')),
          );
        }
        break;
      case 'Email':
        if (Validators.email(query) == null) {
          ref.read(osintSearchProvider.notifier).searchEmail(query);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please enter a valid email')),
          );
        }
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('This tool is not yet implemented')),
        );
    }
  }
}

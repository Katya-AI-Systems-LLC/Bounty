/// Комплексные примеры использования всех компонентов приложения
///
/// Этот файл содержит примеры использования всех основных компонентов,
/// сервисов, виджетов и утилит приложения Bug Bounty Hunter.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Импорты виджетов
import '../widgets/toast_widget.dart';
import '../widgets/pull_to_refresh_widget.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/bottom_sheet_widget.dart';
import '../widgets/loading_overlay_widget.dart';
import '../widgets/skeleton_loader_widget.dart';

// Импорты утилит
import '../utils/date_time_helper.dart';
import '../utils/format_helper.dart';
import '../utils/validation_helper.dart';

// Импорты сервисов
import '../services/integration_service.dart';
import '../services/backup_service.dart';
import '../api/intigriti_api_client.dart';
import '../api/shodan_api_client.dart';
import '../api/virustotal_api_client.dart';

/// Пример 1: Использование Toast уведомлений
class ToastExamples extends StatelessWidget {
  const ToastExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toast Examples')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
            onPressed: () => Toast.success(context, 'Operation successful!'),
            child: const Text('Show Success Toast'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () => Toast.error(context, 'An error occurred!'),
            child: const Text('Show Error Toast'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () => Toast.warning(context, 'Warning message!'),
            child: const Text('Show Warning Toast'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () => Toast.info(context, 'Information message!'),
            child: const Text('Show Info Toast'),
          ),
        ],
      ),
    );
  }
}

/// Пример 2: Использование Pull to Refresh
class PullToRefreshExample extends ConsumerStatefulWidget {
  const PullToRefreshExample({super.key});

  @override
  ConsumerState<PullToRefreshExample> createState() => _PullToRefreshExampleState();
}

class _PullToRefreshExampleState extends ConsumerState<PullToRefreshExample> {
  List<String> _items = ['Item 1', 'Item 2', 'Item 3'];

  Future<void> _refresh() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _items = ['Refreshed Item 1', 'Refreshed Item 2', 'Refreshed Item 3'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pull to Refresh Example')),
      body: PullToRefreshWidget(
        onRefresh: _refresh,
        child: ListView.builder(
          itemCount: _items.length,
          itemBuilder: (context, index) {
            return ListTile(title: Text(_items[index]));
          },
        ),
      ),
    );
  }
}

/// Пример 3: Использование Empty State
class EmptyStateExample extends StatelessWidget {
  const EmptyStateExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Empty State Example')),
      body: const EmptyStateWidget(
        title: 'No items found',
        message: 'Try adding some items to get started',
        icon: Icons.inbox_outlined,
        actionLabel: 'Add Item',
        onAction: null, // Реализовать действие
      ),
    );
  }
}

/// Пример 4: Использование Search Bar
class SearchBarExample extends StatefulWidget {
  const SearchBarExample({super.key});

  @override
  State<SearchBarExample> createState() => _SearchBarExampleState();
}

class _SearchBarExampleState extends State<SearchBarExample> {
  final TextEditingController _controller = TextEditingController();
  List<String> _allItems = ['Apple', 'Banana', 'Cherry', 'Date', 'Elderberry'];
  List<String> _filteredItems = [];

  @override
  void initState() {
    super.initState();
    _filteredItems = _allItems;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _filteredItems = _allItems
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Bar Example')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBarWidget(
              controller: _controller,
              hintText: 'Search items...',
              onChanged: _onSearchChanged,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredItems.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text(_filteredItems[index]));
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Пример 5: Использование Bottom Sheet
class BottomSheetExample extends StatelessWidget {
  const BottomSheetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bottom Sheet Example')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            BottomSheetWidget.show(
              context: context,
              title: 'Options',
              child: ListView(
                shrinkWrap: true,
                children: [
                  ListTile(
                    leading: const Icon(Icons.edit),
                    title: const Text('Edit'),
                    onTap: () => Navigator.pop(context),
                  ),
                  ListTile(
                    leading: const Icon(Icons.delete),
                    title: const Text('Delete'),
                    onTap: () => Navigator.pop(context),
                  ),
                  ListTile(
                    leading: const Icon(Icons.share),
                    title: const Text('Share'),
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            );
          },
          child: const Text('Show Bottom Sheet'),
        ),
      ),
    );
  }
}

/// Пример 6: Использование Loading Overlay
class LoadingOverlayExample extends StatefulWidget {
  const LoadingOverlayExample({super.key});

  @override
  State<LoadingOverlayExample> createState() => _LoadingOverlayExampleState();
}

class _LoadingOverlayExampleState extends State<LoadingOverlayExample> {
  bool _isLoading = false;

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 3));
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Loading Overlay Example')),
      body: LoadingOverlayWidget(
        isLoading: _isLoading,
        message: 'Loading data...',
        child: Center(
          child: ElevatedButton(
            onPressed: _loadData,
            child: const Text('Load Data'),
          ),
        ),
      ),
    );
  }
}

/// Пример 7: Использование Skeleton Loader
class SkeletonLoaderExample extends StatelessWidget {
  const SkeletonLoaderExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Skeleton Loader Example')),
      body: const ListSkeletonLoader(
        itemCount: 5,
        itemHeight: 80,
      ),
    );
  }
}

/// Пример 8: Использование DateTime Helper
class DateTimeHelperExample extends StatelessWidget {
  const DateTimeHelperExample({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    final lastWeek = DateTime.now().subtract(const Duration(days: 7));

    return Scaffold(
      appBar: AppBar(title: const Text('DateTime Helper Example')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildInfoCard('Formatted Date', DateTimeHelper.formatDate(now)),
          _buildInfoCard('Formatted Time', DateTimeHelper.formatTime(now)),
          _buildInfoCard('Formatted DateTime', DateTimeHelper.formatDateTime(now)),
          _buildInfoCard('Relative Time (yesterday)', DateTimeHelper.relativeTime(yesterday)),
          _buildInfoCard('Relative Time (last week)', DateTimeHelper.relativeTime(lastWeek)),
          _buildInfoCard('Is Today?', DateTimeHelper.isToday(now).toString()),
          _buildInfoCard('Is Yesterday?', DateTimeHelper.isYesterday(yesterday).toString()),
          _buildInfoCard('Start of Day', DateTimeHelper.formatDateTime(DateTimeHelper.startOfDay(now))),
          _buildInfoCard('End of Day', DateTimeHelper.formatDateTime(DateTimeHelper.endOfDay(now))),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}

/// Пример 9: Использование Format Helper
class FormatHelperExample extends StatelessWidget {
  const FormatHelperExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Format Helper Example')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildInfoCard('File Size', FormatHelper.formatFileSize(1024 * 1024 * 5)),
          _buildInfoCard('Number', FormatHelper.formatNumber(1000000)),
          _buildInfoCard('Percentage', FormatHelper.formatPercentage(0.15)),
          _buildInfoCard('Currency', FormatHelper.formatCurrency(99.99)),
          _buildInfoCard('Duration', FormatHelper.formatDuration(const Duration(hours: 2, minutes: 30))),
          _buildInfoCard('Phone', FormatHelper.formatPhone('1234567890')),
          _buildInfoCard('Email', FormatHelper.formatEmail('user@example.com')),
          _buildInfoCard('Truncate', FormatHelper.truncate('This is a very long text', maxLength: 10)),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}

/// Пример 10: Использование Validation Helper
class ValidationHelperExample extends StatefulWidget {
  const ValidationHelperExample({super.key});

  @override
  State<ValidationHelperExample> createState() => _ValidationHelperExampleState();
}

class _ValidationHelperExampleState extends State<ValidationHelperExample> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _urlController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _urlController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Validation Helper Example')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: (value) {
                if (value == null || !ValidationHelper.isValidEmail(value)) {
                  return 'Please enter a valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _urlController,
              decoration: const InputDecoration(labelText: 'URL'),
              validator: (value) {
                if (value == null || !ValidationHelper.isValidUrl(value)) {
                  return 'Please enter a valid URL';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(labelText: 'Phone'),
              validator: (value) {
                if (value == null || !ValidationHelper.isValidPhone(value)) {
                  return 'Please enter a valid phone';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
              validator: (value) {
                if (value == null || !ValidationHelper.isValidPassword(value)) {
                  return 'Password must be at least 8 characters with letters and numbers';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Toast.success(context, 'Form is valid!');
                }
              },
              child: const Text('Validate'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Пример 11: Использование Integration Service
class IntegrationServiceExample extends ConsumerWidget {
  const IntegrationServiceExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final integrationService = ref.watch(integrationServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Integration Service Example')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
            onPressed: () async {
              final result = await integrationService.integrateHackerOne(
                apiKey: 'your-api-key',
                apiSecret: 'your-api-secret',
              );
              if (result.isSuccess) {
                Toast.success(context, 'HackerOne integrated successfully!');
              } else {
                Toast.error(context, result.fold(
                  onSuccess: (_) => 'Unknown error',
                  onFailure: (msg, _, __) => msg,
                ));
              }
            },
            child: const Text('Integrate HackerOne'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () async {
              final result = await integrationService.getIntegratedServices();
              if (result.isSuccess) {
                final services = result.dataOrNull ?? [];
                Toast.info(context, 'Integrated services: ${services.length}');
              }
            },
            child: const Text('Get Integrated Services'),
          ),
        ],
      ),
    );
  }
}

/// Пример 12: Использование Backup Service
class BackupServiceExample extends ConsumerWidget {
  const BackupServiceExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backupService = ref.watch(backupServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Backup Service Example')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
            onPressed: () async {
              final result = await backupService.createBackup();
              if (result.isSuccess) {
                Toast.success(context, 'Backup created successfully!');
              } else {
                Toast.error(context, result.fold(
                  onSuccess: (_) => 'Unknown error',
                  onFailure: (msg, _, __) => msg,
                ));
              }
            },
            child: const Text('Create Backup'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () async {
              final result = await backupService.getBackupFiles();
              if (result.isSuccess) {
                final files = result.dataOrNull ?? [];
                Toast.info(context, 'Backup files: ${files.length}');
              }
            },
            child: const Text('Get Backup Files'),
          ),
        ],
      ),
    );
  }
}

/// Пример 13: Использование Shodan Service
class ShodanServiceExample extends ConsumerWidget {
  const ShodanServiceExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shodanService = ref.watch(shodanServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Shodan Service Example')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
            onPressed: () async {
              final result = await shodanService.searchHosts(query: 'apache');
              if (result.isSuccess) {
                Toast.success(context, 'Search completed!');
              } else {
                Toast.error(context, result.fold(
                  onSuccess: (_) => 'Unknown error',
                  onFailure: (msg, _, __) => msg,
                ));
              }
            },
            child: const Text('Search Hosts'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () async {
              final result = await shodanService.getHostInfo('8.8.8.8');
              if (result.isSuccess) {
                Toast.success(context, 'Host info retrieved!');
              }
            },
            child: const Text('Get Host Info'),
          ),
        ],
      ),
    );
  }
}

/// Пример 14: Использование VirusTotal Service
class VirusTotalServiceExample extends ConsumerWidget {
  const VirusTotalServiceExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final virustotalService = ref.watch(virustotalServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('VirusTotal Service Example')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
            onPressed: () async {
              final result = await virustotalService.scanUrl('https://example.com');
              if (result.isSuccess) {
                Toast.success(context, 'URL scanned!');
              } else {
                Toast.error(context, result.fold(
                  onSuccess: (_) => 'Unknown error',
                  onFailure: (msg, _, __) => msg,
                ));
              }
            },
            child: const Text('Scan URL'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () async {
              final result = await virustotalService.getDomainReport('example.com');
              if (result.isSuccess) {
                Toast.success(context, 'Domain report retrieved!');
              }
            },
            child: const Text('Get Domain Report'),
          ),
        ],
      ),
    );
  }
}


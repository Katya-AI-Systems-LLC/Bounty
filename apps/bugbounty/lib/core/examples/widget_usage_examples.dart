/// Примеры использования виджетов
///
/// Этот файл содержит примеры использования всех созданных виджетов
/// для быстрого понимания и интеграции в приложение.

import 'package:flutter/material.dart';
import '../widgets/date_range_picker_widget.dart';
import '../widgets/search_bar_advanced.dart';
import '../widgets/filter_chip_group_advanced.dart';
import '../widgets/empty_state_advanced.dart';
import '../widgets/loading_overlay_advanced.dart';
import '../widgets/confirmation_dialog_advanced.dart';
import '../utils/export_helper.dart';
import '../utils/validation_helper_advanced.dart';
import '../utils/color_helper_advanced.dart';
import '../utils/string_helper_advanced.dart';

// ============================================================================
// Пример 1: Использование DateRangePickerWidget
// ============================================================================

class DateRangePickerExample extends StatefulWidget {
  const DateRangePickerExample({super.key});

  @override
  State<DateRangePickerExample> createState() => _DateRangePickerExampleState();
}

class _DateRangePickerExampleState extends State<DateRangePickerExample> {
  DateTimeRange? selectedRange;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Date Range Picker Example')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DateRangePickerWidget(
              selectedRange: selectedRange,
              onRangeSelected: (range) {
                setState(() {
                  selectedRange = range;
                });
              },
              showPresets: true,
            ),
            if (selectedRange != null) ...[
              const SizedBox(height: 16),
              Text('Selected: ${selectedRange!.start} - ${selectedRange!.end}'),
            ],
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// Пример 2: Использование SearchBarAdvanced
// ============================================================================

class SearchBarExample extends StatefulWidget {
  const SearchBarExample({super.key});

  @override
  State<SearchBarExample> createState() => _SearchBarExampleState();
}

class _SearchBarExampleState extends State<SearchBarExample> {
  final List<String> suggestions = [
    'SQL Injection',
    'XSS',
    'CSRF',
    'Authentication Bypass',
  ];
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Bar Example')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SearchBarAdvanced(
              hintText: 'Search vulnerabilities...',
              onSearch: (query) {
                setState(() {
                  searchQuery = query;
                });
                // Perform search
              },
              suggestions: suggestions,
              showSuggestions: true,
              autoFocus: false,
            ),
          ),
          if (searchQuery.isNotEmpty)
            Expanded(
              child: ListView(
                children: [
                  ListTile(title: Text('Search results for: $searchQuery')),
                  // Display search results
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ============================================================================
// Пример 3: Использование FilterChipGroupAdvanced
// ============================================================================

class FilterChipGroupExample extends StatefulWidget {
  const FilterChipGroupExample({super.key});

  @override
  State<FilterChipGroupExample> createState() => _FilterChipGroupExampleState();
}

class _FilterChipGroupExampleState extends State<FilterChipGroupExample> {
  List<String> selectedSeverities = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Filter Chip Group Example')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FilterChipGroupAdvanced<String>(
              label: 'Severity',
              options: [
                FilterChipOption(
                  value: 'critical',
                  label: 'Critical',
                  icon: Icons.warning,
                ),
                FilterChipOption(
                  value: 'high',
                  label: 'High',
                  icon: Icons.error,
                ),
                FilterChipOption(
                  value: 'medium',
                  label: 'Medium',
                  icon: Icons.info,
                ),
                FilterChipOption(
                  value: 'low',
                  label: 'Low',
                  icon: Icons.check_circle,
                ),
              ],
              selectedValues: selectedSeverities,
              onSelectionChanged: (values) {
                setState(() {
                  selectedSeverities = values;
                });
              },
              multiSelect: true,
              showClearButton: true,
            ),
            const SizedBox(height: 16),
            Text('Selected: ${selectedSeverities.join(", ")}'),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// Пример 4: Использование EmptyStateAdvanced
// ============================================================================

class EmptyStateExample extends StatelessWidget {
  const EmptyStateExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Empty State Example')),
      body: EmptyStateAdvanced(
        title: 'No Reports Found',
        message: 'You haven\'t created any reports yet. Start by creating your first report.',
        icon: Icons.bug_report,
        actions: [
          EmptyStateAction(
            button: ElevatedButton.icon(
              onPressed: () {
                // Navigate to create report
              },
              icon: const Icon(Icons.add),
              label: const Text('Create Report'),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// Пример 5: Использование LoadingOverlayAdvanced
// ============================================================================

class LoadingOverlayExample extends StatefulWidget {
  const LoadingOverlayExample({super.key});

  @override
  State<LoadingOverlayExample> createState() => _LoadingOverlayExampleState();
}

class _LoadingOverlayExampleState extends State<LoadingOverlayExample> {
  bool isLoading = false;

  Future<void> _loadData() async {
    setState(() {
      isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Loading Overlay Example')),
      body: LoadingOverlayAdvanced(
        isLoading: isLoading,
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

// ============================================================================
// Пример 6: Использование ConfirmationDialogAdvanced
// ============================================================================

class ConfirmationDialogExample extends StatelessWidget {
  const ConfirmationDialogExample({super.key});

  Future<void> _showDeleteDialog(BuildContext context) async {
    final confirmed = await ConfirmationDialogAdvanced.show(
      context,
      title: 'Delete Report',
      message: 'Are you sure you want to delete this report? This action cannot be undone.',
      confirmText: 'Delete',
      cancelText: 'Cancel',
      isDestructive: true,
      icon: Icons.delete,
    );

    if (confirmed == true) {
      // Perform delete
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Report deleted')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmation Dialog Example')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _showDeleteDialog(context),
          child: const Text('Delete Report'),
        ),
      ),
    );
  }
}

// ============================================================================
// Пример 7: Использование ExportHelper
// ============================================================================

class ExportHelperExample extends StatelessWidget {
  const ExportHelperExample({super.key});

  Future<void> _exportReport(BuildContext context) async {
    final report = {
      'title': 'SQL Injection Vulnerability',
      'severity': 'high',
      'status': 'resolved',
      'description': 'Found SQL injection in login form',
      'steps': [
        'Navigate to login page',
        'Enter SQL payload',
        'Observe database error',
      ],
      'impact': 'Full database access possible',
    };

    try {
      await ExportHelper.exportReport(
        report: report,
        format: 'markdown',
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Report exported successfully')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Export failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Export Helper Example')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => _exportReport(context),
              child: const Text('Export Report (Markdown)'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                await ExportHelper.copyToClipboard('Sample text');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Copied to clipboard')),
                );
              },
              child: const Text('Copy to Clipboard'),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// Пример 8: Использование ValidationHelperAdvanced
// ============================================================================

class ValidationExample extends StatefulWidget {
  const ValidationExample({super.key});

  @override
  State<ValidationExample> createState() => _ValidationExampleState();
}

class _ValidationExampleState extends State<ValidationExample> {
  final _formKey = GlobalKey<FormState>();
  final _urlController = TextEditingController();
  final _emailController = TextEditingController();
  final _domainController = TextEditingController();

  @override
  void dispose() {
    _urlController.dispose();
    _emailController.dispose();
    _domainController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Validation Example')),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextFormField(
                controller: _urlController,
                decoration: const InputDecoration(
                  labelText: 'URL',
                  hintText: 'https://example.com',
                ),
                validator: ValidationHelperAdvanced.validateUrl,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'user@example.com',
                ),
                validator: ValidationHelperAdvanced.validateEmail,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _domainController,
                decoration: const InputDecoration(
                  labelText: 'Domain',
                  hintText: 'example.com',
                ),
                validator: ValidationHelperAdvanced.validateDomain,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('All fields are valid!')),
                    );
                  }
                },
                child: const Text('Validate'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// Пример 9: Использование ColorHelperAdvanced
// ============================================================================

class ColorHelperExample extends StatelessWidget {
  const ColorHelperExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Color Helper Example')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildColorCard('Critical', ColorHelperAdvanced.getSeverityColor('critical')),
          _buildColorCard('High', ColorHelperAdvanced.getSeverityColor('high')),
          _buildColorCard('Medium', ColorHelperAdvanced.getSeverityColor('medium')),
          _buildColorCard('Low', ColorHelperAdvanced.getSeverityColor('low')),
          const SizedBox(height: 16),
          Container(
            height: 100,
            decoration: BoxDecoration(
              gradient: ColorHelperAdvanced.createGradient(Colors.blue),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Text('Gradient Example', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorCard(String label, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color),
        title: Text(label),
        subtitle: Text(ColorHelperAdvanced.toHex(color)),
      ),
    );
  }
}

// ============================================================================
// Пример 10: Использование StringHelperAdvanced
// ============================================================================

class StringHelperExample extends StatelessWidget {
  const StringHelperExample({super.key});

  @override
  Widget build(BuildContext context) {
    final longText = 'This is a very long text that needs to be truncated';
    final email = 'user@example.com';
    final url = 'https://example.com/path/to/resource';
    final ip = '192.168.1.1';

    return Scaffold(
      appBar: AppBar(title: const Text('String Helper Example')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildInfoCard('Truncate', StringHelperAdvanced.truncate(longText, 20)),
          _buildInfoCard('Truncate Words', StringHelperAdvanced.truncateWords(longText, 5)),
          _buildInfoCard('Extract Domain', StringHelperAdvanced.extractDomain(url) ?? 'N/A'),
          _buildInfoCard('Extract Path', StringHelperAdvanced.extractPath(url) ?? 'N/A'),
          _buildInfoCard('Mask Email', StringHelperAdvanced.maskEmail(email)),
          _buildInfoCard('Mask IP', StringHelperAdvanced.maskIpAddress(ip)),
          _buildInfoCard('Format Bytes', StringHelperAdvanced.formatBytes(1024 * 1024)),
          _buildInfoCard('Format Number', StringHelperAdvanced.formatNumber(1234567)),
          _buildInfoCard('Count Words', StringHelperAdvanced.countWords(longText).toString()),
          _buildInfoCard('Is Valid URL', StringHelperAdvanced.isValidUrl(url).toString()),
          _buildInfoCard('Is Valid Email', StringHelperAdvanced.isValidEmail(email).toString()),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String label, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(label),
        subtitle: Text(value),
      ),
    );
  }
}


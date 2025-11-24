import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/integrations_provider.dart';

class AddIntegrationDialog extends ConsumerStatefulWidget {
  const AddIntegrationDialog({super.key});

  @override
  ConsumerState<AddIntegrationDialog> createState() => _AddIntegrationDialogState();
}

class _AddIntegrationDialogState extends ConsumerState<AddIntegrationDialog> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedType;
  final Map<String, TextEditingController> _controllers = {};

  final List<Map<String, dynamic>> _integrationTypes = [
    {
      'id': 'hackerone',
      'name': 'HackerOne',
      'icon': Icons.security,
      'color': Colors.orange,
      'fields': ['api_key', 'api_secret'],
    },
    {
      'id': 'bugcrowd',
      'name': 'Bugcrowd',
      'icon': Icons.bug_report,
      'color': Colors.purple,
      'fields': ['api_key'],
    },
    {
      'id': 'intigriti',
      'name': 'Intigriti',
      'icon': Icons.shield,
      'color': Colors.blue,
      'fields': ['api_key'],
    },
    {
      'id': 'shodan',
      'name': 'Shodan',
      'icon': Icons.search,
      'color': Colors.green,
      'fields': ['api_key'],
    },
    {
      'id': 'virustotal',
      'name': 'VirusTotal',
      'icon': Icons.virus,
      'color': Colors.red,
      'fields': ['api_key'],
    },
  ];

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 500),
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add Integration',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Integration Type',
                    border: OutlineInputBorder(),
                  ),
                  value: _selectedType,
                  items: _integrationTypes.map((type) {
                    return DropdownMenuItem(
                      value: type['id'] as String,
                      child: Row(
                        children: [
                          Icon(
                            type['icon'] as IconData,
                            color: type['color'] as Color,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(type['name'] as String),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedType = value;
                      // Инициализировать контроллеры для выбранного типа
                      final type = _integrationTypes.firstWhere(
                        (t) => t['id'] == value,
                      );
                      final fields = type['fields'] as List<String>;
                      for (final field in fields) {
                        if (!_controllers.containsKey(field)) {
                          _controllers[field] = TextEditingController();
                        }
                      }
                    });
                  },
                ),
                if (_selectedType != null) ...[
                  const SizedBox(height: 24),
                  ..._buildFields(),
                ],
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _connect,
                      child: const Text('Connect'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildFields() {
    if (_selectedType == null) return [];

    final type = _integrationTypes.firstWhere(
      (t) => t['id'] == _selectedType,
    );
    final fields = type['fields'] as List<String>;

    return fields.map((field) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: TextFormField(
          controller: _controllers[field],
          decoration: InputDecoration(
            labelText: _getFieldLabel(field),
            hintText: _getFieldHint(field),
            border: const OutlineInputBorder(),
            suffixIcon: field.contains('secret') || field.contains('key')
                ? IconButton(
                    icon: const Icon(Icons.visibility_off),
                    onPressed: () {
                      // Toggle visibility
                    },
                  )
                : null,
          ),
          obscureText: field.contains('secret'),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'This field is required';
            }
            return null;
          },
        ),
      );
    }).toList();
  }

  String _getFieldLabel(String field) {
    switch (field) {
      case 'api_key':
        return 'API Key';
      case 'api_secret':
        return 'API Secret';
      default:
        return field;
    }
  }

  String _getFieldHint(String field) {
    switch (field) {
      case 'api_key':
        return 'Enter your API key';
      case 'api_secret':
        return 'Enter your API secret';
      default:
        return '';
    }
  }

  void _connect() {
    if (_formKey.currentState!.validate() && _selectedType != null) {
      final credentials = <String, String>{};
      for (final entry in _controllers.entries) {
        credentials[entry.key] = entry.value.text;
      }

      ref.read(integrationsProvider.notifier).connectIntegration(
            type: _selectedType!,
            credentials: credentials,
          );

      Navigator.pop(context);
    }
  }
}


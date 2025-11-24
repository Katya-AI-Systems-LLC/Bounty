import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/entities/osint_result.dart';

class OSINTResultCard extends StatelessWidget {
  final OSINTResult result;

  const OSINTResultCard({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  _getIcon(result.type),
                  color: _getColor(result.type),
                ),
                const SizedBox(width: 8),
                Text(
                  '${result.type.toUpperCase()} Search Results',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: result.query));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Copied to clipboard')),
                    );
                  },
                ),
              ],
            ),
            const Divider(),
            const SizedBox(height: 8),
            Text(
              'Query: ${result.query}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ..._buildDataItems(context, result.data),
            const SizedBox(height: 16),
            Text(
              'Searched: ${result.timestamp.toFormattedDateTime()}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDataItems(BuildContext context, Map<String, dynamic> data) {
    return data.entries.map((entry) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 120,
              child: Text(
                '${entry.key.capitalize()}:',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
            ),
            Expanded(
              child: _buildValueWidget(context, entry.key, entry.value),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildValueWidget(BuildContext context, String key, dynamic value) {
    if (value is List) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: value.map((item) {
          if (item is Map) {
            return Card(
              margin: const EdgeInsets.only(bottom: 4),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: item.entries.map((e) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text('${e.key}: ${e.value}'),
                    );
                  }).toList(),
                ),
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Chip(label: Text(item.toString())),
          );
        }).toList(),
      );
    } else if (value is Map) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: value.entries.map((e) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Text('${e.key}: ${e.value}'),
          );
        }).toList(),
      );
    } else if (value.toString().isValidUrl()) {
      return InkWell(
        onTap: () async {
          final uri = Uri.parse(value.toString());
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
        child: Text(
          value.toString(),
          style: const TextStyle(
            color: Colors.blue,
            decoration: TextDecoration.underline,
          ),
        ),
      );
    }
    return Text(value.toString());
  }

  IconData _getIcon(String type) {
    switch (type.toLowerCase()) {
      case 'domain':
        return Icons.language;
      case 'ip':
        return Icons.computer;
      case 'email':
        return Icons.email;
      default:
        return Icons.search;
    }
  }

  Color _getColor(String type) {
    switch (type.toLowerCase()) {
      case 'domain':
        return Colors.blue;
      case 'ip':
        return Colors.green;
      case 'email':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}


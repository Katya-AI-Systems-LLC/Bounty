import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../models/osint_result.dart';

class OSINTResultView extends StatelessWidget {
  final List<OSINTResult> results;

  const OSINTResultView({
    super.key,
    required this.results,
  });

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return const Center(
        child: Text('No results found'),
      );
    }

    // Group results by type
    final groupedResults = <OSINTResultType, List<OSINTResult>>{};
    for (final result in results) {
      groupedResults.putIfAbsent(result.type, () => []).add(result);
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: groupedResults.length,
      itemBuilder: (context, index) {
        final entry = groupedResults.entries.elementAt(index);
        return _OSINTResultGroup(
          type: entry.key,
          results: entry.value,
        )
            .animate()
            .fadeIn(duration: 300.ms, delay: (index * 100).ms)
            .slideX(begin: 0.1);
      },
    );
  }
}

class _OSINTResultGroup extends StatelessWidget {
  final OSINTResultType type;
  final List<OSINTResult> results;

  const _OSINTResultGroup({
    required this.type,
    required this.results,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final firstResult = results.first;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: firstResult.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  firstResult.icon,
                  color: firstResult.color,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                _getTypeLabel(type),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Chip(
                label: Text('${results.length}'),
                backgroundColor: firstResult.color.withOpacity(0.1),
              ),
            ],
          ),
        ),
        ...results.map((result) => _OSINTResultItem(result: result)),
        const SizedBox(height: 24),
      ],
    );
  }

  String _getTypeLabel(OSINTResultType type) {
    switch (type) {
      case OSINTResultType.subdomain:
        return 'Subdomains';
      case OSINTResultType.dns:
        return 'DNS Records';
      case OSINTResultType.port:
        return 'Open Ports';
      case OSINTResultType.ssl:
        return 'SSL/TLS Info';
      case OSINTResultType.whois:
        return 'Whois Data';
      case OSINTResultType.email:
        return 'Email Info';
      case OSINTResultType.social:
        return 'Social Media';
      case OSINTResultType.dataBreach:
        return 'Data Breaches';
      case OSINTResultType.ip:
        return 'IP Information';
      case OSINTResultType.domain:
        return 'Domain Info';
      case OSINTResultType.technology:
        return 'Technologies';
      case OSINTResultType.vulnerability:
        return 'Vulnerabilities';
    }
  }
}

class _OSINTResultItem extends StatelessWidget {
  final OSINTResult result;

  const _OSINTResultItem({required this.result});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: result.color.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  result.title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (result.confidence != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: result.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '${(result.confidence! * 100).toInt()}%',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: result.color,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            result.description,
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          if (result.data.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: result.data.entries.map((entry) {
                return Chip(
                  label: Text('${entry.key}: ${entry.value}'),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                );
              }).toList(),
            ),
          ],
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.access_time,
                size: 12,
                color: Colors.grey[500],
              ),
              const SizedBox(width: 4),
              Text(
                timeago.format(result.timestamp),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.grey[500],
                  fontSize: 10,
                ),
              ),
              if (result.source != null) ...[
                const SizedBox(width: 12),
                Icon(
                  Icons.source,
                  size: 12,
                  color: Colors.grey[500],
                ),
                const SizedBox(width: 4),
                Text(
                  result.source!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.grey[500],
                    fontSize: 10,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}


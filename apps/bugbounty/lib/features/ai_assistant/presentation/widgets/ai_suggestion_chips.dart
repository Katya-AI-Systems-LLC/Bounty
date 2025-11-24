import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AiSuggestionChips extends StatelessWidget {
  final Function(String) onSuggestionTap;

  const AiSuggestionChips({
    super.key,
    required this.onSuggestionTap,
  });

  static const List<String> suggestions = [
    'Help me write a vulnerability report',
    'Suggest vulnerabilities to test',
    'Improve my bug bounty report',
    'Explain OWASP Top 10',
    'Best practices for bug hunting',
    'How to find SQL injection',
    'XSS testing techniques',
    'API security testing',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Suggestions',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: suggestions
                .map(
                  (suggestion) => ActionChip(
                    label: Text(suggestion),
                    onPressed: () => onSuggestionTap(suggestion),
                    backgroundColor: theme.cardColor,
                    side: BorderSide(
                      color: theme.primaryColor.withOpacity(0.3),
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 300.ms)
                      .slideY(begin: 0.2),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}


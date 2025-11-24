import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../models/collaboration_message.dart';

class CollaborationChatMessage extends StatelessWidget {
  final CollaborationMessage message;

  const CollaborationChatMessage({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCurrentUser = message.senderId == 'current_user';

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment:
            isCurrentUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isCurrentUser) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: theme.primaryColor.withOpacity(0.1),
              child: message.senderAvatarUrl != null
                  ? ClipOval(
                      child: Image.network(
                        message.senderAvatarUrl!,
                        fit: BoxFit.cover,
                      ),
                    )
                  : Text(
                      message.senderName[0].toUpperCase(),
                      style: TextStyle(
                        color: theme.primaryColor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isCurrentUser
                    ? theme.primaryColor
                    : theme.cardColor,
                borderRadius: BorderRadius.circular(16).copyWith(
                  bottomRight: isCurrentUser ? const Radius.circular(4) : null,
                  bottomLeft: !isCurrentUser ? const Radius.circular(4) : null,
                ),
                border: !isCurrentUser
                    ? Border.all(
                        color: Colors.grey.withOpacity(0.2),
                        width: 1,
                      )
                    : null,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isCurrentUser)
                    Text(
                      message.senderName,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  if (!isCurrentUser) const SizedBox(height: 4),
                  Text(
                    message.content,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isCurrentUser ? Colors.white : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    timeago.format(message.timestamp),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isCurrentUser ? Colors.white70 : Colors.grey[600],
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isCurrentUser) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 16,
              backgroundColor: theme.primaryColor.withOpacity(0.1),
              child: const Icon(
                Icons.person,
                size: 16,
              ),
            ),
          ],
        ],
      ),
    );
  }
}


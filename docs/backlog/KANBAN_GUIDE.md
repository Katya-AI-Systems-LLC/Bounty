# 📋 Руководство по Kanban Board

## Создание доски

```dart
import 'package:bugbounty_hunter/backlog/boards/kanban_board.dart';

final board = KanbanBoard(
  id: 'board-1',
  name: 'Bug Bounty Board',
  columns: [
    Column(id: 'todo', name: 'To Do'),
    Column(id: 'in-progress', name: 'In Progress'),
    Column(id: 'review', name: 'Review'),
    Column(id: 'done', name: 'Done'),
  ],
);
```

## Управление карточками

```dart
final card = Card(
  id: 'card-1',
  title: 'Fix SQL Injection',
  type: CardType.bug,
  priority: Priority.high,
);

await board.addCard(card);
await board.moveCard('card-1', 'todo', 'in-progress');
```


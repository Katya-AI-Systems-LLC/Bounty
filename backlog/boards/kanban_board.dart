/// Kanban Board для бэклога
library kanban_board;

/// Kanban Board
class KanbanBoard {
  final String id;
  final String name;
  final List<Column> columns;
  final List<Card> cards;

  KanbanBoard({
    required this.id,
    required this.name,
    this.columns = const [],
    this.cards = const [],
  });

  /// Переместить карточку
  Future<void> moveCard(String cardId, String fromColumn, String toColumn) async {
    // Перемещение карточки между колонками
  }

  /// Добавить карточку
  Future<void> addCard(Card card) async {
    // Добавление карточки
  }

  /// Удалить карточку
  Future<void> removeCard(String cardId) async {
    // Удаление карточки
  }
}

/// Колонка
class Column {
  final String id;
  final String name;
  final int limit;
  final List<Card> cards;

  Column({
    required this.id,
    required this.name,
    this.limit = 0,
    this.cards = const [],
  });
}

/// Карточка
class Card {
  final String id;
  final String title;
  final String? description;
  final CardType type;
  final Priority priority;
  final List<String> assignees;
  final List<String> labels;

  Card({
    required this.id,
    required this.title,
    this.description,
    this.type = CardType.task,
    this.priority = Priority.medium,
    this.assignees = const [],
    this.labels = const [],
  });
}

enum CardType { task, bug, feature, epic, story }

enum Priority { low, medium, high, critical }


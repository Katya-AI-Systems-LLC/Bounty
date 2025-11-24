/// Сервис для работы с Kanban досками
library kanban_service;

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'kanban_service.g.dart';

/// Сервис Kanban
class KanbanService {
  /// Создать доску
  Future<KanbanBoard> createBoard(String name) async {
    // Создание доски
    return KanbanBoard(id: '', name: name);
  }

  /// Получить доску
  Future<KanbanBoard?> getBoard(String boardId) async {
    // Получение доски
    return null;
  }

  /// Обновить доску
  Future<void> updateBoard(KanbanBoard board) async {
    // Обновление доски
  }

  /// Удалить доску
  Future<void> deleteBoard(String boardId) async {
    // Удаление доски
  }

  /// Добавить карточку
  Future<void> addCard(String boardId, Card card) async {
    // Добавление карточки
  }

  /// Переместить карточку
  Future<void> moveCard(
    String boardId,
    String cardId,
    String fromColumn,
    String toColumn,
  ) async {
    // Перемещение карточки
  }

  /// Обновить карточку
  Future<void> updateCard(String boardId, Card card) async {
    // Обновление карточки
  }

  /// Удалить карточку
  Future<void> deleteCard(String boardId, String cardId) async {
    // Удаление карточки
  }
}

/// Kanban доска
class KanbanBoard {
  final String id;
  final String name;
  final List<Column> columns;
  final DateTime createdAt;
  final DateTime updatedAt;

  KanbanBoard({
    required this.id,
    required this.name,
    this.columns = const [],
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();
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
  final DateTime createdAt;
  final DateTime updatedAt;

  Card({
    required this.id,
    required this.title,
    this.description,
    this.type = CardType.task,
    this.priority = Priority.medium,
    this.assignees = const [],
    this.labels = const [],
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();
}

enum CardType { task, bug, feature, epic, story }

enum Priority { low, medium, high, critical }

@riverpod
KanbanService kanbanService(KanbanServiceRef ref) {
  return KanbanService();
}


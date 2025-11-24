/// Сервис для управления спринтами
library sprint_service;

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sprint_service.g.dart';

/// Сервис спринтов
class SprintService {
  /// Создать спринт
  Future<Sprint> createSprint(SprintConfig config) async {
    // Создание спринта
    return Sprint();
  }

  /// Получить спринт
  Future<Sprint?> getSprint(String sprintId) async {
    // Получение спринта
    return null;
  }

  /// Начать спринт
  Future<void> startSprint(String sprintId) async {
    // Начало спринта
  }

  /// Завершить спринт
  Future<void> completeSprint(String sprintId) async {
    // Завершение спринта
  }

  /// Получить метрики
  Future<SprintMetrics> getMetrics(String sprintId) async {
    // Получение метрик
    return SprintMetrics();
  }

  /// Добавить историю
  Future<void> addStory(String sprintId, UserStory story) async {
    // Добавление истории
  }

  /// Обновить историю
  Future<void> updateStory(String sprintId, UserStory story) async {
    // Обновление истории
  }

  /// Удалить историю
  Future<void> removeStory(String sprintId, String storyId) async {
    // Удаление истории
  }
}

/// Спринт
class Sprint {
  final String id;
  final String name;
  final DateTime startDate;
  final DateTime endDate;
  final SprintStatus status;
  final List<UserStory> stories;
  final SprintGoal goal;
  final DateTime createdAt;
  final DateTime updatedAt;

  Sprint({
    required this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    this.status = SprintStatus.planned,
    this.stories = const [],
    required this.goal,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();
}

enum SprintStatus { planned, active, completed, cancelled }

/// Цель спринта
class SprintGoal {
  final String description;
  final List<String> objectives;

  SprintGoal({
    required this.description,
    this.objectives = const [],
  });
}

/// Пользовательская история
class UserStory {
  final String id;
  final String title;
  final String description;
  final int storyPoints;
  final StoryStatus status;
  final List<Task> tasks;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserStory({
    required this.id,
    required this.title,
    required this.description,
    this.storyPoints = 0,
    this.status = StoryStatus.backlog,
    this.tasks = const [],
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();
}

enum StoryStatus {
  backlog,
  todo,
  inProgress,
  review,
  done,
}

/// Задача
class Task {
  final String id;
  final String title;
  final TaskStatus status;
  final int estimatedHours;
  final DateTime createdAt;
  final DateTime updatedAt;

  Task({
    required this.id,
    required this.title,
    this.status = TaskStatus.todo,
    this.estimatedHours = 0,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();
}

enum TaskStatus { todo, inProgress, done }

/// Конфигурация спринта
class SprintConfig {
  final String name;
  final int duration; // в днях
  final DateTime? startDate;
  final SprintGoal goal;

  SprintConfig({
    required this.name,
    this.duration = 14,
    this.startDate,
    required this.goal,
  });
}

/// Метрики спринта
class SprintMetrics {
  final int plannedStoryPoints;
  final int completedStoryPoints;
  final double velocity;
  final double burndown;
  final List<BurndownPoint> burndownData;

  SprintMetrics({
    this.plannedStoryPoints = 0,
    this.completedStoryPoints = 0,
    this.velocity = 0.0,
    this.burndown = 0.0,
    this.burndownData = const [],
  });
}

/// Точка burndown
class BurndownPoint {
  final DateTime date;
  final int remainingStoryPoints;

  BurndownPoint({
    required this.date,
    required this.remainingStoryPoints,
  });
}

@riverpod
SprintService sprintService(SprintServiceRef ref) {
  return SprintService();
}


/// Менеджер спринтов для бэклога
library sprint_manager;

/// Менеджер спринтов
class SprintManager {
  final List<Sprint> sprints;
  final VelocityTracker velocityTracker;

  SprintManager({
    this.sprints = const [],
    VelocityTracker? velocityTracker,
  }) : velocityTracker = velocityTracker ?? VelocityTracker();

  /// Создать спринт
  Future<Sprint> createSprint(SprintConfig config) async {
    // Создание нового спринта
    return Sprint();
  }

  /// Начать спринт
  Future<void> startSprint(String sprintId) async {
    // Начало спринта
  }

  /// Завершить спринт
  Future<void> completeSprint(String sprintId) async {
    // Завершение спринта
  }

  /// Получить метрики спринта
  Future<SprintMetrics> getMetrics(String sprintId) async {
    // Получение метрик спринта
    return SprintMetrics();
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

  Sprint({
    required this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    this.status = SprintStatus.planned,
    this.stories = const [],
    required this.goal,
  });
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

  UserStory({
    required this.id,
    required this.title,
    required this.description,
    this.storyPoints = 0,
    this.status = StoryStatus.backlog,
    this.tasks = const [],
  });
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

  Task({
    required this.id,
    required this.title,
    this.status = TaskStatus.todo,
    this.estimatedHours = 0,
  });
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

/// Трекер скорости
class VelocityTracker {
  final List<VelocityPoint> points;

  VelocityTracker({this.points = const []});

  double getAverageVelocity() {
    if (points.isEmpty) return 0.0;
    final total = points.fold(0.0, (sum, point) => sum + point.velocity);
    return total / points.length;
  }
}

/// Точка скорости
class VelocityPoint {
  final int sprintNumber;
  final double velocity;
  final DateTime date;

  VelocityPoint({
    required this.sprintNumber,
    required this.velocity,
    required this.date,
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


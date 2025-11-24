# 📋 Руководство по Sprint Management

## Создание спринта

```dart
import 'package:bugbounty_hunter/backlog/sprints/sprint_manager.dart';

final manager = SprintManager();

final config = SprintConfig(
  name: 'Sprint 1',
  duration: 14,
  goal: SprintGoal(
    description: 'Improve security features',
    objectives: ['Fix vulnerabilities', 'Add new features'],
  ),
);

final sprint = await manager.createSprint(config);
await manager.startSprint(sprint.id);
```

## Метрики спринта

```dart
final metrics = await manager.getMetrics(sprint.id);
print('Planned: ${metrics.plannedStoryPoints}');
print('Completed: ${metrics.completedStoryPoints}');
print('Velocity: ${metrics.velocity}');
```


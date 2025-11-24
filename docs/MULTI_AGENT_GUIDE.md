# 🤖 Multi-Agent System Guide

## Описание

Руководство по использованию мульти-агентной системы в Bug Bounty Hunter.

## Возможности

- ✅ Множественные AI агенты
- ✅ Координация агентов
- ✅ Коммуникация между агентами
- ✅ Распределение задач
- ✅ Агрегация результатов

## Использование

### Создание системы

```dart
final system = MultiAgentSystem();

// Добавление агентов
system.addAgent(AIAgent(
  id: 'analyzer',
  type: AgentType.specialist,
));

system.addAgent(AIAgent(
  id: 'generator',
  type: AgentType.generalist,
));
```

### Выполнение задачи

```dart
final task = Task(
  id: 'task1',
  type: TaskType.analysis,
  parameters: {'target': 'example.com'},
);

final result = await system.executeTask(task);
```

## Интеграция в приложение

```dart
final multiAgentService = ref.watch(multiAgentServiceProvider);
await multiAgentService.initialize();
await multiAgentService.addAgent(agentConfig);
final result = await multiAgentService.executeTask(task);
```


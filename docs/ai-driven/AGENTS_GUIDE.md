# 🤖 Руководство по AI Agents

## Автономные агенты

### Bug Hunter Agent
```dart
final agent = AutonomousAgent(
  id: 'bug-hunter-1',
  type: AgentType.bugHunter,
  capabilities: [
    AgentCapability(name: 'vulnerability_scanning', type: CapabilityType.analysis),
    AgentCapability(name: 'report_generation', type: CapabilityType.generation),
  ],
);

final result = await agent.executeTask(Task(
  id: 'task-1',
  type: TaskType.scan,
  parameters: {'target': 'https://example.com'},
));
```

### OSINT Agent
```dart
final osintAgent = AutonomousAgent(
  id: 'osint-1',
  type: AgentType.osintAgent,
  capabilities: [
    AgentCapability(name: 'domain_enumeration', type: CapabilityType.analysis),
    AgentCapability(name: 'social_media_analysis', type: CapabilityType.analysis),
  ],
);
```

## Мульти-агентные системы

```dart
final system = MultiAgentSystem(
  agents: [bugHunterAgent, osintAgent, reportGeneratorAgent],
  strategy: CoordinationStrategy.decentralized,
);

await system.coordinate();
await system.distributeTasks(tasks);
```

## Координация агентов

### Централизованная
- Один координатор управляет всеми агентами

### Децентрализованная
- Агенты координируются между собой

### Иерархическая
- Многоуровневая структура координации

### Рыночная
- Агенты конкурируют за задачи


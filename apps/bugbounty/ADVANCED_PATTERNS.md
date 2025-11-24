# Продвинутые паттерны проектирования

Этот документ описывает все реализованные паттерны проектирования в проекте.

## Содержание

- [Repository Pattern](#repository-pattern)
- [Command Pattern](#command-pattern)
- [Observer Pattern](#observer-pattern)
- [Factory Pattern](#factory-pattern)
- [Adapter Pattern](#adapter-pattern)
- [Decorator Pattern](#decorator-pattern)
- [Strategy Pattern](#strategy-pattern)

## Repository Pattern

Паттерн для абстракции доступа к данным.

### Базовый интерфейс

```dart
abstract class Repository<T, ID> {
  Future<Result<List<T>>> getAll();
  Future<Result<T?>> getById(ID id);
  Future<Result<T>> create(T entity);
  Future<Result<T>> update(ID id, T entity);
  Future<Result<void>> delete(ID id);
  Future<Result<bool>> exists(ID id);
  Future<Result<int>> count();
}
```

### Расширенные варианты

- **SearchableRepository**: Поддержка поиска
- **PaginatedRepository**: Поддержка пагинации
- **CachedRepository**: Поддержка кэширования

### Пример использования

```dart
class ReportRepository implements SearchableRepository<Report, String> {
  @override
  Future<Result<List<Report>>> getAll() async {
    // Реализация
  }

  @override
  Future<Result<List<Report>>> search(String query) async {
    // Реализация поиска
  }
}
```

## Command Pattern

Паттерн для инкапсуляции запросов как объектов.

### Базовый интерфейс

```dart
abstract class Command<T> {
  Future<Result<T>> execute();
  Future<Result<void>> undo();
  bool get canUndo => false;
}
```

### CommandManager

Менеджер для управления историей команд и отменой.

```dart
final manager = CommandManager();

// Выполнить команду
await manager.execute(createReportCommand);

// Отменить
await manager.undo();

// Повторить
await manager.redo();
```

### Пример использования

```dart
class CreateReportCommand implements Command<Report> {
  final ReportRepository repository;
  final Report report;

  CreateReportCommand(this.repository, this.report);

  @override
  Future<Result<Report>> execute() async {
    return await repository.create(report);
  }

  @override
  Future<Result<void>> undo() async {
    return await repository.delete(report.id);
  }

  @override
  bool get canUndo => true;
}
```

## Observer Pattern

Паттерн для уведомления объектов об изменениях состояния.

### Базовые компоненты

```dart
// Наблюдатель
abstract class Observer<T> {
  void onUpdate(T data);
}

// Субъект
abstract class Subject<T> {
  void attach(Observer<T> observer);
  void detach(Observer<T> observer);
  void notify(T data);
}
```

### Реализации

- **ObservableSubject**: Базовая реализация
- **StreamObserver**: Наблюдатель на основе Stream
- **FilteredObserver**: Наблюдатель с фильтрацией
- **TransformedObserver**: Наблюдатель с трансформацией

### Пример использования

```dart
final subject = ObservableSubject<String>();

subject.attach(Observer<String>((data) {
  print('Received: $data');
}));

subject.notify('Hello');
```

## Factory Pattern

Паттерн для создания объектов без указания конкретных классов.

### Базовый интерфейс

```dart
abstract class Factory<T> {
  T create();
}
```

### Реализации

- **FactoryRegistry**: Регистр фабрик
- **CachedFactory**: Фабрика с кэшированием (Singleton)
- **PooledFactory**: Фабрика с пулом объектов

### Пример использования

```dart
final registry = FactoryRegistry();

registry.register<Report>(() => ReportFactory());

final report = registry.create<Report>();
```

## Adapter Pattern

Паттерн для адаптации интерфейса одного класса к другому.

### Базовый интерфейс

```dart
abstract class Adapter<T, R> {
  R adapt(T source);
  T reverseAdapt(R target);
}
```

### Реализации

- **ListAdapter**: Адаптер для списков
- **ValidatedAdapter**: Адаптер с валидацией
- **CachedAdapter**: Адаптер с кэшированием

### Пример использования

```dart
class ReportToDtoAdapter implements Adapter<Report, ReportDto> {
  @override
  ReportDto adapt(Report source) {
    return ReportDto(
      id: source.id,
      title: source.title,
    );
  }

  @override
  Report reverseAdapt(ReportDto target) {
    return Report(
      id: target.id,
      title: target.title,
    );
  }
}
```

## Decorator Pattern

Паттерн для динамического добавления функциональности объектам.

### Базовые компоненты

```dart
abstract class Component {
  void operation();
}

abstract class Decorator implements Component {
  final Component component;
  Decorator(this.component);
}
```

### Реализации

- **LoggingDecorator**: Декоратор с логированием
- **CachingDecorator**: Декоратор с кэшированием
- **AuthorizationDecorator**: Декоратор с проверкой прав

### Пример использования

```dart
Component component = ConcreteComponent();
component = LoggingDecorator(component);
component = CachingDecorator(component);
component.operation();
```

## Strategy Pattern

Паттерн для определения семейства алгоритмов и инкапсуляции каждого из них.

### Базовый интерфейс

```dart
abstract class Strategy<T, R> {
  Future<Result<R>> execute(T input);
}
```

### Реализации

- **StrategyContext**: Контекст стратегии
- **StrategyRegistry**: Регистр стратегий
- **CompositeStrategy**: Композитная стратегия
- **ConditionalStrategy**: Условная стратегия

### Пример использования

```dart
final context = StrategyContext<String, String>();

context.setStrategy(UpperCaseStrategy());
final result = await context.execute('hello'); // 'HELLO'

context.setStrategy(LowerCaseStrategy());
final result2 = await context.execute('HELLO'); // 'hello'
```

## Преимущества использования паттернов

1. **Переиспользуемость**: Код можно использовать в разных местах
2. **Тестируемость**: Легко тестировать изолированные компоненты
3. **Расширяемость**: Легко добавлять новую функциональность
4. **Поддерживаемость**: Код легче понимать и поддерживать
5. **Гибкость**: Легко изменять поведение без изменения кода

## Интеграция

Все паттерны интегрированы через:

```dart
import 'package:bugbounty/core/patterns/patterns.dart';
```

## Дополнительные ресурсы

- [Исходный код паттернов](lib/core/patterns/)
- [Примеры использования](lib/core/utils/)


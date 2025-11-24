# Продвинутые виджеты

Этот документ описывает все созданные продвинутые виджеты для улучшения UI/UX.

## Содержание

- [Advanced StatefulBuilder](#advanced-statefulbuilder)
- [Conditional Renderer](#conditional-renderer)
- [Lazy Loader](#lazy-loader)
- [Virtualized List](#virtualized-list)
- [Infinite Scroll](#infinite-scroll)
- [Optimized Image](#optimized-image)
- [Performance Monitor](#performance-monitor)

## Advanced StatefulBuilder

Продвинутый StatefulBuilder с дополнительными возможностями.

### Возможности

- Callbacks для init и dispose
- Поддержка ключей для перестроения
- Безопасное обновление состояния

### Пример использования

```dart
AdvancedStatefulBuilder(
  onInit: () => print('Initialized'),
  onDispose: () => print('Disposed'),
  builder: (context, setState) {
    return ElevatedButton(
      onPressed: () => setState(() {
        // Обновить состояние
      }),
      child: Text('Update'),
    );
  },
)
```

## Conditional Renderer

Виджеты для условного рендеринга.

### Типы

- **ConditionalRenderer**: Простой условный рендеринг
- **MultiConditionalRenderer**: Множественные условия
- **ValueRenderer**: Рендеринг на основе значения

### Пример использования

```dart
ConditionalRenderer(
  condition: isLoading,
  trueWidget: CircularProgressIndicator(),
  falseWidget: ContentWidget(),
  loadingWidget: LoadingWidget(),
  isLoading: isInitializing,
)

MultiConditionalRenderer(
  cases: [
    ConditionalCase(
      condition: () => isError,
      widget: ErrorWidget(),
    ),
    ConditionalCase(
      condition: () => isEmpty,
      widget: EmptyWidget(),
    ),
  ],
  defaultWidget: ContentWidget(),
)
```

## Lazy Loader

Виджеты для ленивой загрузки контента.

### Типы

- **LazyLoader**: Ленивая загрузка одного виджета
- **LazyListLoader**: Ленивая загрузка списка

### Пример использования

```dart
LazyLoader(
  loader: () async => await loadHeavyWidget(),
  loadingWidget: CircularProgressIndicator(),
  errorWidget: ErrorWidget(),
  delay: Duration(seconds: 1),
)

LazyListLoader<Report>(
  loader: () async => await fetchReports(),
  itemBuilder: (context, report, index) {
    return ReportCard(report: report);
  },
  emptyWidget: EmptyStateWidget(),
)
```

## Virtualized List

Виртуализированные списки для больших объемов данных.

### Типы

- **VirtualizedList**: Виртуализированный список
- **VirtualizedGrid**: Виртуализированная сетка

### Пример использования

```dart
VirtualizedList<Report>(
  items: reports,
  itemHeight: 100,
  itemBuilder: (context, report, index) {
    return ReportCard(report: report);
  },
)

VirtualizedGrid<Report>(
  items: reports,
  crossAxisCount: 2,
  itemBuilder: (context, report, index) {
    return ReportCard(report: report);
  },
)
```

## Infinite Scroll

Виджет для бесконечной прокрутки с автоматической загрузкой.

### Возможности

- Автоматическая загрузка при прокрутке
- Поддержка пагинации
- Обработка ошибок
- Индикаторы загрузки

### Пример использования

```dart
InfiniteScroll<Report>(
  loadMore: (page, pageSize) async {
    return await api.getReports(page: page, pageSize: pageSize);
  },
  itemBuilder: (context, report, index) {
    return ReportCard(report: report);
  },
  pageSize: 20,
  loadingWidget: LoadingIndicator(),
  errorWidget: ErrorWidget(),
)
```

## Optimized Image

Оптимизированные виджеты для работы с изображениями.

### Типы

- **OptimizedImage**: Изображение с кэшированием
- **LazyImage**: Ленивая загрузка изображений

### Возможности

- Автоматическое кэширование
- Ленивая загрузка
- Оптимизация памяти
- Плейсхолдеры и обработка ошибок

### Пример использования

```dart
OptimizedImage(
  imageUrl: 'https://example.com/image.jpg',
  width: 200,
  height: 200,
  fit: BoxFit.cover,
  placeholder: LoadingIndicator(),
  errorWidget: ErrorIcon(),
)

LazyImage(
  imageUrl: 'https://example.com/image.jpg',
  width: 200,
  height: 200,
)
```

## Performance Monitor

Виджет для мониторинга производительности рендеринга.

### Возможности

- Отслеживание FPS
- Измерение времени кадров
- Визуальный оверлей
- Автоматическая отчетность

### Пример использования

```dart
PerformanceMonitorWidget(
  showOverlay: true,
  reportInterval: Duration(seconds: 5),
  child: YourWidget(),
)
```

## Преимущества

1. **Производительность**: Оптимизация рендеринга
2. **Память**: Эффективное использование памяти
3. **UX**: Улучшенный пользовательский опыт
4. **Гибкость**: Легко настраивать и расширять
5. **Переиспользуемость**: Можно использовать везде

## Интеграция

Все виджеты доступны через:

```dart
import 'package:bugbounty/core/widgets/advanced/advanced_widgets.dart';
```

## Дополнительные ресурсы

- [Исходный код виджетов](lib/core/widgets/advanced/)
- [Примеры использования](lib/core/utils/)


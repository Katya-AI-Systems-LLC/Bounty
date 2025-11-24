# 🚀 Руководство по генерации кода

## Генерация кода

```dart
final generator = CodeGenerator();

final code = await generator.generate(
  'Create a function to validate email addresses',
  language: 'dart',
  context: CodeContext(
    framework: 'flutter',
    style: CodeStyle(
      indentation: IndentationStyle.spaces,
      naming: NamingConvention.camelCase,
    ),
  ),
);
```

## Рефакторинг

```dart
final refactored = await generator.refactor(
  existingCode,
  RefactoringType.extractMethod,
);
```

## Оптимизация

```dart
final optimized = await generator.optimize(
  code,
  OptimizationTarget.performance,
);
```

## Валидация

```dart
final validation = await validator.validate(generatedCode);
if (!validation.isValid) {
  // Обработка ошибок
  for (final error in validation.errors) {
    print('Error: ${error.message} at line ${error.line}');
  }
}
```


# 🤝 Руководство по вкладу

## Как внести вклад

### Процесс

1. Fork репозитория
2. Создайте feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit изменения (`git commit -m 'Add some AmazingFeature'`)
4. Push в branch (`git push origin feature/AmazingFeature`)
5. Откройте Pull Request

## Стандарты кода

### Flutter/Dart
- Следуйте [Effective Dart](https://dart.dev/guides/language/effective-dart)
- Используйте `dart format` для форматирования
- Используйте `dart analyze` для анализа

### TypeScript/JavaScript
- Следуйте ESLint правилам
- Используйте Prettier для форматирования
- TypeScript для всех новых файлов

### Rust
- Следуйте [Rust Style Guide](https://doc.rust-lang.org/nightly/style-guide/)
- Используйте `cargo fmt` для форматирования
- Используйте `cargo clippy` для линтинга

### Go
- Следуйте [Effective Go](https://go.dev/doc/effective_go)
- Используйте `gofmt` для форматирования
- Используйте `golint` для линтинга

## Commit сообщения

Используйте формат:
```
type(scope): subject

body
```

Типы:
- `feat`: новая функция
- `fix`: исправление бага
- `docs`: документация
- `style`: форматирование
- `refactor`: рефакторинг
- `test`: тесты
- `chore`: рутинные задачи

## Тестирование

- Пишите тесты для нового кода
- Убедитесь, что все тесты проходят
- Поддерживайте покрытие кода > 80%

## Документация

- Обновляйте документацию при изменении кода
- Добавляйте комментарии для сложных функций
- Обновляйте README при необходимости

## Code Review

- Все PR должны быть проверены
- Минимум 1 одобрение для merge
- Исправляйте замечания ревьюеров


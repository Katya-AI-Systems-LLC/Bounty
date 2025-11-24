# Инструкции по сборке Bug Bounty Hunter

## Предварительные требования

### Flutter SDK
```bash
# Установите Flutter SDK
# https://flutter.dev/docs/get-started/install
flutter --version  # Должна быть версия 3.0.0 или выше
```

### Зависимости
- Dart SDK 3.0.0+
- Android Studio / Xcode (для мобильных платформ)
- Visual Studio / Xcode (для десктопных платформ)

## Установка

### 1. Клонирование и переход в директорию
```bash
cd apps/bugbounty
```

### 2. Установка зависимостей
```bash
flutter pub get
```

### 3. Генерация кода (для Retrofit, JSON serialization и т.д.)
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Запуск приложения

### iOS
```bash
flutter run -d ios
# или для симулятора
flutter run -d "iPhone 14 Pro"
```

### Android
```bash
flutter run -d android
# или для конкретного устройства
flutter devices  # посмотреть доступные устройства
flutter run -d <device_id>
```

### Web
```bash
flutter run -d chrome
# или
flutter run -d web-server --web-port=8080
```

### macOS
```bash
flutter run -d macos
```

### Windows
```bash
flutter run -d windows
```

### Linux
```bash
flutter run -d linux
```

## Сборка релизных версий

### iOS
```bash
flutter build ios --release
# Затем откройте Xcode и создайте архив
```

### Android
```bash
flutter build apk --release
# или для App Bundle
flutter build appbundle --release
```

### Web
```bash
flutter build web --release
```

### macOS
```bash
flutter build macos --release
```

### Windows
```bash
flutter build windows --release
```

### Linux
```bash
flutter build linux --release
```

## Настройка API ключей

1. Откройте приложение
2. Перейдите в Settings
3. Добавьте API ключи для:
   - HackerOne
   - Bugcrowd
   - Shodan
   - Других сервисов

## Структура проекта

```
lib/
├── core/              # Основная функциональность
│   ├── config/        # Конфигурация
│   ├── di/           # Dependency Injection
│   ├── providers/    # Глобальные провайдеры
│   ├── routing/      # Навигация
│   ├── theme/        # Тема
│   ├── utils/        # Утилиты
│   └── widgets/      # Общие виджеты
├── features/         # Функциональные модули
│   ├── auth/         # Аутентификация
│   ├── dashboard/    # Dashboard
│   ├── programs/     # Программы
│   ├── reports/      # Отчеты
│   ├── osint/        # OSINT
│   ├── profile/      # Профиль
│   └── settings/     # Настройки
└── main.dart         # Точка входа
```

## Разработка

### Запуск в режиме разработки
```bash
flutter run --debug
```

### Hot Reload
Нажмите `r` в терминале для hot reload
Нажмите `R` для hot restart

### Анализ кода
```bash
flutter analyze
```

### Форматирование
```bash
dart format lib/
```

## Тестирование

### Запуск тестов
```bash
flutter test
```

### Запуск конкретного теста
```bash
flutter test test/features/auth/auth_test.dart
```

## Отладка

### Логи
```bash
flutter logs
```

### DevTools
```bash
flutter pub global activate devtools
flutter pub global run devtools
```

## Проблемы и решения

### Проблема: "No devices found"
**Решение**: Убедитесь, что эмулятор/устройство запущено или используйте `flutter devices`

### Проблема: "Build failed"
**Решение**: 
1. Очистите кеш: `flutter clean`
2. Обновите зависимости: `flutter pub get`
3. Пересоберите: `flutter build <platform>`

### Проблема: "API key not found"
**Решение**: Добавьте API ключи в настройках приложения

## Дополнительные ресурсы

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Riverpod Documentation](https://riverpod.dev)
- [GoRouter Documentation](https://pub.dev/packages/go_router)


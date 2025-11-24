# 📱 iOS Build Guide

## Требования

- macOS 12.0+
- Xcode 14.0+
- CocoaPods
- Flutter 3.16.0+

## Установка зависимостей

```bash
cd platforms/ios
pod install
```

## Сборка

### Debug
```bash
xcodebuild -workspace BugBountyHunter.xcworkspace \
  -scheme BugBountyHunter \
  -configuration Debug \
  -sdk iphonesimulator
```

### Release
```bash
./build.sh
```

## Архивация для App Store

```bash
xcodebuild archive \
  -workspace BugBountyHunter.xcworkspace \
  -scheme BugBountyHunter \
  -configuration Release \
  -archivePath build/BugBountyHunter.xcarchive
```

## Экспорт IPA

```bash
xcodebuild -exportArchive \
  -archivePath build/BugBountyHunter.xcarchive \
  -exportPath build/ipa \
  -exportOptionsPlist ExportOptions.plist
```

## Тестирование

```bash
# Unit tests
xcodebuild test -workspace BugBountyHunter.xcworkspace -scheme BugBountyHunter

# UI tests
xcodebuild test -workspace BugBountyHunter.xcworkspace -scheme BugBountyHunterUITests
```

## Развертывание

### TestFlight
1. Загрузите IPA в App Store Connect
2. Создайте тестовую группу
3. Добавьте тестеров

### App Store
1. Заполните метаданные в App Store Connect
2. Загрузите билд
3. Отправьте на ревью


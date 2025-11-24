# 📱 iOS платформа

## Структура проекта

```
platforms/ios/
├── BugBountyHunter/
│   ├── AppDelegate.swift
│   ├── SceneDelegate.swift
│   ├── Info.plist
│   └── Assets.xcassets/
├── BugBountyHunter.xcodeproj/
├── Podfile
├── Podfile.lock
└── README.md
```

## Требования

- iOS 13.0+
- Xcode 14.0+
- Swift 5.0+
- CocoaPods

## Установка

```bash
cd platforms/ios
pod install
open BugBountyHunter.xcworkspace
```

## Настройка

1. Откройте проект в Xcode
2. Настройте Signing & Capabilities
3. Настройте Bundle Identifier
4. Добавьте необходимые разрешения

## Сборка

```bash
# Debug
xcodebuild -workspace BugBountyHunter.xcworkspace \
  -scheme BugBountyHunter \
  -configuration Debug \
  -sdk iphonesimulator

# Release
xcodebuild -workspace BugBountyHunter.xcworkspace \
  -scheme BugBountyHunter \
  -configuration Release \
  -sdk iphoneos
```

## Развертывание

- App Store Connect
- TestFlight
- Ad Hoc distribution
- Enterprise distribution


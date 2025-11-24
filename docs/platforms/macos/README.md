# 🖥️ macOS платформа

## Структура проекта

```
platforms/macos/
├── BugBountyHunter/
│   ├── AppDelegate.swift
│   ├── MainMenu.xib
│   ├── Info.plist
│   └── Assets.xcassets/
├── BugBountyHunter.xcodeproj/
├── Podfile
└── README.md
```

## Требования

- macOS 11.0+
- Xcode 14.0+
- Swift 5.0+

## Установка

```bash
cd platforms/macos
pod install
open BugBountyHunter.xcworkspace
```

## Сборка

```bash
xcodebuild -workspace BugBountyHunter.xcworkspace \
  -scheme BugBountyHunter \
  -configuration Release
```

## Развертывание

- Mac App Store
- Direct distribution
- DMG package


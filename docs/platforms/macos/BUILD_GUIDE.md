# 🖥️ macOS Build Guide

## Требования

- macOS 12.0+
- Xcode 14.0+
- Flutter 3.16.0+

## Сборка

### Debug
```bash
xcodebuild -workspace BugBountyHunter.xcworkspace \
  -scheme BugBountyHunter \
  -configuration Debug
```

### Release
```bash
./build.sh
```

## Создание DMG

```bash
hdiutil create -volname "Bug Bounty Hunter" \
  -srcfolder build/Release/BugBountyHunter.app \
  -ov -format UDZO \
  build/BugBountyHunter.dmg
```

## Подписание

```bash
codesign --deep --force --verify --verbose \
  --sign "Developer ID Application: Your Name" \
  build/Release/BugBountyHunter.app
```

## Notarization

```bash
xcrun notarytool submit build/BugBountyHunter.dmg \
  --apple-id your@email.com \
  --team-id YOUR_TEAM_ID \
  --password YOUR_APP_SPECIFIC_PASSWORD
```

## Развертывание

### Mac App Store
1. Загрузите в App Store Connect
2. Заполните метаданные
3. Отправьте на ревью

### Direct Distribution
1. Загрузите DMG на сайт
2. Предоставьте ссылку для скачивания


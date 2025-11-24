# 🪟 Windows Build Guide

## Требования

- Windows 10/11
- Visual Studio 2022
- CMake 3.20+
- Flutter 3.16.0+

## Сборка

### Debug
```powershell
cmake -B build -S . -DCMAKE_BUILD_TYPE=Debug
cmake --build build --config Debug
```

### Release
```powershell
.\build.ps1
```

## Создание установщика

### NSIS
```powershell
makensis installer.nsi
```

### WiX
```powershell
candle BugBountyHunter.wxs
light BugBountyHunter.wixobj
```

## Подписание

```powershell
signtool sign /f certificate.pfx /p password /t http://timestamp.digicert.com BugBountyHunter.exe
```

## Развертывание

### Microsoft Store
1. Создайте пакет в Visual Studio
2. Загрузите в Partner Center
3. Заполните метаданные
4. Отправьте на ревью

### Direct Distribution
1. Загрузите установщик на сайт
2. Предоставьте ссылку для скачивания


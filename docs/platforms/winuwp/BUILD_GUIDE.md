# 🪟 Windows UWP Build Guide

## Требования

- Windows 10/11
- Visual Studio 2022
- .NET 6.0+
- Windows SDK 10.0+

## Сборка

```powershell
.\build.ps1
```

## Создание пакета

```powershell
msbuild BugBountyHunter.csproj /t:CreateAppxPackage /p:Configuration=Release
```

## Подписание

```powershell
signtool sign /f certificate.pfx /p password /fd SHA256 /a BugBountyHunter.appx
```

## Развертывание

### Microsoft Store
1. Создайте пакет в Visual Studio
2. Загрузите в Partner Center
3. Заполните метаданные
4. Отправьте на ревью

### Sideloading
1. Включите Developer Mode
2. Установите пакет через PowerShell
3. Запустите приложение


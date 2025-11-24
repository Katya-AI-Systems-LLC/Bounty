# 🪟 Windows UWP платформа

## Структура проекта

```
platforms/winuwp/
├── BugBountyHunter/
│   ├── App.xaml
│   ├── App.xaml.cs
│   ├── MainPage.xaml
│   ├── MainPage.xaml.cs
│   └── Package.appxmanifest
├── BugBountyHunter.csproj
└── README.md
```

## Требования

- Windows 10/11
- Visual Studio 2022
- .NET 6.0+
- Windows SDK 10.0+

## Установка

```bash
cd platforms/winuwp
dotnet restore
```

## Сборка

```bash
# Debug
dotnet build -c Debug

# Release
dotnet build -c Release
```

## Развертывание

- Microsoft Store
- Sideloading
- Enterprise distribution


# 🇷🇺 Aurora OS платформа

## Структура проекта

```
platforms/aurora/
├── BugBountyHunter/
│   ├── main.qml
│   ├── main.cpp
│   └── resources/
├── BugBountyHunter.pro
└── README.md
```

## Требования

- Aurora OS SDK
- Qt 6.0+
- QML
- GCC или Clang

## Установка

```bash
cd platforms/aurora
qmake BugBountyHunter.pro
make
```

## Сборка

```bash
# Debug
qmake CONFIG+=debug
make

# Release
qmake CONFIG+=release
make
```

## Развертывание

- Aurora Store
- Direct distribution
- RPM package


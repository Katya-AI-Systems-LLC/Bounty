# 🪟 Windows платформа

## Структура проекта

```
platforms/windows/
├── BugBountyHunter/
│   ├── main.cpp
│   ├── CMakeLists.txt
│   └── resources/
├── build/
└── README.md
```

## Требования

- Windows 10/11
- Visual Studio 2022
- CMake 3.20+

## Установка

```bash
cd platforms/windows
mkdir build
cd build
cmake ..
cmake --build . --config Release
```

## Сборка

```bash
# Debug
cmake --build . --config Debug

# Release
cmake --build . --config Release
```

## Развертывание

- Microsoft Store
- Direct distribution
- Installer package


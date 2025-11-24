# 🐧 Linux платформа

## Структура проекта

```
platforms/linux/
├── BugBountyHunter/
│   ├── main.cpp
│   ├── CMakeLists.txt
│   └── resources/
├── packaging/
│   ├── debian/
│   ├── rpm/
│   └── appimage/
└── README.md
```

## Требования

- Linux (Ubuntu 20.04+, Fedora 34+, etc.)
- CMake 3.20+
- GTK4+
- GCC 10+ или Clang 12+

## Установка

```bash
cd platforms/linux
mkdir build
cd build
cmake ..
make
```

## Сборка пакетов

```bash
# DEB
./packaging/build-deb.sh

# RPM
./packaging/build-rpm.sh

# AppImage
./packaging/build-appimage.sh
```

## Развертывание

- DEB packages (Debian/Ubuntu)
- RPM packages (Fedora/RHEL)
- AppImage (Universal)
- Snap package
- Flatpak package


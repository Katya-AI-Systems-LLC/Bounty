# 🐧 Linux Build Guide

## Требования

- Ubuntu 20.04+ / Fedora 34+ / Debian 11+
- CMake 3.20+
- GCC 10+ или Clang 12+
- GTK4+
- Flutter 3.16.0+

## Установка зависимостей

### Ubuntu/Debian
```bash
sudo apt-get update
sudo apt-get install -y cmake g++ libgtk-4-dev libglib2.0-dev
```

### Fedora
```bash
sudo dnf install -y cmake gcc-c++ gtk4-devel glib2-devel
```

## Сборка

```bash
./build.sh
```

## Создание пакетов

### DEB
```bash
./packaging/build-deb.sh
```

### RPM
```bash
./packaging/build-rpm.sh
```

### AppImage
```bash
./packaging/build-appimage.sh
```

### Snap
```bash
snapcraft
```

### Flatpak
```bash
flatpak-builder build-dir com.bugbountyhunter.app.json
```

## Развертывание

### DEB Repository
1. Создайте репозиторий
2. Загрузите DEB пакеты
3. Обновите метаданные

### RPM Repository
1. Создайте репозиторий
2. Загрузите RPM пакеты
3. Обновите метаданные

### AppImage
1. Загрузите на сайт
2. Предоставьте ссылку для скачивания


# 🇷🇺 Aurora OS Build Guide

## Требования

- Aurora OS SDK
- Qt 6.0+
- QML
- GCC или Clang

## Сборка

```bash
./build.sh
```

## Создание RPM пакета

```bash
rpmbuild -ba BugBountyHunter.spec
```

## Развертывание

### Aurora Store
1. Создайте аккаунт разработчика
2. Загрузите RPM пакет
3. Заполните метаданные
4. Отправьте на ревью

### Direct Distribution
1. Загрузите RPM на сайт
2. Предоставьте ссылку для скачивания


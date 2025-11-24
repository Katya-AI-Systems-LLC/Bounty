# 🔌 REST API

## Описание

REST API сервер для Bug Bounty Hunter. Построен на Express.js с TypeScript.

## Возможности

- ✅ Programs management
- ✅ Reports management
- ✅ OSINT search
- ✅ Authentication (JWT)
- ✅ Error handling
- ✅ CORS support
- ✅ Security headers

## Установка

```bash
cd api/rest
npm install
npm run build
```

## Запуск

### Development
```bash
npm run dev
```

### Production
```bash
npm start
```

## Endpoints

### Programs
- `GET /api/programs` - Список программ
- `GET /api/programs/:id` - Детали программы
- `POST /api/programs` - Создать программу

### Reports
- `GET /api/reports` - Список отчетов
- `GET /api/reports/:id` - Детали отчета
- `POST /api/reports` - Создать отчет
- `PUT /api/reports/:id` - Обновить отчет

### OSINT
- `POST /api/osint/search` - OSINT поиск
- `GET /api/osint/results/:id` - Результаты поиска

### Auth
- `POST /api/auth/login` - Вход
- `POST /api/auth/register` - Регистрация
- `POST /api/auth/refresh` - Обновить токен

## Конфигурация

Настройте переменные окружения:
- `PORT` - Порт сервера (по умолчанию 3000)
- `JWT_SECRET` - Секрет для JWT
- `DATABASE_URL` - URL базы данных

## Тестирование

```bash
npm test
```


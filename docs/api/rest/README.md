# 🔌 REST API

## Описание

REST API для Bug Bounty Hunter.

## Структура

```
api/rest/
├── server/
│   ├── app.js
│   ├── routes/
│   ├── controllers/
│   ├── models/
│   └── middleware/
├── client/
│   └── dart/
└── README.md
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

## Аутентификация

JWT токены для аутентификации.

## Документация

Swagger/OpenAPI документация доступна по адресу `/api/docs`.


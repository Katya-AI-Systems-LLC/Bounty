# 🔌 GraphQL API

## Описание

GraphQL API для Bug Bounty Hunter. Поддерживает queries, mutations и subscriptions.

## Возможности

- ✅ Programs queries
- ✅ Reports queries
- ✅ OSINT queries
- ✅ Mutations для создания/обновления
- ✅ Subscriptions для real-time обновлений
- ✅ Type safety
- ✅ Error handling

## Установка

```bash
cd api/graphql
npm install
```

## Запуск

```bash
npm start
```

## Schema

См. `schema.graphql` для полной схемы.

## Примеры запросов

### Query
```graphql
query {
  programs {
    id
    name
    platform
    reports {
      title
      severity
    }
  }
}
```

### Mutation
```graphql
mutation {
  createReport(input: {
    title: "SQL Injection"
    description: "Found SQL injection vulnerability"
    severity: HIGH
    programId: "123"
  }) {
    id
    title
    severity
  }
}
```

### Subscription
```graphql
subscription {
  reportUpdated {
    id
    title
    status
  }
}
```

## Конфигурация

Настройте переменные окружения:
- `PORT` - Порт сервера
- `DATABASE_URL` - URL базы данных

## Тестирование

```bash
npm test
```


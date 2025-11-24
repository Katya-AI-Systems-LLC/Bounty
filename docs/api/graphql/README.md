# 🔌 GraphQL API

## Описание

GraphQL API для Bug Bounty Hunter.

## Структура

```
api/graphql/
├── schema/
│   ├── schema.graphql
│   └── types/
├── resolvers/
│   └── resolvers.dart
├── subscriptions/
│   └── subscriptions.dart
└── README.md
```

## Schema

```graphql
type Program {
  id: ID!
  name: String!
  platform: Platform!
  reports: [Report!]!
}

type Report {
  id: ID!
  title: String!
  severity: Severity!
  status: Status!
}

type Query {
  programs: [Program!]!
  program(id: ID!): Program
  reports: [Report!]!
  report(id: ID!): Report
}

type Mutation {
  createReport(input: ReportInput!): Report!
  updateReport(id: ID!, input: ReportInput!): Report!
}

type Subscription {
  reportUpdated: Report!
}
```

## Использование

```dart
final query = '''
  query {
    programs {
      id
      name
      reports {
        title
        severity
      }
    }
  }
''';
```


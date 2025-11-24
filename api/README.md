# API Architecture

## Overview
RESTful and GraphQL APIs for Quantum Mesh Network.

## Endpoints

### REST API
- `GET /api/v1/mesh/status` - Get mesh status
- `GET /api/v1/nodes` - List all nodes
- `POST /api/v1/nodes` - Register new node
- `GET /api/v1/nodes/:id` - Get node details
- `POST /api/v1/messages` - Send message
- `GET /api/v1/messages/:id` - Get message status

### GraphQL API
```graphql
type Query {
  mesh: Mesh!
  nodes: [Node!]!
  node(id: ID!): Node
}

type Mutation {
  sendMessage(input: MessageInput!): Message!
  registerNode(input: NodeInput!): Node!
}
```

## Authentication
- JWT tokens
- OAuth2
- API keys

## Rate Limiting
- 1000 requests/hour per API key
- 100 requests/minute per IP

## Documentation
- OpenAPI/Swagger spec
- GraphQL schema
- Postman collection


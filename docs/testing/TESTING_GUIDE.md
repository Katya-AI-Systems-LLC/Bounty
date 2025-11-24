# 🧪 Руководство по тестированию

## Unit Tests

### Flutter
```bash
cd apps/bugbounty
flutter test
```

### TypeScript/JavaScript
```bash
cd ai/mcp
npm test

cd blockchain/bridges/ethereum
npm test
```

### Rust
```bash
cd blockchain/bridges/polkadot
cargo test
```

### Go
```bash
cd blockchain/bridges/cosmos
go test ./...
```

## Integration Tests

### Blockchain Bridges
```bash
# Polkadot
cd blockchain/bridges/polkadot
cargo test --test integration_test

# Ethereum
cd blockchain/bridges/ethereum
npm test -- integration.test.ts

# Cosmos
cd blockchain/bridges/cosmos
go test ./tests/...
```

### AI Integrations
```bash
# MCP
cd ai/mcp
npm test -- integration.test.ts

# GPT
cd ai/gpt
npm test -- integration.test.ts

# GEN AI
cd ai/gen-ai
npm test -- integration.test.ts

# CODE + VIBE
cd ai/code-vibe
npm test -- integration.test.ts
```

### API
```bash
# REST API
cd api/rest
npm test -- integration.test.ts

# GraphQL API
cd api/graphql
npm test -- integration.test.ts
```

## E2E Tests

### Flutter
```bash
cd apps/bugbounty
flutter test integration_test
```

## Coverage

### Flutter
```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

### TypeScript
```bash
npm test -- --coverage
```

### Rust
```bash
cargo test -- --test-threads=1 --nocapture
cargo tarpaulin --out Html
```

## Performance Tests

### Load Testing
```bash
# Using k6
k6 run load-test.js
```

### Stress Testing
```bash
# Using Apache Bench
ab -n 1000 -c 10 http://localhost:3000/api/programs
```


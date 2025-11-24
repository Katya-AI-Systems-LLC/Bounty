#!/bin/bash

# Генерация всей документации проекта

echo "🚀 Генерация документации..."

# Создание структуры документации
mkdir -p docs/{blockchain,ai,gen-ai,backlog,api,platforms,git-systems}

# Генерация README для каждого раздела
echo "# 📚 Документация проекта" > docs/README.md

# Генерация документации по блокчейнам
echo "# ⛓️ Блокчейн интеграции" > docs/blockchain/README.md
echo "- [Polkadot](./polkadot/README.md)" >> docs/blockchain/README.md
echo "- [Ethereum](./ethereum/README.md)" >> docs/blockchain/README.md
echo "- [Cosmos](./cosmos/README.md)" >> docs/blockchain/README.md
echo "- [Solana](./ADDITIONAL_BLOCKCHAINS.md#solana)" >> docs/blockchain/README.md
echo "- [Avalanche](./ADDITIONAL_BLOCKCHAINS.md#avalanche)" >> docs/blockchain/README.md
echo "- [Cardano](./ADDITIONAL_BLOCKCHAINS.md#cardano)" >> docs/blockchain/README.md

# Генерация документации по AI
echo "# 🤖 AI интеграции" > docs/ai/README.md
echo "- [MCP](./MCP/README.md)" >> docs/ai/README.md
echo "- [GPT](./GPT/README.md)" >> docs/ai/README.md
echo "- [MCP Server](./MCP_SERVER_GUIDE.md)" >> docs/ai/README.md
echo "- [GPT Streaming](./GPT_STREAMING_GUIDE.md)" >> docs/ai/README.md

# Генерация документации по Gen AI
echo "# 🚀 Gen AI Engine" > docs/gen-ai/README.md
echo "- [Gen AI Guide](./GEN_AI_GUIDE.md)" >> docs/gen-ai/README.md
echo "- [Multimodal Guide](./MULTIMODAL_GUIDE.md)" >> docs/gen-ai/README.md

# Генерация документации по бэклогу
echo "# 📋 Backlog система" > docs/backlog/README.md
echo "- [Kanban Guide](./KANBAN_GUIDE.md)" >> docs/backlog/README.md
echo "- [Sprint Guide](./SPRINT_GUIDE.md)" >> docs/backlog/README.md

# Генерация документации по API
echo "# 🔌 API" > docs/api/README.md
echo "- [REST API](./rest/README.md)" >> docs/api/README.md
echo "- [GraphQL API](./graphql/README.md)" >> docs/api/README.md

echo "✅ Документация сгенерирована!"


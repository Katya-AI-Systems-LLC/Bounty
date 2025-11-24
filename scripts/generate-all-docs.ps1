# Генерация всей документации проекта

Write-Host "🚀 Генерация документации..." -ForegroundColor Green

# Создание структуры документации
$dirs = @(
    "docs/blockchain",
    "docs/ai",
    "docs/gen-ai",
    "docs/backlog",
    "docs/api",
    "docs/platforms",
    "docs/git-systems"
)

foreach ($dir in $dirs) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
}

# Генерация README для каждого раздела
"# 📚 Документация проекта" | Out-File -FilePath "docs/README.md" -Encoding UTF8

# Генерация документации по блокчейнам
"# ⛓️ Блокчейн интеграции" | Out-File -FilePath "docs/blockchain/README.md" -Encoding UTF8
"- [Polkadot](./polkadot/README.md)" | Add-Content -Path "docs/blockchain/README.md" -Encoding UTF8
"- [Ethereum](./ethereum/README.md)" | Add-Content -Path "docs/blockchain/README.md" -Encoding UTF8
"- [Cosmos](./cosmos/README.md)" | Add-Content -Path "docs/blockchain/README.md" -Encoding UTF8
"- [Solana](./ADDITIONAL_BLOCKCHAINS.md#solana)" | Add-Content -Path "docs/blockchain/README.md" -Encoding UTF8
"- [Avalanche](./ADDITIONAL_BLOCKCHAINS.md#avalanche)" | Add-Content -Path "docs/blockchain/README.md" -Encoding UTF8
"- [Cardano](./ADDITIONAL_BLOCKCHAINS.md#cardano)" | Add-Content -Path "docs/blockchain/README.md" -Encoding UTF8

# Генерация документации по AI
"# 🤖 AI интеграции" | Out-File -FilePath "docs/ai/README.md" -Encoding UTF8
"- [MCP](./MCP/README.md)" | Add-Content -Path "docs/ai/README.md" -Encoding UTF8
"- [GPT](./GPT/README.md)" | Add-Content -Path "docs/ai/README.md" -Encoding UTF8
"- [MCP Server](./MCP_SERVER_GUIDE.md)" | Add-Content -Path "docs/ai/README.md" -Encoding UTF8
"- [GPT Streaming](./GPT_STREAMING_GUIDE.md)" | Add-Content -Path "docs/ai/README.md" -Encoding UTF8

# Генерация документации по Gen AI
"# 🚀 Gen AI Engine" | Out-File -FilePath "docs/gen-ai/README.md" -Encoding UTF8
"- [Gen AI Guide](./GEN_AI_GUIDE.md)" | Add-Content -Path "docs/gen-ai/README.md" -Encoding UTF8
"- [Multimodal Guide](./MULTIMODAL_GUIDE.md)" | Add-Content -Path "docs/gen-ai/README.md" -Encoding UTF8

# Генерация документации по бэклогу
"# 📋 Backlog система" | Out-File -FilePath "docs/backlog/README.md" -Encoding UTF8
"- [Kanban Guide](./KANBAN_GUIDE.md)" | Add-Content -Path "docs/backlog/README.md" -Encoding UTF8
"- [Sprint Guide](./SPRINT_GUIDE.md)" | Add-Content -Path "docs/backlog/README.md" -Encoding UTF8

# Генерация документации по API
"# 🔌 API" | Out-File -FilePath "docs/api/README.md" -Encoding UTF8
"- [REST API](./rest/README.md)" | Add-Content -Path "docs/api/README.md" -Encoding UTF8
"- [GraphQL API](./graphql/README.md)" | Add-Content -Path "docs/api/README.md" -Encoding UTF8

Write-Host "✅ Документация сгенерирована!" -ForegroundColor Green


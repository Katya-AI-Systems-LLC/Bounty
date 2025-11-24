# ⛓️ Cosmos Bridge

## Описание

Мост для интеграции с блокчейном Cosmos. Поддерживает IBC (Inter-Blockchain Communication) протокол для межсетевого взаимодействия.

## Возможности

- ✅ Подключение к Cosmos сети
- ✅ Отправка транзакций
- ✅ Получение баланса
- ✅ IBC протокол
- ✅ Cosmos SDK интеграция
- ✅ Staking операции
- ✅ Governance участие
- ✅ Cross-chain transfers

## Установка

```bash
cd blockchain/bridges/cosmos
go mod download
go build
```

## Использование

```go
package main

import (
    "context"
    "github.com/bugbounty-hunter/cosmos-bridge"
)

func main() {
    bridge, err := cosmos.NewCosmosBridge("https://rpc.cosmos.network:443")
    if err != nil {
        panic(err)
    }

    ctx := context.Background()
    err = bridge.Connect(ctx)
    if err != nil {
        panic(err)
    }

    // Отправить транзакцию
    txHash, err := bridge.Transfer(ctx, "cosmos1...", sdk.NewCoins(sdk.NewCoin("uatom", sdk.NewInt(1000000))))
    if err != nil {
        panic(err)
    }

    // Получить баланс
    balance, err := bridge.GetBalance(ctx, "cosmos1...")
    if err != nil {
        panic(err)
    }

    // IBC transfer
    ibcHash, err := bridge.IBCTransfer(ctx, "cosmos1...", sdk.NewCoins(sdk.NewCoin("uatom", sdk.NewInt(1000000))), "osmosis")
    if err != nil {
        panic(err)
    }
}
```

## Конфигурация

Настройте RPC endpoint в `main.go`.

## Тестирование

```bash
go test ./...
```

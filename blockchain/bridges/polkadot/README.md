# ⛓️ Polkadot Bridge

## Описание

Мост для интеграции с блокчейном Polkadot. Поддерживает XCM (Cross-Consensus Message) протокол для межсетевого взаимодействия.

## Возможности

- ✅ Подключение к Polkadot сети
- ✅ Отправка транзакций
- ✅ Получение баланса
- ✅ XCM поддержка
- ✅ Парачейны интеграция
- ✅ Staking операции
- ✅ Governance участие

## Установка

```bash
cd blockchain/bridges/polkadot
cargo build --release
```

## Использование

```rust
use polkadot_bridge::PolkadotBridge;

let mut bridge = PolkadotBridge::new("wss://rpc.polkadot.io")?;
bridge.connect().await?;

// Отправить транзакцию
let tx_hash = bridge.transfer("5GrwvaEF5zXb26Fz9rcQpDWS57CtERHpNehXCPcNoHGKutQY", 1000000000000).await?;

// Получить баланс
let balance = bridge.get_balance("5GrwvaEF5zXb26Fz9rcQpDWS57CtERHpNehXCPcNoHGKutQY").await?;
```

## Конфигурация

Настройте RPC endpoint в `src/lib.rs`:

```rust
let bridge = PolkadotBridge::new("wss://your-rpc-endpoint")?;
```

## Тестирование

```bash
cargo test
```

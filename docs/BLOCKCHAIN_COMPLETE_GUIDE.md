# ⛓️ Complete Blockchain Guide

## Описание

Полное руководство по использованию всех блокчейн мостов в Bug Bounty Hunter.

## Поддерживаемые блокчейны

### Layer 1
- **Ethereum** - Полная поддержка
- **Polkadot** - Полная поддержка
- **Cosmos** - Полная поддержка
- **Solana** - Полная поддержка
- **Avalanche** - Полная поддержка
- **Fantom** - Полная поддержка

### Layer 2
- **Polygon** - Поддержка через Ethereum bridge
- **Arbitrum** - Поддержка через Ethereum bridge
- **Optimism** - Поддержка через Ethereum bridge

## Использование

### Инициализация

```dart
final blockchainService = ref.watch(blockchainServiceProvider);
await blockchainService.initialize();
```

### Подключение к блокчейну

```dart
await blockchainService.connectChain(BlockchainType.ethereum);
await blockchainService.connectChain(BlockchainType.solana);
```

### Отправка транзакции

```dart
final txHash = await blockchainService.sendTransaction(
  BlockchainType.ethereum,
  '0x...',
  '1.0',
);
```

## Интеграция

Все блокчейн мосты интегрированы через единый `BlockchainService`, который предоставляет унифицированный интерфейс для работы с различными блокчейнами.


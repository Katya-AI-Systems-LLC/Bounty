# ⛓️ Все блокчейн мосты

## Поддерживаемые блокчейны

### Layer 1
- **Ethereum** - Полная поддержка
- **Polkadot** - Полная поддержка
- **Cosmos** - Полная поддержка
- **Solana** - Полная поддержка (НОВОЕ)
- **Avalanche** - Полная поддержка (НОВОЕ)
- **Fantom** - Полная поддержка (НОВОЕ)

### Layer 2
- **Polygon** - Поддержка через Ethereum bridge
- **Arbitrum** - Поддержка через Ethereum bridge
- **Optimism** - Поддержка через Ethereum bridge

## Использование

### Ethereum
```dart
final bridge = EthereumBridge('https://mainnet.infura.io/v3/KEY');
await bridge.connect();
```

### Polkadot
```dart
final bridge = PolkadotBridge('wss://rpc.polkadot.io');
await bridge.connect();
```

### Cosmos
```dart
final bridge = CosmosBridge('https://rpc.cosmos.network');
await bridge.connect();
```

### Solana
```typescript
const bridge = new SolanaBridge('https://api.mainnet-beta.solana.com');
await bridge.connect();
```

### Avalanche
```typescript
const bridge = new AvalancheBridge('https://api.avax.network');
await bridge.connect();
```

### Fantom
```typescript
const bridge = new FantomBridge('https://rpc.ftm.tools');
await bridge.connect();
```


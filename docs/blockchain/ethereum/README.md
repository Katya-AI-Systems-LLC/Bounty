# ⛓️ Ethereum Bridge

## Описание

Мост для интеграции с блокчейном Ethereum.

## Структура

```
blockchain/ethereum/
├── bridge/
│   ├── contracts.sol
│   └── ethers.js
├── sdk/
│   └── dart/
└── README.md
```

## Возможности

- Smart contracts взаимодействие
- ERC-20 токены
- NFT поддержка
- DeFi интеграция
- Gas optimization

## Использование

```dart
import 'package:bugbounty_hunter/blockchain/ethereum/ethereum_bridge.dart';

final bridge = EthereumBridge();
await bridge.connect();
await bridge.sendTransaction(to, amount);
```


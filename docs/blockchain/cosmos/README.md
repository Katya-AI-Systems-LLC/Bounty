# ⛓️ Cosmos Bridge

## Описание

Мост для интеграции с блокчейном Cosmos.

## Структура

```
blockchain/cosmos/
├── bridge/
│   ├── ibc/
│   └── sdk/
├── sdk/
│   └── dart/
└── README.md
```

## Возможности

- IBC (Inter-Blockchain Communication) протокол
- Cosmos SDK интеграция
- Staking операции
- Governance участие
- Cross-chain transfers

## Использование

```dart
import 'package:bugbounty_hunter/blockchain/cosmos/cosmos_bridge.dart';

final bridge = CosmosBridge();
await bridge.connect();
await bridge.ibcTransfer(amount, recipient, chain);
```


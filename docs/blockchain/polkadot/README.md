# ⛓️ Polkadot Bridge

## Описание

Мост для интеграции с блокчейном Polkadot.

## Структура

```
blockchain/polkadot/
├── bridge/
│   ├── substrate.rs
│   ├── xcm.rs
│   └── pallets/
├── contracts/
│   └── smart_contracts/
├── sdk/
│   └── dart/
└── README.md
```

## Возможности

- XCM (Cross-Consensus Message) поддержка
- Парачейны интеграция
- Staking операции
- Governance участие
- Cross-chain transfers

## Использование

```dart
import 'package:bugbounty_hunter/blockchain/polkadot/polkadot_bridge.dart';

final bridge = PolkadotBridge();
await bridge.connect();
await bridge.transfer(amount, recipient);
```


# ⛓️ Avalanche Bridge

## Описание

Мост для интеграции с блокчейном Avalanche.

## Возможности

- ✅ Подключение к Avalanche сети
- ✅ X-Chain операции
- ✅ C-Chain операции
- ✅ Smart contracts
- ✅ Cross-chain transfers

## Установка

```bash
cd blockchain/bridges/avalanche
npm install
npm run build
```

## Использование

```typescript
import { AvalancheBridge } from './src';

const bridge = new AvalancheBridge('https://api.avax.network');
await bridge.connect();

// Отправить транзакцию
const txHash = await bridge.transfer('address...', '1.0');

// Получить баланс
const balance = await bridge.getBalance('address...');
```


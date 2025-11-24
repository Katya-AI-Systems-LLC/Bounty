# ⛓️ Fantom Bridge

## Описание

Мост для интеграции с блокчейном Fantom.

## Возможности

- ✅ Подключение к Fantom сети
- ✅ Отправка транзакций
- ✅ Получение баланса
- ✅ Smart contracts
- ✅ DeFi интеграция

## Установка

```bash
cd blockchain/bridges/fantom
npm install
npm run build
```

## Использование

```typescript
import { FantomBridge } from './src';

const bridge = new FantomBridge('https://rpc.ftm.tools');
await bridge.connect(privateKey);

// Отправить транзакцию
const txHash = await bridge.transfer('address...', '1.0');

// Получить баланс
const balance = await bridge.getBalance('address...');
```


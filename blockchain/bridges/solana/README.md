# ⛓️ Solana Bridge

## Описание

Мост для интеграции с блокчейном Solana.

## Возможности

- ✅ Подключение к Solana сети
- ✅ Отправка транзакций
- ✅ Получение баланса
- ✅ Вызов программ
- ✅ SPL токены
- ✅ NFT поддержка

## Установка

```bash
cd blockchain/bridges/solana
npm install
npm run build
```

## Использование

```typescript
import { SolanaBridge } from './src';

const bridge = new SolanaBridge('https://api.mainnet-beta.solana.com');
await bridge.connect(privateKey);

// Отправить транзакцию
const txHash = await bridge.transfer('address...', 1.0);

// Получить баланс
const balance = await bridge.getBalance('address...');
```


# ⛓️ Ethereum Bridge

## Описание

Мост для интеграции с блокчейном Ethereum. Поддерживает Smart Contracts, ERC-20 токены, NFT и DeFi интеграцию.

## Возможности

- ✅ Подключение к Ethereum сети
- ✅ Отправка транзакций
- ✅ Получение баланса
- ✅ Smart Contracts взаимодействие
- ✅ ERC-20 токены
- ✅ NFT поддержка
- ✅ DeFi интеграция
- ✅ Gas optimization

## Установка

```bash
cd blockchain/bridges/ethereum
npm install
npm run build
```

## Использование

```typescript
import { EthereumBridge } from './src';

const bridge = new EthereumBridge('https://mainnet.infura.io/v3/YOUR_KEY');
await bridge.connect('YOUR_PRIVATE_KEY');

// Отправить транзакцию
const txHash = await bridge.transfer('0x...', '1.0');

// Получить баланс
const balance = await bridge.getBalance('0x...');

// Вызвать smart contract
const result = await bridge.callContract(
  '0x...',
  abi,
  'methodName',
  [param1, param2]
);
```

## Конфигурация

Настройте RPC endpoint и private key в коде или через переменные окружения.

## Тестирование

```bash
npm test
```

# ⛓️ Дополнительные блокчейн мосты

## Solana

### Описание
Мост для интеграции с блокчейном Solana.

### Использование
```typescript
import { SolanaBridge } from './src';

const bridge = new SolanaBridge('https://api.mainnet-beta.solana.com');
await bridge.connect(privateKey);

const txHash = await bridge.transfer('address', 1.0);
const balance = await bridge.getBalance('address');
```

## Avalanche

### Описание
Мост для интеграции с блокчейном Avalanche.

### Использование
```typescript
import { AvalancheBridge } from './src';

const bridge = new AvalancheBridge('api.avax.network', 443);
await bridge.connect(privateKey);

const txHash = await bridge.transfer('address', '1.0');
const balance = await bridge.getBalance('address');
```

## Cardano

### Описание
Мост для интеграции с блокчейном Cardano.

### Использование
```typescript
import { CardanoBridge } from './src';

const bridge = new CardanoBridge('https://api.cardano.org', 'mainnet');
await bridge.connect();

const txHash = await bridge.transfer('address', '1.0');
const balance = await bridge.getBalance('address');
const nftId = await bridge.createNFT('Name', 'Description', 'image.png');
```


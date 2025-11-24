# 🎨 CODE + VIBE Bridge

## Описание

Мост для передачи CODE + VIBE между системами. Поддерживает синхронную и асинхронную передачу данных.

## Возможности

- ✅ CODE transmission
- ✅ VIBE transmission
- ✅ Synchronized transmission
- ✅ Protocol implementation
- ✅ Network optimization
- ✅ Error handling
- ✅ Retry mechanism

## Установка

```bash
cd ai/code-vibe
npm install
npm run build
```

## Использование

```typescript
import { CodeVibeBridge } from './src';

const bridge = new CodeVibeBridge('https://api.codevibe.com', 'YOUR_API_KEY');

// Передать CODE
const codeTxId = await bridge.transmitCode({
  content: 'function test() { return true; }',
  language: 'javascript',
  metadata: { version: '1.0.0' }
});

// Передать VIBE
const vibeTxId = await bridge.transmitVibe({
  data: { emotion: 'excited', energy: 0.9 },
  encoding: 'json',
  metadata: { timestamp: Date.now() }
});

// Передать CODE + VIBE синхронно
const packetTxId = await bridge.transmitCodeVibe({
  code: {
    content: 'function test() { return true; }',
    language: 'javascript'
  },
  vibe: {
    data: { emotion: 'excited' },
    encoding: 'json'
  },
  timestamp: Date.now()
});

// Получить CODE
const code = await bridge.receiveCode(codeTxId);

// Получить VIBE
const vibe = await bridge.receiveVibe(vibeTxId);
```

## Конфигурация

Настройте endpoint и API key в конструкторе.

## Тестирование

```bash
npm test
```


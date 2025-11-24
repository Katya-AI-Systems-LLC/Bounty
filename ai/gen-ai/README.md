# 🤖 Generative AI Client

## Описание

Клиент для работы с генеративными AI моделями. Поддерживает генерацию кода, текста и изображений.

## Возможности

- ✅ Code generation
- ✅ Text generation
- ✅ Image generation
- ✅ Multi-modal generation
- ✅ Custom prompts
- ✅ Context-aware generation

## Установка

```bash
cd ai/gen-ai
npm install
npm run build
```

## Использование

```typescript
import { GenAIClient } from './src';

const client = new GenAIClient('YOUR_API_KEY', 'https://api.genai.ai/v1');

// Генерация кода
const code = await client.generateCode({
  prompt: 'Create a function to validate email addresses',
  language: 'typescript',
  context: 'Flutter application'
});

// Генерация текста
const text = await client.generateText('Write a bug bounty report template', 2000);

// Генерация изображения
const imageUrl = await client.generateImage('A bug bounty hunter working on a laptop');
```

## Конфигурация

Настройте API key и base URL в конструкторе.

## Тестирование

```bash
npm test
```

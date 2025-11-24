# 🤖 GPT Client

## Описание

Клиент для работы с GPT моделями (OpenAI, Anthropic). Поддерживает анализ отчетов, улучшение текста и генерацию контента.

## Возможности

- ✅ GPT-4, GPT-3.5 поддержка
- ✅ Claude поддержка
- ✅ Local models
- ✅ Fine-tuning
- ✅ Custom prompts
- ✅ Анализ отчетов
- ✅ Улучшение текста

## Установка

```bash
cd ai/gpt
npm install
npm run build
```

## Использование

```typescript
import { GPTClient } from './src';

const client = new GPTClient('YOUR_API_KEY', 'openai');

// Обычный чат
const response = await client.chat([
  { role: 'user', content: 'Analyze this vulnerability...' }
], 'gpt-4');

// Анализ отчета
const analysis = await client.analyzeReport('Bug bounty report text...');

// Улучшение отчета
const improved = await client.improveReport('Bug bounty report text...');
```

## Конфигурация

Настройте API key и provider (openai/anthropic) в конструкторе.

## Тестирование

```bash
npm test
```

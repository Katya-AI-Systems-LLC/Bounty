/**
 * GPT Client для Bug Bounty Hunter
 *
 * Этот модуль предоставляет интеграцию с GPT моделями (OpenAI, Anthropic)
 */

export interface GPTMessage {
  role: 'user' | 'assistant' | 'system';
  content: string;
}

export interface GPTResponse {
  content: string;
  model: string;
  usage?: {
    prompt_tokens: number;
    completion_tokens: number;
    total_tokens: number;
  };
}

export class GPTClient {
  private apiKey: string;
  private baseURL: string;
  private provider: 'openai' | 'anthropic';

  constructor(
    apiKey: string,
    provider: 'openai' | 'anthropic' = 'openai'
  ) {
    this.apiKey = apiKey;
    this.provider = provider;
    this.baseURL = provider === 'openai'
      ? 'https://api.openai.com/v1'
      : 'https://api.anthropic.com/v1';
  }

  /**
   * Отправить сообщение
   */
  async chat(
    messages: GPTMessage[],
    model?: string
  ): Promise<GPTResponse> {
    const defaultModel = this.provider === 'openai'
      ? 'gpt-4'
      : 'claude-3-opus-20240229';

    const response = await fetch(`${this.baseURL}/chat/completions`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${this.apiKey}`,
      },
      body: JSON.stringify({
        model: model || defaultModel,
        messages,
      }),
    });

    const data = await response.json();

    return {
      content: data.choices[0].message.content,
      model: data.model,
      usage: data.usage,
    };
  }

  /**
   * Анализ отчета
   */
  async analyzeReport(report: string): Promise<string> {
    const messages: GPTMessage[] = [
      {
        role: 'system',
        content: 'You are a bug bounty expert. Analyze vulnerability reports and provide insights.',
      },
      {
        role: 'user',
        content: `Analyze this bug bounty report:\n\n${report}`,
      },
    ];

    const response = await this.chat(messages);
    return response.content;
  }

  /**
   * Улучшение отчета
   */
  async improveReport(report: string): Promise<string> {
    const messages: GPTMessage[] = [
      {
        role: 'system',
        content: 'You are a technical writer. Improve bug bounty reports to be more clear and professional.',
      },
      {
        role: 'user',
        content: `Improve this bug bounty report:\n\n${report}`,
      },
    ];

    const response = await this.chat(messages);
    return response.content;
  }
}


/**
 * MCP (Model Context Protocol) Client для Bug Bounty Hunter
 *
 * Этот модуль предоставляет интеграцию с MCP для работы с AI моделями
 */

export interface MCPMessage {
  role: 'user' | 'assistant' | 'system';
  content: string;
}

export interface MCPResponse {
  content: string;
  model: string;
  usage?: {
    prompt_tokens: number;
    completion_tokens: number;
    total_tokens: number;
  };
}

export class MCPClient {
  private apiKey: string;
  private baseURL: string;
  private context: MCPMessage[] = [];

  constructor(apiKey: string, baseURL: string = 'https://api.mcp.ai/v1') {
    this.apiKey = apiKey;
    this.baseURL = baseURL;
  }

  /**
   * Подключиться к MCP серверу
   */
  async connect(): Promise<void> {
    // Подключение к MCP серверу
  }

  /**
   * Отправить сообщение
   */
  async sendMessage(message: string, model?: string): Promise<MCPResponse> {
    this.context.push({ role: 'user', content: message });

    const response = await fetch(`${this.baseURL}/chat/completions`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${this.apiKey}`,
      },
      body: JSON.stringify({
        model: model || 'mcp-default',
        messages: this.context,
      }),
    });

    const data = await response.json();
    const assistantMessage: MCPMessage = {
      role: 'assistant',
      content: data.choices[0].message.content,
    };
    this.context.push(assistantMessage);

    return {
      content: assistantMessage.content,
      model: data.model,
      usage: data.usage,
    };
  }

  /**
   * Очистить контекст
   */
  clearContext(): void {
    this.context = [];
  }

  /**
   * Получить контекст
   */
  getContext(): MCPMessage[] {
    return this.context;
  }
}


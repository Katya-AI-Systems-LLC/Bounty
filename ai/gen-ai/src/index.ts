/**
 * Generative AI Client для Bug Bounty Hunter
 *
 * Этот модуль предоставляет интеграцию с генеративными AI моделями
 */

export interface CodeGenerationRequest {
  prompt: string;
  language?: string;
  context?: string;
}

export interface CodeGenerationResponse {
  code: string;
  explanation?: string;
}

export class GenAIClient {
  private apiKey: string;
  private baseURL: string;

  constructor(apiKey: string, baseURL: string = 'https://api.genai.ai/v1') {
    this.apiKey = apiKey;
    this.baseURL = baseURL;
  }

  /**
   * Генерация кода
   */
  async generateCode(request: CodeGenerationRequest): Promise<CodeGenerationResponse> {
    const response = await fetch(`${this.baseURL}/generate/code`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${this.apiKey}`,
      },
      body: JSON.stringify(request),
    });

    const data = await response.json();
    return {
      code: data.code,
      explanation: data.explanation,
    };
  }

  /**
   * Генерация текста
   */
  async generateText(prompt: string, maxLength?: number): Promise<string> {
    const response = await fetch(`${this.baseURL}/generate/text`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${this.apiKey}`,
      },
      body: JSON.stringify({
        prompt,
        max_length: maxLength || 1000,
      }),
    });

    const data = await response.json();
    return data.text;
  }

  /**
   * Генерация изображения
   */
  async generateImage(prompt: string): Promise<string> {
    const response = await fetch(`${this.baseURL}/generate/image`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${this.apiKey}`,
      },
      body: JSON.stringify({ prompt }),
    });

    const data = await response.json();
    return data.image_url;
  }
}


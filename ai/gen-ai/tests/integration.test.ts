import { GenAIClient } from '../src';

describe('GenAIClient', () => {
  let client: GenAIClient;

  beforeEach(() => {
    client = new GenAIClient('TEST_API_KEY', 'https://api.genai.ai/v1');
  });

  it('should generate code', async () => {
    const code = await client.generateCode({
      prompt: 'Create a function',
      language: 'typescript'
    });
    expect(code).toBeDefined();
    expect(code.code).toBeDefined();
  });

  it('should generate text', async () => {
    const text = await client.generateText('Write a report');
    expect(text).toBeDefined();
  });

  it('should generate image', async () => {
    const imageUrl = await client.generateImage('A bug bounty hunter');
    expect(imageUrl).toBeDefined();
  });
});


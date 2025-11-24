import { GPTClient } from '../src';

describe('GPTClient', () => {
  let client: GPTClient;

  beforeEach(() => {
    client = new GPTClient('TEST_API_KEY', 'openai');
  });

  it('should chat', async () => {
    const response = await client.chat([
      { role: 'user', content: 'Hello' }
    ]);
    expect(response).toBeDefined();
    expect(response.content).toBeDefined();
  });

  it('should analyze report', async () => {
    const analysis = await client.analyzeReport('Test report');
    expect(analysis).toBeDefined();
  });

  it('should improve report', async () => {
    const improved = await client.improveReport('Test report');
    expect(improved).toBeDefined();
  });
});


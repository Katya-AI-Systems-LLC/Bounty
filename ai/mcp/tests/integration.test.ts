import { MCPClient } from '../src';

describe('MCPClient', () => {
  let client: MCPClient;

  beforeEach(() => {
    client = new MCPClient('TEST_API_KEY', 'https://api.mcp.ai/v1');
  });

  it('should connect to MCP server', async () => {
    await expect(client.connect()).resolves.not.toThrow();
  });

  it('should send message', async () => {
    await client.connect();
    const response = await client.sendMessage('Test message');
    expect(response).toBeDefined();
    expect(response.content).toBeDefined();
  });

  it('should manage context', () => {
    client.clearContext();
    expect(client.getContext().length).toBe(0);
  });
});


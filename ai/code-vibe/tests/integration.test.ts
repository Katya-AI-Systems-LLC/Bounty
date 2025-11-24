import { CodeVibeBridge } from '../src';

describe('CodeVibeBridge', () => {
  let bridge: CodeVibeBridge;

  beforeEach(() => {
    bridge = new CodeVibeBridge('https://api.codevibe.com', 'TEST_API_KEY');
  });

  it('should transmit code', async () => {
    const txId = await bridge.transmitCode({
      content: 'function test() {}',
      language: 'javascript'
    });
    expect(txId).toBeDefined();
  });

  it('should transmit vibe', async () => {
    const txId = await bridge.transmitVibe({
      data: { emotion: 'excited' },
      encoding: 'json'
    });
    expect(txId).toBeDefined();
  });

  it('should transmit code and vibe', async () => {
    const txId = await bridge.transmitCodeVibe({
      code: {
        content: 'function test() {}',
        language: 'javascript'
      },
      vibe: {
        data: { emotion: 'excited' },
        encoding: 'json'
      },
      timestamp: Date.now()
    });
    expect(txId).toBeDefined();
  });
});


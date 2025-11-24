import { EthereumBridge } from '../src';

describe('EthereumBridge', () => {
  let bridge: EthereumBridge;

  beforeEach(() => {
    bridge = new EthereumBridge('https://mainnet.infura.io/v3/TEST_KEY');
  });

  it('should connect to Ethereum network', async () => {
    await expect(bridge.connect('TEST_PRIVATE_KEY')).resolves.not.toThrow();
  });

  it('should get balance', async () => {
    await bridge.connect('TEST_PRIVATE_KEY');
    const balance = await bridge.getBalance('0x...');
    expect(balance).toBeDefined();
  });

  it('should transfer tokens', async () => {
    await bridge.connect('TEST_PRIVATE_KEY');
    const txHash = await bridge.transfer('0x...', '1.0');
    expect(txHash).toBeDefined();
  });
});


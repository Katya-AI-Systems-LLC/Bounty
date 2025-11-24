/**
 * Ethereum Bridge для Bug Bounty Hunter
 *
 * Этот модуль предоставляет интеграцию с блокчейном Ethereum
 */

import { ethers } from 'ethers';

export class EthereumBridge {
  private provider: ethers.providers.Provider;
  private signer?: ethers.Signer;

  constructor(rpcUrl: string) {
    this.provider = new ethers.providers.JsonRpcProvider(rpcUrl);
  }

  /**
   * Подключиться к сети
   */
  async connect(privateKey?: string): Promise<void> {
    if (privateKey) {
      this.signer = new ethers.Wallet(privateKey, this.provider);
    }
  }

  /**
   * Отправить транзакцию
   */
  async transfer(to: string, amount: string): Promise<string> {
    if (!this.signer) {
      throw new Error('Signer not initialized');
    }

    const tx = await this.signer.sendTransaction({
      to,
      value: ethers.utils.parseEther(amount),
    });

    return tx.hash;
  }

  /**
   * Получить баланс
   */
  async getBalance(address: string): Promise<string> {
    const balance = await this.provider.getBalance(address);
    return ethers.utils.formatEther(balance);
  }

  /**
   * Вызвать smart contract
   */
  async callContract(
    contractAddress: string,
    abi: any[],
    method: string,
    params: any[]
  ): Promise<any> {
    const contract = new ethers.Contract(contractAddress, abi, this.provider);
    return await contract[method](...params);
  }
}


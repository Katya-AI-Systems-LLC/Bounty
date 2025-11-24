/**
 * Avalanche Bridge для Bug Bounty Hunter
 *
 * Этот модуль предоставляет интеграцию с блокчейном Avalanche
 */

import { Avalanche, BN } from 'avalanche';
import { AVMAPI, KeyChain, UTXOSet, UnsignedTx, Tx } from 'avalanche/dist/apis/avm';

export class AvalancheBridge {
  private avalanche: Avalanche;
  private avm: AVMAPI;
  private keychain?: KeyChain;

  constructor(host: string, port: number, protocol: string = 'http') {
    this.avalanche = new Avalanche(host, port, protocol);
    this.avm = this.avalanche.XChain();
  }

  /**
   * Подключиться к сети
   */
  async connect(privateKey?: string): Promise<void> {
    if (privateKey) {
      this.keychain = this.avm.keyChain();
      // Импорт приватного ключа
    }
  }

  /**
   * Отправить транзакцию
   */
  async transfer(to: string, amount: string): Promise<string> {
    if (!this.keychain) {
      throw new Error('Keychain not initialized');
    }

    // Создание транзакции перевода
    const utxos = await this.avm.getUTXOs();
    const unsignedTx = await this.avm.buildBaseTx(
      utxos,
      new BN(amount),
      'AVAX',
      [to],
      [],
    );

    const tx = unsignedTx.sign(this.keychain);
    const txid = await this.avm.issueTx(tx);

    return txid.toString();
  }

  /**
   * Получить баланс
   */
  async getBalance(address: string): Promise<string> {
    const utxos = await this.avm.getUTXOs([address]);
    const balance = utxos.getBalance(['AVAX']);
    return balance.toString();
  }
}


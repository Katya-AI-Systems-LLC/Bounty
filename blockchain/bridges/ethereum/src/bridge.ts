// Ethereum Bridge for Quantum Mesh Network
import { ethers } from 'ethers';
import { QuantumMeshRegistryABI, QuantumMeshBridgeABI } from './abis';

export interface EthereumConfig {
  rpcUrl: string;
  contractAddress: string;
  privateKey?: string;
  chainId: number;
}

export class QuantumMeshEthereumBridge {
  private provider: ethers.Provider;
  private signer?: ethers.Signer;
  private registryContract: ethers.Contract;
  private bridgeContract: ethers.Contract;
  private config: EthereumConfig;

  constructor(config: EthereumConfig) {
    this.config = config;
    this.provider = new ethers.JsonRpcProvider(config.rpcUrl);
    
    if (config.privateKey) {
      this.signer = new ethers.Wallet(config.privateKey, this.provider);
    }

    this.registryContract = new ethers.Contract(
      config.contractAddress,
      QuantumMeshRegistryABI,
      this.signer || this.provider
    );

    this.bridgeContract = new ethers.Contract(
      config.contractAddress,
      QuantumMeshBridgeABI,
      this.signer || this.provider
    );
  }

  async registerNode(nodeId: string, metadata: string): Promise<string> {
    if (!this.signer) {
      throw new Error('Signer required for transactions');
    }

    const tx = await this.registryContract.registerNode(nodeId, metadata);
    await tx.wait();
    return tx.hash;
  }

  async submitMeshState(state: MeshState): Promise<string> {
    if (!this.signer) {
      throw new Error('Signer required for transactions');
    }

    const stateHash = ethers.keccak256(ethers.toUtf8Bytes(JSON.stringify(state)));
    const tx = await this.bridgeContract.submitState(stateHash, state.timestamp);
    await tx.wait();
    return tx.hash;
  }

  async getNodeInfo(nodeId: string): Promise<NodeInfo> {
    const info = await this.registryContract.getNodeInfo(nodeId);
    return {
      nodeId: info.nodeId,
      metadata: info.metadata,
      registeredAt: info.registeredAt,
      isActive: info.isActive,
    };
  }

  async verifyStateOnChain(stateHash: string): Promise<boolean> {
    const state = await this.bridgeContract.getState(stateHash);
    return state.exists && state.verified;
  }
}

export interface MeshState {
  nodeId: string;
  stateHash: string;
  timestamp: number;
  nodes: string[];
}

export interface NodeInfo {
  nodeId: string;
  metadata: string;
  registeredAt: number;
  isActive: boolean;
}


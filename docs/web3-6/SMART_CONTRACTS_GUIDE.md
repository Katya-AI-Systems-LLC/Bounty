# 📜 Руководство по Smart Contracts

## Развертывание контракта

```dart
final manager = SmartContractManager();

final contract = SmartContract(
  name: 'BugBountyToken',
  abi: contractABI,
  bytecode: contractBytecode,
  type: ContractType.erc20,
);

final result = await manager.deploy(
  contract,
  DeployConfig(
    constructorParams: {'name': 'Bug Bounty Token', 'symbol': 'BBT'},
    gas: GasSettings(gasLimit: BigInt.from(2000000)),
  ),
);
```

## Вызов методов

```dart
final result = await manager.callMethod(
  '0x...', // contract address
  'transfer',
  ['0x...', BigInt.from(1000)], // parameters
);
```

## Типы контрактов

### ERC-20
- Токены
- Transfer, approve, balanceOf

### ERC-721
- NFT
- mint, transfer, ownerOf

### ERC-1155
- Multi-token
- safeTransferFrom, balanceOfBatch


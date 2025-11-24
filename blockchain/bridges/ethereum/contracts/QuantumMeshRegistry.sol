// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract QuantumMeshRegistry {
    struct NodeInfo {
        string nodeId;
        string metadata;
        uint256 registeredAt;
        bool isActive;
    }

    mapping(string => NodeInfo) public nodes;
    string[] public nodeIds;

    event NodeRegistered(string indexed nodeId, string metadata, uint256 timestamp);
    event NodeDeactivated(string indexed nodeId);

    function registerNode(string memory nodeId, string memory metadata) public {
        require(bytes(nodes[nodeId].nodeId).length == 0, "Node already registered");
        
        nodes[nodeId] = NodeInfo({
            nodeId: nodeId,
            metadata: metadata,
            registeredAt: block.timestamp,
            isActive: true
        });
        
        nodeIds.push(nodeId);
        emit NodeRegistered(nodeId, metadata, block.timestamp);
    }

    function deactivateNode(string memory nodeId) public {
        require(bytes(nodes[nodeId].nodeId).length > 0, "Node not found");
        nodes[nodeId].isActive = false;
        emit NodeDeactivated(nodeId);
    }

    function getNodeInfo(string memory nodeId) public view returns (NodeInfo memory) {
        return nodes[nodeId];
    }

    function getAllNodes() public view returns (string[] memory) {
        return nodeIds;
    }
}


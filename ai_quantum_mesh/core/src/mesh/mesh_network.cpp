#include "mesh/mesh_network.hpp"
#include <chrono>
#include <algorithm>
#include <sstream>
#include <iomanip>

namespace mesh {

// Message serialization/deserialization
std::vector<uint8_t> Message::serialize() const {
    std::vector<uint8_t> data;
    // Header: type (1) + source (8) + dest (8) + msgId (4) + payloadLen (4)
    const uint32_t payloadLen = static_cast<uint32_t>(payload.size());
    const size_t totalSize = 1 + 8 + 8 + 4 + 4 + payloadLen;
    
    data.reserve(totalSize);
    
    // Serialize header
    data.push_back(static_cast<uint8_t>(type));
    
    // Source ID
    for (int i = 0; i < 8; ++i) {
        data.push_back(static_cast<uint8_t>((source >> (i * 8)) & 0xFF));
    }
    
    // Destination ID
    for (int i = 0; i < 8; ++i) {
        data.push_back(static_cast<uint8_t>((destination >> (i * 8)) & 0xFF));
    }
    
    // Message ID
    for (int i = 0; i < 4; ++i) {
        data.push_back(static_cast<uint8_t>((messageId >> (i * 8)) & 0xFF));
    }
    
    // Payload length
    for (int i = 0; i < 4; ++i) {
        data.push_back(static_cast<uint8_t>((payloadLen >> (i * 8)) & 0xFF));
    }
    
    // Payload
    data.insert(data.end(), payload.begin(), payload.end());
    
    return data;
}

Message Message::deserialize(const std::vector<uint8_t>& data) {
    if (data.size() < 25) { // Minimum size for header
        throw std::runtime_error("Invalid message: too short");
    }
    
    Message msg;
    size_t pos = 0;
    
    // Deserialize type
    msg.type = static_cast<MessageType>(data[pos++]);
    
    // Deserialize source ID
    msg.source = 0;
    for (int i = 0; i < 8; ++i) {
        msg.source |= static_cast<NodeId>(data[pos++]) << (i * 8);
    }
    
    // Deserialize destination ID
    msg.destination = 0;
    for (int i = 0; i < 8; ++i) {
        msg.destination |= static_cast<NodeId>(data[pos++]) << (i * 8);
    }
    
    // Deserialize message ID
    msg.messageId = 0;
    for (int i = 0; i < 4; ++i) {
        msg.messageId |= static_cast<uint32_t>(data[pos++]) << (i * 8);
    }
    
    // Deserialize payload length
    uint32_t payloadLen = 0;
    for (int i = 0; i < 4; ++i) {
        payloadLen |= static_cast<uint32_t>(data[pos++]) << (i * 8);
    }
    
    // Validate payload length
    if (data.size() - pos != payloadLen) {
        throw std::runtime_error("Invalid message: payload length mismatch");
    }
    
    // Copy payload
    if (payloadLen > 0) {
        msg.payload.assign(data.begin() + pos, data.end());
    }
    
    return msg;
}

// MeshNetwork implementation
MeshNetwork::MeshNetwork(std::unique_ptr<NetworkTransport> transport)
    : transport_(std::move(transport)) {
    // Register default message handlers
    registerMessageHandler(MessageType::DISCOVERY, 
        [this](const Message& msg, NodeId sender) {
            // Update last seen time for the node
            std::lock_guard<std::mutex> lock(mutex_);
            nodeLastSeen_[sender] = std::chrono::system_clock::now();
            
            // Send a response if we're the target
            if (msg.destination == transport_->getNodeId()) {
                Message response{
                    .type = MessageType::DISCOVERY,
                    .source = transport_->getNodeId(),
                    .destination = sender,
                    .messageId = 0, // TODO: Generate unique message ID
                    .payload = {} // Empty payload for discovery
                };
                sendMessage(response);
            }
        });
}

MeshNetwork::~MeshNetwork() {
    stop();
}

bool MeshNetwork::start() {
    if (running_) {
        return false;
    }
    
    // Start the transport layer
    transport_->setReceiveCallback(
        [this](const std::vector<uint8_t>& data, NodeId sender) {
            handleIncomingMessage(data, sender);
        });
    
    if (!transport_->start()) {
        return false;
    }
    
    running_ = true;
    
    // Start discovery thread
    discoveryThread_ = std::thread(&MeshNetwork::discoveryLoop, this);
    
    // Start routing update thread
    routingThread_ = std::thread(&MeshNetwork::routingUpdateLoop, this);
    
    return true;
}

void MeshNetwork::stop() {
    if (!running_) {
        return;
    }
    
    running_ = false;
    
    // Stop discovery and routing threads
    if (discoveryThread_.joinable()) {
        discoveryThread_.join();
    }
    
    if (routingThread_.joinable()) {
        routingThread_.join();
    }
    
    // Stop the transport
    transport_->stop();
}

void MeshNetwork::registerMessageHandler(MessageType type, MessageHandler handler) {
    std::lock_guard<std::mutex> lock(mutex_);
    messageHandlers_[type] = std::move(handler);
}

bool MeshNetwork::sendMessage(const Message& message) {
    if (!running_) {
        return false;
    }
    
    // Serialize the message
    std::vector<uint8_t> data = message.serialize();
    
    // Send using the transport
    return transport_->send(data, message.destination);
}

void MeshNetwork::broadcastMessage(const Message& message) {
    if (!running_) {
        return;
    }
    
    // For a real implementation, we would send to all known neighbors
    // For simplicity, we'll just send to a broadcast address (0)
    Message broadcastMsg = message;
    broadcastMsg.destination = 0; // Broadcast address
    
    std::vector<uint8_t> data = broadcastMsg.serialize();
    transport_->send(data, 0);
}

NodeList MeshNetwork::getNeighbors() const {
    std::lock_guard<std::mutex> lock(mutex_);
    
    const auto now = std::chrono::system_clock::now();
    const auto timeout = std::chrono::seconds(30); // 30-second timeout
    
    NodeList neighbors;
    for (const auto& [nodeId, lastSeen] : nodeLastSeen_) {
        if (now - lastSeen < timeout) {
            neighbors.push_back(nodeId);
        }
    }
    
    return neighbors;
}

size_t MeshNetwork::getNetworkSize() const {
    std::lock_guard<std::mutex> lock(mutex_);
    return nodeLastSeen_.size();
}

void MeshNetwork::startDiscovery() {
    // Discovery is handled by the discovery thread
}

void MeshNetwork::stopDiscovery() {
    // Stopping is handled by the main stop() method
}

void MeshNetwork::handleIncomingMessage(const std::vector<uint8_t>& data, NodeId sender) {
    try {
        Message message = Message::deserialize(data);
        
        // Update last seen time for the sender
        {
            std::lock_guard<std::mutex> lock(mutex_);
            nodeLastSeen_[sender] = std::chrono::system_clock::now();
        }
        
        // Find and call the appropriate handler
        auto it = messageHandlers_.find(message.type);
        if (it != messageHandlers_.end()) {
            it->second(message, sender);
        }
    } catch (const std::exception& e) {
        // Log error
    }
}

void MeshNetwork::discoveryLoop() {
    while (running_) {
        // Send discovery message
        Message discoveryMsg{
            .type = MessageType::DISCOVERY,
            .source = transport_->getNodeId(),
            .destination = 0, // Broadcast
            .messageId = 0, // TODO: Generate unique message ID
            .payload = {} // No payload needed for discovery
        };
        
        broadcastMessage(discoveryMsg);
        
        // Sleep for a while before next discovery
        std::this_thread::sleep_for(std::chrono::seconds(10));
    }
}

void MeshNetwork::routingUpdateLoop() {
    while (running_) {
        // In a real implementation, this would update routing tables
        // For now, we'll just sleep
        std::this_thread::sleep_for(std::chrono::seconds(30));
    }
}

} // namespace mesh

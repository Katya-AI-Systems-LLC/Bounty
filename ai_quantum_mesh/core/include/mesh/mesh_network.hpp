#pragma once

#include <cstdint>
#include <vector>
#include <string>
#include <functional>
#include <memory>
#include <map>
#include <mutex>
#include <atomic>
#include <thread>

namespace mesh {

// Forward declarations
class MeshNode;
class Message;

// Type aliases
using NodeId = uint64_t;
using MessageHandler = std::function<void(const Message&, NodeId)>;
using NodeList = std::vector<NodeId>;

// Message types
enum class MessageType : uint8_t {
    DISCOVERY = 0x01,
    ROUTING_UPDATE = 0x02,
    DATA = 0x03,
    ACK = 0x04,
    QUANTUM_STATE = 0x05
};

// Network message structure
class Message {
public:
    MessageType type;
    NodeId source;
    NodeId destination;
    uint32_t messageId;
    std::vector<uint8_t> payload;
    
    // Serialization/deserialization
    std::vector<uint8_t> serialize() const;
    static Message deserialize(const std::vector<uint8_t>& data);
};

// Interface for network transport
class NetworkTransport {
public:
    virtual ~NetworkTransport() = default;
    virtual bool send(const std::vector<uint8_t>& data, NodeId destination) = 0;
    virtual void setReceiveCallback(std::function<void(const std::vector<uint8_t>&, NodeId)>) = 0;
    virtual void start() = 0;
    virtual void stop() = 0;
    virtual NodeId getNodeId() const = 0;
};

// Mesh network implementation
class MeshNetwork {
public:
    explicit MeshNetwork(std::unique_ptr<NetworkTransport> transport);
    ~MeshNetwork();
    
    // Network operations
    bool start();
    void stop();
    
    // Message handling
    void registerMessageHandler(MessageType type, MessageHandler handler);
    bool sendMessage(const Message& message);
    void broadcastMessage(const Message& message);
    
    // Network topology
    NodeList getNeighbors() const;
    size_t getNetworkSize() const;
    
    // Node discovery
    void startDiscovery();
    void stopDiscovery();
    
private:
    void handleIncomingMessage(const std::vector<uint8_t>& data, NodeId sender);
    void discoveryLoop();
    void routingUpdateLoop();
    
    std::unique_ptr<NetworkTransport> transport_;
    std::map<MessageType, MessageHandler> messageHandlers_;
    std::map<NodeId, std::chrono::system_clock::time_point> nodeLastSeen_;
    
    std::atomic<bool> running_{false};
    std::thread discoveryThread_;
    std::thread routingThread_;
    mutable std::mutex mutex_;
};

} // namespace mesh

#pragma once

#include <cstdint>
#include <functional>
#include <memory>
#include <string>
#include <vector>
#include <unordered_map>
#include <mutex>
#include <atomic>

namespace quantum_mesh {

// Forward declarations
class MeshNetwork;

/**
 * @brief Represents a message in the mesh network
 */
struct MeshMessage {
    std::string source_id;          // Sender's node ID
    std::string destination_id;     // "" for broadcast
    std::vector<uint8_t> payload;   // Message data
    uint8_t ttl = 10;              // Time to live
    uint32_t message_id = 0;       // Unique message ID
    uint32_t sequence_num = 0;     // Sequence number for ordering
    uint8_t priority = 0;          // Message priority (0-255)
    bool requires_ack = false;     // Whether delivery acknowledgment is required
    
    // Timestamps (set by the network)
    uint64_t timestamp = 0;        // When the message was sent
    uint64_t received_at = 0;      // When the message was received
    
    // Custom headers for extensibility
    std::unordered_map<std::string, std::string> headers;
};

/**
 * @brief Callback type for received messages
 */
using MessageCallback = std::function<void(const MeshMessage&)>;

/**
 * @brief Callback type for network events
 */
using NetworkEventCallback = std::function<void(const std::string& event_type, const std::string& node_id)>;

/**
 * @brief Interface for mesh network operations
 */
class MeshNetwork {
public:
    virtual ~MeshNetwork() = default;

    // Network lifecycle
    virtual bool initialize() = 0;
    virtual void shutdown() = 0;
    virtual bool is_initialized() const = 0;
    
    // Node information
    virtual std::string get_node_id() const = 0;
    virtual std::vector<std::string> get_connected_nodes() const = 0;
    virtual size_t get_connection_count() const = 0;
    
    // Message sending
    virtual bool send_message(const MeshMessage& message) = 0;
    virtual bool broadcast_message(const std::vector<uint8_t>& payload, uint8_t ttl = 10, uint8_t priority = 0) = 0;
    
    // Callback registration
    virtual void set_message_callback(MessageCallback callback) = 0;
    virtual void set_network_event_callback(NetworkEventCallback callback) = 0;
    
    // Network configuration
    virtual void set_transmit_power(int8_t power_dbm) = 0;
    virtual int8_t get_transmit_power() const = 0;
    virtual void set_scan_interval(uint32_t interval_ms) = 0;
    virtual uint32_t get_scan_interval() const = 0;
    
    // Security
    virtual bool add_trusted_node(const std::string& node_id, const std::vector<uint8_t>& public_key) = 0;
    virtual bool remove_trusted_node(const std::string& node_id) = 0;
    virtual std::vector<std::string> get_trusted_nodes() const = 0;
    
    // Metrics
    virtual size_t get_messages_sent() const = 0;
    virtual size_t get_messages_received() const = 0;
    virtual size_t get_messages_dropped() const = 0;
    virtual double get_average_latency_ms() const = 0;
    
    // Transport-specific methods
    virtual bool enable_bluetooth(bool enable) = 0;
    virtual bool enable_wifi_direct(bool enable) = 0;
    virtual bool enable_multicast(bool enable) = 0;
    
    // Power management
    virtual void set_low_power_mode(bool enable) = 0;
    virtual bool is_low_power_mode() const = 0;
};

} // namespace quantum_mesh

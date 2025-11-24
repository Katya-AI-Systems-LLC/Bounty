#pragma once

#include "quantum_mesh/mesh_network.hpp"
#include <atomic>
#include <condition_variable>
#include <deque>
#include <map>
#include <memory>
#include <mutex>
#include <string>
#include <thread>
#include <unordered_map>
#include <vector>

// Forward declarations for platform-specific types
struct bt_conn;
struct bt_le_scan_cb;
struct bt_gatt_subscribe_params;

namespace quantum_mesh {

class MeshNetworkImpl : public MeshNetwork {
public:
    explicit MeshNetworkImpl(const std::string& node_id);
    ~MeshNetworkImpl() override;

    // Prevent copying and moving
    MeshNetworkImpl(const MeshNetworkImpl&) = delete;
    MeshNetworkImpl& operator=(const MeshNetworkImpl&) = delete;
    MeshNetworkImpl(MeshNetworkImpl&&) = delete;
    MeshNetworkImpl& operator=(MeshNetworkImpl&&) = delete;

    // MeshNetwork interface implementation
    bool initialize() override;
    void shutdown() override;
    bool is_initialized() const override;
    
    std::string get_node_id() const override;
    std::vector<std::string> get_connected_nodes() const override;
    size_t get_connection_count() const override;
    
    bool send_message(const MeshMessage& message) override;
    bool broadcast_message(const std::vector<uint8_t>& payload, uint8_t ttl = 10, uint8_t priority = 0) override;
    
    void set_message_callback(MessageCallback callback) override;
    void set_network_event_callback(NetworkEventCallback callback) override;
    
    void set_transmit_power(int8_t power_dbm) override;
    int8_t get_transmit_power() const override;
    void set_scan_interval(uint32_t interval_ms) override;
    uint32_t get_scan_interval() const override;
    
    bool add_trusted_node(const std::string& node_id, const std::vector<uint8_t>& public_key) override;
    bool remove_trusted_node(const std::string& node_id) override;
    std::vector<std::string> get_trusted_nodes() const override;
    
    size_t get_messages_sent() const override;
    size_t get_messages_received() const override;
    size_t get_messages_dropped() const override;
    double get_average_latency_ms() const override;
    
    bool enable_bluetooth(bool enable) override;
    bool enable_wifi_direct(bool enable) override;
    bool enable_multicast(bool enable) override;
    
    void set_low_power_mode(bool enable) override;
    bool is_low_power_mode() const override;

private:
    // Platform-specific implementation methods
    bool init_bluetooth();
    void shutdown_bluetooth();
    bool init_wifi_direct();
    void shutdown_wifi_direct();
    bool init_multicast();
    void shutdown_multicast();
    
    // Message handling
    void process_incoming_message(const MeshMessage& message);
    void route_message(const MeshMessage& message);
    void handle_message_ack(const MeshMessage& ack_message);
    void resend_unacknowledged_messages();
    
    // Network discovery
    void start_discovery();
    void stop_discovery();
    void discovery_worker();
    
    // Message queue management
    void message_worker();
    void enqueue_message(const MeshMessage& message);
    
    // Security
    bool verify_message_signature(const MeshMessage& message) const;
    std::vector<uint8_t> sign_message(const MeshMessage& message) const;
    
    // Platform-specific data members
    struct Impl;
    std::unique_ptr<Impl> impl_;
    
    // Thread management
    std::atomic<bool> running_{false};
    std::thread discovery_thread_;
    std::thread message_thread_;
    
    // Message queue
    std::deque<MeshMessage> message_queue_;
    mutable std::mutex queue_mutex_;
    std::condition_variable queue_cv_;
    
    // Callbacks
    MessageCallback message_callback_;
    NetworkEventCallback event_callback_;
    
    // Node state
    const std::string node_id_;
    std::atomic<bool> initialized_{false};
    std::atomic<bool> low_power_mode_{false};
    
    // Network configuration
    std::atomic<int8_t> transmit_power_dbm_{4}; // Default 4 dBm
    std::atomic<uint32_t> scan_interval_ms_{10000}; // 10 seconds
    
    // Transport states
    std::atomic<bool> bluetooth_enabled_{false};
    std::atomic<bool> wifi_direct_enabled_{false};
    std::atomic<bool> multicast_enabled_{false};
    
    // Metrics
    std::atomic<size_t> messages_sent_{0};
    std::atomic<size_t> messages_received_{0};
    std::atomic<size_t> messages_dropped_{0};
    std::atomic<uint64_t> total_latency_ns_{0};
    
    // Security
    std::unordered_map<std::string, std::vector<uint8_t>> trusted_nodes_;
    mutable std::mutex trusted_nodes_mutex_;
    
    // Message tracking for reliability
    struct MessageTracker {
        MeshMessage message;
        uint64_t timestamp;
        uint8_t retry_count;
    };
    
    std::map<uint32_t, MessageTracker> unacknowledged_messages_;
    uint32_t next_message_id_{1};
    mutable std::mutex message_tracking_mutex_;
};

} // namespace quantum_mesh

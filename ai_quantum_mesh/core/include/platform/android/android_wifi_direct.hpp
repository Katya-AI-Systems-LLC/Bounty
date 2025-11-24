#pragma once

#include <cstdint>
#include <memory>
#include <string>
#include <vector>
#include <functional>
#include <mutex>
#include <unordered_map>

namespace quantum_mesh {

/**
 * @brief Callback interface for Wi-Fi Direct events
 */
class WifiDirectCallback {
public:
    virtual ~WifiDirectCallback() = default;
    
    /**
     * @brief Called when a peer device is discovered
     * @param device_address MAC address of the discovered device
     * @param device_name Name of the discovered device
     */
    virtual void onDeviceDiscovered(const std::string& device_address, const std::string& device_name) = 0;
    
    /**
     * @brief Called when the discovery process fails
     * @param reason Error reason
     */
    virtual void onDiscoveryFailure(const std::string& reason) = 0;
    
    /**
     * @brief Called when a connection is established with a peer
     * @param device_address MAC address of the connected device
     * @param info Connection information
     */
    virtual void onConnectionSuccess(const std::string& device_address, const std::string& info) = 0;
    
    /**
     * @brief Called when a connection attempt fails
     * @param device_address MAC address of the device that failed to connect
     * @param reason Failure reason
     */
    virtual void onConnectionFailure(const std::string& device_address, const std::string& reason) = 0;
    
    /**
     * @brief Called when data is received from a peer
     * @param device_address MAC address of the sending device
     * @param data Received data
     */
    virtual void onDataReceived(const std::string& device_address, const std::vector<uint8_t>& data) = 0;
    
    /**
     * @brief Called when a peer disconnects
     * @param device_address MAC address of the disconnected device
     */
    virtual void onDisconnected(const std::string& device_address) = 0;
};

/**
 * @brief Android-specific implementation of Wi-Fi Direct functionality
 * 
 * This class provides the platform-specific implementation of Wi-Fi Direct for Android,
 * handling device discovery, connection management, and data transmission.
 */
class AndroidWifiDirect {
public:
    /**
     * @brief Connection info for a peer device
     */
    struct ConnectionInfo {
        std::string device_address;
        std::string device_name;
        std::string group_owner_address;
        bool is_group_owner;
        int rssi;
        int frequency;
    };
    
    explicit AndroidWifiDirect();
    ~AndroidWifiDirect();
    
    // Prevent copying and moving
    AndroidWifiDirect(const AndroidWifiDirect&) = delete;
    AndroidWifiDirect& operator=(const AndroidWifiDirect&) = delete;
    AndroidWifiDirect(AndroidWifiDirect&&) = delete;
    AndroidWifiDirect& operator=(AndroidWifiDirect&&) = delete;
    
    /**
     * @brief Initialize the Wi-Fi Direct manager
     * @param callback Callback interface for Wi-Fi Direct events
     * @return true if initialization was successful, false otherwise
     */
    bool initialize(std::shared_ptr<WifiDirectCallback> callback);
    
    /**
     * @brief Shutdown the Wi-Fi Direct manager and release resources
     */
    void shutdown();
    
    /**
     * @brief Start device discovery
     * @return true if discovery started successfully, false otherwise
     */
    bool discover_peers();
    
    /**
     * @brief Stop device discovery
     */
    void stop_discovery();
    
    /**
     * @brief Connect to a peer device
     * @param device_address MAC address of the device to connect to
     * @return true if connection was initiated successfully, false otherwise
     */
    bool connect_to_peer(const std::string& device_address);
    
    /**
     * @brief Disconnect from a peer device
     * @param device_address MAC address of the device to disconnect from
     */
    void disconnect_peer(const std::string& device_address);
    
    /**
     * @brief Send data to a connected peer
     * @param device_address MAC address of the target device
     * @param data Data to send
     * @return true if the data was sent successfully, false otherwise
     */
    bool send_data(const std::string& device_address, const std::vector<uint8_t>& data);
    
    /**
     * @brief Get information about a connected peer
     * @param device_address MAC address of the peer
     * @return Connection info if connected, nullopt otherwise
     */
    std::optional<ConnectionInfo> get_connection_info(const std::string& device_address) const;
    
    /**
     * @brief Get a list of connected peers
     * @return Vector of connected peer addresses
     */
    std::vector<std::string> get_connected_peers() const;
    
    /**
     * @brief Check if Wi-Fi Direct is supported on this device
     * @return true if supported, false otherwise
     */
    static bool is_supported();
    
    /**
     * @brief Check if Wi-Fi Direct is enabled
     * @return true if enabled, false otherwise
     */
    bool is_enabled() const;
    
    /**
     * @brief Check if the device is currently discovering peers
     * @return true if discovering, false otherwise
     */
    bool is_discovering() const { return is_discovering_; }
    
    /**
     * @brief Get the local device address
     * @return MAC address of the local device
     */
    std::string get_local_address() const;
    
    /**
     * @brief Get the local device name
     * @return Name of the local device
     */
    std::string get_local_name() const;
    
private:
    class Impl;
    std::unique_ptr<Impl> impl_;
    std::shared_ptr<WifiDirectCallback> callback_;
    mutable std::mutex mutex_;
    bool is_initialized_ = false;
    bool is_discovering_ = false;
    std::unordered_map<std::string, ConnectionInfo> connections_;
    
    // Private helper methods
    void on_peer_discovered(const std::string& address, const std::string& name);
    void on_discovery_failed(const std::string& reason);
    void on_connection_success(const ConnectionInfo& info);
    void on_connection_failed(const std::string& address, const std::string& reason);
    void on_data_received(const std::string& address, const std::vector<uint8_t>& data);
    void on_disconnected(const std::string& address);
};

} // namespace quantum_mesh

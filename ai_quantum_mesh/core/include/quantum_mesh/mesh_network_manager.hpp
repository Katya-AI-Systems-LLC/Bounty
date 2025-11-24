#pragma once

#include "quantum_mesh/discovery/mdns_discovery.hpp"
#include "quantum_mesh/mesh_network.hpp"
#include <memory>
#include <string>
#include <unordered_map>
#include <mutex>
#include <functional>
#include <chrono>
#include <set>

namespace quantum_mesh {

// Forward declarations
class MeshNetworkManagerImpl;

/**
 * @brief Manages the mesh network and integrates with service discovery
 * 
 * This class acts as the central coordinator between service discovery mechanisms
 * (like mDNS) and the mesh network, automatically managing connections to
 * discovered peers.
 */
class MeshNetworkManager : public MdnsDiscoveryCallback {
public:
    /**
     * @brief Configuration for the mesh network manager
     */
    struct Config {
        std::string node_name;               // Name of this node in the mesh
        std::string service_type;            // Service type for discovery (e.g., _quantum-mesh._tcp)
        uint16_t service_port = 0;           // Port to advertise for mesh connections
        bool enable_mdns = true;             // Whether to enable mDNS discovery
        bool auto_connect = true;            // Whether to automatically connect to discovered peers
        std::chrono::seconds reconnect_interval{30};  // How often to retry failed connections
        std::set<std::string> preferred_interfaces;   // Preferred network interfaces
    };

    /**
     * @brief Callback interface for mesh network events
     */
    class Callback {
    public:
        virtual ~Callback() = default;

        /**
         * @brief Called when a new peer is connected to the mesh
         * @param peer_id The ID of the connected peer
         * @param peer_info Additional information about the peer
         */
        virtual void onPeerConnected(const std::string& peer_id, const std::string& peer_info) = 0;

        /**
         * @brief Called when a peer is disconnected from the mesh
         * @param peer_id The ID of the disconnected peer
         */
        virtual void onPeerDisconnected(const std::string& peer_id) = 0;

        /**
         * @brief Called when a message is received from a peer
         * @param peer_id The ID of the peer that sent the message
         * @param message The received message
         */
        virtual void onMessageReceived(const std::string& peer_id, const std::vector<uint8_t>& message) = 0;

        /**
         * @brief Called when the connection state changes
         * @param connected Whether the node is connected to the mesh
         * @param peer_count Number of connected peers
         */
        virtual void onConnectionStateChanged(bool connected, size_t peer_count) = 0;

        /**
         * @brief Called when an error occurs
         * @param error_code Error code
         * @param error_message Human-readable error message
         */
        virtual void onError(int error_code, const std::string& error_message) = 0;
    };

    /**
     * @brief Create a new MeshNetworkManager instance
     * @param config Configuration for the mesh network
     * @param callback Callback interface for mesh events
     */
    MeshNetworkManager(const Config& config, std::shared_ptr<Callback> callback);
    
    ~MeshNetworkManager();

    // Prevent copying and moving
    MeshNetworkManager(const MeshNetworkManager&) = delete;
    MeshNetworkManager& operator=(const MeshNetworkManager&) = delete;
    MeshNetworkManager(MeshNetworkManager&&) = delete;
    MeshNetworkManager& operator=(MeshNetworkManager&&) = delete;

    /**
     * @brief Initialize the mesh network manager
     * @return true if initialization was successful, false otherwise
     */
    bool initialize();

    /**
     * @brief Start the mesh network
     * @return true if the network was started successfully, false otherwise
     */
    bool start();

    /**
     * @brief Stop the mesh network
     */
    void stop();

    /**
     * @brief Send a message to a specific peer
     * @param peer_id The ID of the peer to send the message to
     * @param message The message to send
     * @return true if the message was sent successfully, false otherwise
     */
    bool sendMessage(const std::string& peer_id, const std::vector<uint8_t>& message);

    /**
     * @brief Broadcast a message to all connected peers
     * @param message The message to broadcast
     * @return Number of peers the message was sent to
     */
    size_t broadcastMessage(const std::vector<uint8_t>& message);

    /**
     * @brief Get the local node ID
     * @return The local node ID, or an empty string if not connected
     */
    std::string getLocalNodeId() const;

    /**
     * @brief Get the list of connected peers
     * @return A vector of peer IDs
     */
    std::vector<std::string> getConnectedPeers() const;

    /**
     * @brief Get information about a connected peer
     * @param peer_id The ID of the peer
     * @return A string containing peer information, or an empty string if not found
     */
    std::string getPeerInfo(const std::string& peer_id) const;

    // MdnsDiscoveryCallback implementation
    void onServiceDiscovered(
        const std::string& service_name,
        const std::string& service_type,
        const std::string& host_name,
        const std::string& address,
        uint16_t port,
        const std::vector<std::pair<std::string, std::string>>& txt_records
    ) override;

    void onServiceRemoved(
        const std::string& service_name,
        const std::string& service_type
    ) override;

    void onDiscoveryError(const std::string& error) override;

private:
    std::unique_ptr<MeshNetworkManagerImpl> impl_;
};

} // namespace quantum_mesh

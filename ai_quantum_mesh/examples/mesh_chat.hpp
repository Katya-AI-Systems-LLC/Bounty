#pragma once

#include "quantum_mesh/mesh_network_manager.hpp"
#include <string>
#include <memory>
#include <functional>
#include <vector>

class MeshChat {
public:
    // Callback for received messages
    using MessageCallback = std::function<void(const std::string& peer_id, const std::string& message)>;
    
    // Callback for connection state changes
    using ConnectionCallback = std::function<void(bool connected, size_t peer_count)>;
    
    // Callback for peer events
    using PeerEventCallback = std::function<void(const std::string& peer_id, bool connected)>;
    
    /**
     * @brief Constructor
     * @param node_name Name of this node in the mesh
     * @param service_port Port to use for mesh communication
     */
    MeshChat(const std::string& node_name, uint16_t service_port = 0);
    
    ~MeshChat();
    
    // Non-copyable
    MeshChat(const MeshChat&) = delete;
    MeshChat& operator=(const MeshChat&) = delete;
    
    /**
     * @brief Start the chat application
     * @return true if started successfully, false otherwise
     */
    bool start();
    
    /**
     * @brief Stop the chat application
     */
    void stop();
    
    /**
     * @brief Send a message to a specific peer
     * @param peer_id ID of the peer to send the message to
     * @param message The message to send
     * @return true if the message was sent successfully, false otherwise
     */
    bool sendMessage(const std::string& peer_id, const std::string& message);
    
    /**
     * @brief Broadcast a message to all connected peers
     * @param message The message to broadcast
     * @return Number of peers the message was sent to
     */
    size_t broadcastMessage(const std::string& message);
    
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
    
    // Set callbacks
    void setMessageCallback(MessageCallback callback) { message_callback_ = std::move(callback); }
    void setConnectionCallback(ConnectionCallback callback) { connection_callback_ = std::move(callback); }
    void setPeerEventCallback(PeerEventCallback callback) { peer_event_callback_ = std::move(callback); }
    
private:
    // Mesh network manager callback implementation
    class MeshNetworkCallback : public quantum_mesh::MeshNetworkManager::Callback {
    public:
        explicit MeshNetworkCallback(MeshChat& parent) : parent_(parent) {}
        
        void onPeerConnected(const std::string& peer_id, const std::string& peer_info) override;
        void onPeerDisconnected(const std::string& peer_id) override;
        void onMessageReceived(const std::string& peer_id, const std::vector<uint8_t>& message) override;
        void onConnectionStateChanged(bool connected, size_t peer_count) override;
        void onError(int error_code, const std::string& error_message) override;
        
    private:
        MeshChat& parent_;
    };
    
    // Member variables
    std::string node_name_;
    uint16_t service_port_;
    std::shared_ptr<MeshNetworkCallback> network_callback_;
    std::unique_ptr<quantum_mesh::MeshNetworkManager> mesh_network_;
    
    // Callbacks
    MessageCallback message_callback_;
    ConnectionCallback connection_callback_;
    PeerEventCallback peer_event_callback_;
    
    // Process received message
    void processMessage(const std::string& peer_id, const std::vector<uint8_t>& data);
    
    // Convert between string and byte vector
    static std::vector<uint8_t> stringToBytes(const std::string& str);
    static std::string bytesToString(const std::vector<uint8_t>& bytes);
};

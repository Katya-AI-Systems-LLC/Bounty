#include "mesh_chat.hpp"
#include <iostream>
#include <sstream>
#include <iomanip>

// Message format: [4-byte length][message data]
struct MessageHeader {
    uint32_t length;
};

// Static member definitions
constexpr const char* MeshChat::SERVICE_TYPE;

MeshChat::MeshChat(const std::string& node_name, uint16_t service_port)
    : node_name_(node_name)
    , service_port_(service_port)
    , network_callback_(std::make_shared<MeshNetworkCallback>(*this)) {
    
    // Initialize mesh network manager configuration
    quantum_mesh::MeshNetworkManager::Config config;
    config.node_name = node_name_;
    config.service_type = "_quantum-mesh-chat._tcp";
    config.service_port = service_port_;
    config.enable_mdns = true;
    config.auto_connect = true;
    config.reconnect_interval = std::chrono::seconds(30);
    
    // Create mesh network manager
    mesh_network_ = std::make_unique<quantum_mesh::MeshNetworkManager>(
        config,
        network_callback_
    );
}

MeshChat::~MeshChat() {
    stop();
}

bool MeshChat::start() {
    if (!mesh_network_->initialize()) {
        std::cerr << "Failed to initialize mesh network" << std::endl;
        return false;
    }
    
    if (!mesh_network_->start()) {
        std::cerr << "Failed to start mesh network" << std::endl;
        return false;
    }
    
    std::cout << "Mesh chat started. Local node ID: " << getLocalNodeId() << std::endl;
    return true;
}

void MeshChat::stop() {
    if (mesh_network_) {
        mesh_network_->stop();
    }
}

bool MeshChat::sendMessage(const std::string& peer_id, const std::string& message) {
    auto data = stringToBytes(message);
    return mesh_network_->sendMessage(peer_id, data);
}

size_t MeshChat::broadcastMessage(const std::string& message) {
    auto data = stringToBytes(message);
    return mesh_network_->broadcastMessage(data);
}

std::string MeshChat::getLocalNodeId() const {
    return mesh_network_ ? mesh_network_->getLocalNodeId() : "";
}

std::vector<std::string> MeshChat::getConnectedPeers() const {
    return mesh_network_ ? mesh_network_->getConnectedPeers() : std::vector<std::string>{};
}

void MeshChat::processMessage(const std::string& peer_id, const std::vector<uint8_t>& data) {
    std::string message = bytesToString(data);
    if (message_callback_) {
        message_callback_(peer_id, message);
    } else {
        std::cout << "[" << peer_id << "] " << message << std::endl;
    }
}

// MeshNetworkCallback implementation
void MeshChat::MeshNetworkCallback::onPeerConnected(const std::string& peer_id, const std::string& peer_info) {
    std::cout << "Peer connected: " << peer_id << " (" << peer_info << ")" << std::endl;
    if (parent_.peer_event_callback_) {
        parent_.peer_event_callback_(peer_id, true);
    }
}

void MeshChat::MeshNetworkCallback::onPeerDisconnected(const std::string& peer_id) {
    std::cout << "Peer disconnected: " << peer_id << std::endl;
    if (parent_.peer_event_callback_) {
        parent_.peer_event_callback_(peer_id, false);
    }
}

void MeshChat::MeshNetworkCallback::onMessageReceived(
    const std::string& peer_id,
    const std::vector<uint8_t>& message
) {
    parent_.processMessage(peer_id, message);
}

void MeshChat::MeshNetworkCallback::onConnectionStateChanged(bool connected, size_t peer_count) {
    std::cout << "Connection state changed: " << (connected ? "Connected" : "Disconnected");
    std::cout << ", " << peer_count << " peer(s) connected" << std::endl;
    
    if (parent_.connection_callback_) {
        parent_.connection_callback_(connected, peer_count);
    }
}

void MeshChat::MeshNetworkCallback::onError(int error_code, const std::string& error_message) {
    std::cerr << "Mesh network error (" << error_code << "): " << error_message << std::endl;
}

// Utility functions
std::vector<uint8_t> MeshChat::stringToBytes(const std::string& str) {
    return std::vector<uint8_t>(str.begin(), str.end());
}

std::string MeshChat::bytesToString(const std::vector<uint8_t>& bytes) {
    return std::string(bytes.begin(), bytes.end());
}

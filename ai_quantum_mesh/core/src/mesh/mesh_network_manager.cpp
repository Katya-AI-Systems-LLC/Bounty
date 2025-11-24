#include "quantum_mesh/mesh_network_manager.hpp"
#include "quantum_mesh/discovery/mdns_discovery.hpp"
#include <chrono>
#include <random>
#include <sstream>
#include <iomanip>
#include <cstring>

namespace quantum_mesh {

// Implementation details
struct MeshNetworkManager::MeshNetworkManagerImpl {
    Config config;
    std::shared_ptr<Callback> callback;
    std::unique_ptr<MeshNetwork> mesh_network;
    std::unique_ptr<MdnsDiscovery> mdns_discovery;
    bool is_running = false;
    
    // Threading
    std::mutex mutex;
    std::condition_variable cv;
    std::thread discovery_thread;
    
    // Discovered services
    struct DiscoveredService {
        std::string address;
        uint16_t port;
        std::string service_name;
        std::chrono::steady_clock::time_point last_attempt;
        size_t attempt_count = 0;
    };
    std::unordered_map<std::string, DiscoveredService> discovered_services;
    std::mutex discovered_mutex;
    
    MeshNetworkManagerImpl(const Config& cfg, std::shared_ptr<Callback> cb)
        : config(cfg), callback(std::move(cb)) {
        
        if (config.node_name.empty()) {
            config.node_name = generateRandomId(8);
        }
    }
    
    ~MeshNetworkManagerImpl() {
        stop();
    }
    
    bool initialize() {
        std::lock_guard<std::mutex> lock(mutex);
        
        // Initialize mDNS if enabled
        if (config.enable_mdns) {
            mdns_discovery = MdnsDiscovery::create();
            if (!mdns_discovery || !mdns_discovery->initialize(shared_from_this())) {
                if (callback) {
                    callback->onError(-1, "Failed to initialize mDNS discovery");
                }
                return false;
            }
        }
        
        // Initialize mesh network
        mesh_network = std::make_unique<MeshNetwork>();
        if (!mesh_network->initialize()) {
            if (callback) {
                callback->onError(-2, "Failed to initialize mesh network");
            }
            return false;
        }
        
        // Set up callbacks
        mesh_network->setPeerConnectedCallback([this](const std::string& peer_id, const std::string& peer_info) {
            if (callback) {
                callback->onPeerConnected(peer_id, peer_info);
            }
        });
        
        mesh_network->setPeerDisconnectedCallback([this](const std::string& peer_id) {
            if (callback) {
                callback->onPeerDisconnected(peer_id);
            }
        });
        
        mesh_network->setMessageCallback([this](const std::string& peer_id, const std::vector<uint8_t>& message) {
            if (callback) {
                callback->onMessageReceived(peer_id, message);
            }
        });
        
        return true;
    }
    
    bool start() {
        std::lock_guard<std::mutex> lock(mutex);
        
        if (is_running) {
            return true;
        }
        
        // Start mesh network
        if (!mesh_network->start(config.service_port)) {
            if (callback) {
                callback->onError(-3, "Failed to start mesh network");
            }
            return false;
        }
        
        // Start mDNS service advertisement
        if (mdns_discovery) {
            std::vector<std::pair<std::string, std::string>> txt_records = {
                {"node_id", config.node_name},
                {"version", "1.0"},
                {"platform", "quantum-mesh"}
            };
            
            if (!mdns_discovery->startService(
                config.node_name,
                config.service_type,
                config.service_port,
                txt_records
            )) {
                if (callback) {
                    callback->onError(-4, "Failed to start mDNS service advertisement");
                }
            }
            
            // Start service discovery
            if (!mdns_discovery->startDiscovery(config.service_type)) {
                if (callback) {
                    callback->onError(-5, "Failed to start mDNS service discovery");
                }
            }
        }
        
        is_running = true;
        discovery_thread = std::thread(&MeshNetworkManagerImpl::discoveryLoop, this);
        
        if (callback) {
            callback->onConnectionStateChanged(true, 0);
        }
        
        return true;
    }
    
    void stop() {
        {
            std::lock_guard<std::mutex> lock(mutex);
            if (!is_running) {
                return;
            }
            
            is_running = false;
            cv.notify_all();
        }
        
        if (discovery_thread.joinable()) {
            discovery_thread.join();
        }
        
        // Stop mDNS
        if (mdns_discovery) {
            mdns_discovery->stopDiscovery(config.service_type);
            mdns_discovery->stopService(config.node_name, config.service_type);
        }
        
        // Stop mesh network
        if (mesh_network) {
            mesh_network->stop();
        }
        
        if (callback) {
            callback->onConnectionStateChanged(false, 0);
        }
    }
    
    void discoveryLoop() {
        while (true) {
            std::unique_lock<std::mutex> lock(mutex);
            if (cv.wait_for(lock, config.reconnect_interval, [this] { return !is_running; })) {
                break; // Shutdown requested
            }
            
            // Reconnect to any disconnected services
            reconnectDisconnected();
        }
    }
    
    void reconnectDisconnected() {
        std::lock_guard<std::mutex> lock(discovered_mutex);
        const auto now = std::chrono::steady_clock::now();
        
        for (auto& [node_id, service] : discovered_services) {
            // Skip if we've attempted recently
            if (now - service.last_attempt < config.reconnect_interval) {
                continue;
            }
            
            // Skip if already connected
            if (mesh_network && mesh_network->isPeerConnected(node_id)) {
                continue;
            }
            
            // Attempt to connect
            connectToService(node_id, service.address, service.port);
        }
    }
    
    void connectToService(const std::string& node_id, const std::string& address, uint16_t port) {
        std::lock_guard<std::mutex> lock(discovered_mutex);
        
        auto it = discovered_services.find(node_id);
        if (it == discovered_services.end()) {
            return;
        }
        
        auto& service = it->second;
        service.last_attempt = std::chrono::steady_clock::now();
        service.attempt_count++;
        
        if (mesh_network) {
            mesh_network->connectToPeer(node_id, address, port);
        }
    }
    
    static std::string generateRandomId(size_t length) {
        static const char charset[] =
            "0123456789"
            "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
            "abcdefghijklmnopqrstuvwxyz";
        
        std::random_device rd;
        std::mt19937 gen(rd());
        std::uniform_int_distribution<> dis(0, sizeof(charset) - 2);
        
        std::string id;
        id.reserve(length);
        
        for (size_t i = 0; i < length; i++) {
            id += charset[dis(gen)];
        }
        
        return id;
    }
};

// MeshNetworkManager implementation
MeshNetworkManager::MeshNetworkManager(const Config& config, std::shared_ptr<Callback> callback)
    : impl_(std::make_unique<MeshNetworkManagerImpl>(config, std::move(callback))) {}

MeshNetworkManager::~MeshNetworkManager() = default;

bool MeshNetworkManager::initialize() { return impl_->initialize(); }
bool MeshNetworkManager::start() { return impl_->start(); }
void MeshNetworkManager::stop() { impl_->stop(); }
bool MeshNetworkManager::sendMessage(const std::string& peer_id, const std::vector<uint8_t>& message) {
    return impl_->mesh_network->sendMessage(peer_id, message);
}
size_t MeshNetworkManager::broadcastMessage(const std::vector<uint8_t>& message) {
    return impl_->mesh_network->broadcastMessage(message);
}
std::string MeshNetworkManager::getLocalNodeId() const { 
    return impl_->mesh_network ? impl_->mesh_network->getLocalNodeId() : ""; 
}
std::vector<std::string> MeshNetworkManager::getConnectedPeers() const { 
    return impl_->mesh_network ? impl_->mesh_network->getConnectedPeers() : std::vector<std::string>{}; 
}
std::string MeshNetworkManager::getPeerInfo(const std::string& peer_id) const { 
    return impl_->mesh_network ? impl_->mesh_network->getPeerInfo(peer_id) : ""; 
}

// mDNS Discovery callbacks
void MeshNetworkManager::onServiceDiscovered(
    const std::string& service_name,
    const std::string& service_type,
    const std::string& host_name,
    const std::string& address,
    uint16_t port,
    const std::vector<std::pair<std::string, std::string>>& txt_records
) {
    if (service_type != impl_->config.service_type) {
        return; // Not our service type
    }
    
    std::string node_id;
    for (const auto& record : txt_records) {
        if (record.first == "node_id") {
            node_id = record.second;
            break;
        }
    }
    
    if (node_id.empty()) {
        node_id = service_name; // Fallback to service name
    }
    
    // Add to discovered services
    {
        std::lock_guard<std::mutex> lock(impl_->discovered_mutex);
        auto& service = impl_->discovered_services[node_id];
        service.address = address;
        service.port = port;
        service.service_name = service_name;
    }
    
    // Auto-connect if enabled
    if (impl_->config.auto_connect) {
        impl_->connectToService(node_id, address, port);
    }
}

void MeshNetworkManager::onServiceRemoved(const std::string& service_name, const std::string& service_type) {
    if (service_type != impl_->config.service_type) {
        return; // Not our service type
    }
    
    // Remove from discovered services
    std::lock_guard<std::mutex> lock(impl_->discovered_mutex);
    for (auto it = impl_->discovered_services.begin(); it != impl_->discovered_services.end(); ) {
        if (it->second.service_name == service_name) {
            it = impl_->discovered_services.erase(it);
        } else {
            ++it;
        }
    }
}

void MeshNetworkManager::onDiscoveryError(const std::string& error) {
    if (impl_->callback) {
        impl_->callback->onError(-6, "Discovery error: " + error);
    }
}

} // namespace quantum_mesh

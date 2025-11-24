#pragma once

#include <string>
#include <vector>
#include <functional>
#include <memory>
#include <cstdint>

namespace quantum_mesh {

/**
 * @brief Callback interface for mDNS service discovery events
 */
class MdnsDiscoveryCallback {
public:
    virtual ~MdnsDiscoveryCallback() = default;
    
    /**
     * @brief Called when a new service is discovered
     * @param service_name The name of the discovered service
     * @param service_type The type of the discovered service (e.g., _quantum-mesh._tcp)
     * @param host_name The hostname of the device providing the service
     * @param address The IP address of the service
     * @param port The port number of the service
     * @param txt_records TXT records containing additional service metadata
     */
    virtual void onServiceDiscovered(
        const std::string& service_name,
        const std::string& service_type,
        const std::string& host_name,
        const std::string& address,
        uint16_t port,
        const std::vector<std::pair<std::string, std::string>>& txt_records
    ) = 0;
    
    /**
     * @brief Called when a service is removed
     * @param service_name The name of the removed service
     * @param service_type The type of the removed service
     */
    virtual void onServiceRemoved(
        const std::string& service_name,
        const std::string& service_type
    ) = 0;
    
    /**
     * @brief Called when a discovery error occurs
     * @param error Error message
     */
    virtual void onDiscoveryError(const std::string& error) = 0;
};

/**
 * @brief Interface for mDNS service discovery
 * 
 * This class provides a platform-agnostic interface for mDNS service discovery,
 * allowing devices to discover and advertise services on the local network.
 */
class MdnsDiscovery {
public:
    virtual ~MdnsDiscovery() = default;
    
    /**
     * @brief Initialize the mDNS discovery service
     * @param callback Callback interface for discovery events
     * @return true if initialization was successful, false otherwise
     */
    virtual bool initialize(std::shared_ptr<MdnsDiscoveryCallback> callback) = 0;
    
    /**
     * @brief Start advertising a service
     * @param service_name The name of the service to advertise
     * @param service_type The type of the service (e.g., _quantum-mesh._tcp)
     * @param port The port number for the service
     * @param txt_records Optional TXT records to include with the service
     * @return true if the service was successfully advertised, false otherwise
     */
    virtual bool startService(
        const std::string& service_name,
        const std::string& service_type,
        uint16_t port,
        const std::vector<std::pair<std::string, std::string>>& txt_records = {}
    ) = 0;
    
    /**
     * @brief Stop advertising a service
     * @param service_name The name of the service to stop advertising
     * @param service_type The type of the service
     */
    virtual void stopService(
        const std::string& service_name,
        const std::string& service_type
    ) = 0;
    
    /**
     * @brief Start discovering services of a specific type
     * @param service_type The type of services to discover (e.g., _quantum-mesh._tcp)
     * @return true if discovery was started successfully, false otherwise
     */
    virtual bool startDiscovery(const std::string& service_type) = 0;
    
    /**
     * @brief Stop discovering services
     * @param service_type The type of services to stop discovering
     */
    virtual void stopDiscovery(const std::string& service_type) = 0;
    
    /**
     * @brief Resolve a service to get its connection details
     * @param service_name The name of the service to resolve
     * @param service_type The type of the service
     * @param timeout_ms Maximum time to wait for resolution (in milliseconds)
     * @return true if the service was resolved successfully, false otherwise
     */
    virtual bool resolveService(
        const std::string& service_name,
        const std::string& service_type,
        uint32_t timeout_ms = 5000
    ) = 0;
    
    /**
     * @brief Get the local hostname
     * @return The local hostname, or an empty string if not available
     */
    virtual std::string getLocalHostname() const = 0;
    
    /**
     * @brief Check if mDNS is supported on this platform
     * @return true if supported, false otherwise
     */
    static bool isSupported();
    
    /**
     * @brief Create a platform-specific instance of MdnsDiscovery
     * @return A new MdnsDiscovery instance, or nullptr if not supported
     */
    static std::unique_ptr<MdnsDiscovery> create();
};

} // namespace quantum_mesh

#pragma once

#include "quantum_mesh/discovery/mdns_discovery.hpp"
#include <jni.h>
#include <string>
#include <memory>
#include <mutex>
#include <unordered_map>

namespace quantum_mesh {

/**
 * @brief Android implementation of mDNS service discovery using JNI
 */
class AndroidMdnsDiscovery : public MdnsDiscovery {
public:
    AndroidMdnsDiscovery();
    ~AndroidMdnsDiscovery() override;
    
    // Prevent copying and moving
    AndroidMdnsDiscovery(const AndroidMdnsDiscovery&) = delete;
    AndroidMdnsDiscovery& operator=(const AndroidMdnsDiscovery&) = delete;
    AndroidMdnsDiscovery(AndroidMdnsDiscovery&&) = delete;
    AndroidMdnsDiscovery& operator=(AndroidMdnsDiscovery&&) = delete;
    
    // MdnsDiscovery interface
    bool initialize(std::shared_ptr<MdnsDiscoveryCallback> callback) override;
    bool startService(
        const std::string& service_name,
        const std::string& service_type,
        uint16_t port,
        const std::vector<std::pair<std::string, std::string>>& txt_records = {}
    ) override;
    void stopService(
        const std::string& service_name,
        const std::string& service_type
    ) override;
    bool startDiscovery(const std::string& service_type) override;
    void stopDiscovery(const std::string& service_type) override;
    bool resolveService(
        const std::string& service_name,
        const std::string& service_type,
        uint32_t timeout_ms = 5000
    ) override;
    std::string getLocalHostname() const override;
    
    /**
     * @brief Called from JNI when a service is discovered
     */
    void onServiceDiscovered(
        const std::string& service_name,
        const std::string& service_type,
        const std::string& host_name,
        const std::string& address,
        uint16_t port,
        const std::vector<std::pair<std::string, std::string>>& txt_records
    );
    
    /**
     * @brief Called from JNI when a service is lost
     */
    void onServiceLost(
        const std::string& service_name,
        const std::string& service_type
    );
    
    /**
     * @brief Called from JNI when a service resolution is complete
     */
    void onServiceResolved(
        const std::string& service_name,
        const std::string& service_type,
        const std::string& host_name,
        const std::string& address,
        uint16_t port,
        const std::vector<std::pair<std::string, std::string>>& txt_records
    );
    
    /**
     * @brief Called from JNI when a discovery error occurs
     */
    void onDiscoveryError(
        const std::string& service_type,
        const std::string& error_message
    );
    
private:
    class Impl;
    std::unique_ptr<Impl> impl_;
    std::shared_ptr<MdnsDiscoveryCallback> callback_;
    mutable std::mutex mutex_;
    
    // Map of service types to their discovery state
    std::unordered_map<std::string, bool> discovery_states_;
    
    // JNI references
    static JavaVM* jvm_;
    static jclass jni_class_;
    static jmethodID jni_constructor_;
    static jmethodID jni_start_discovery_;
    static jmethodID jni_stop_discovery_;
    static jmethodID jni_register_service_;
    static jmethodID jni_unregister_service_;
    static jmethodID jni_resolve_service_;
    
    // Initialize JNI references
    static bool initializeJni(JNIEnv* env);
    
    // Helper to get JNI environment
    JNIEnv* getJniEnv() const;
};

} // namespace quantum_mesh

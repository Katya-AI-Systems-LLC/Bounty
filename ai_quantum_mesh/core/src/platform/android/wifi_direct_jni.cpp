#include "platform/android/android_wifi_direct.hpp"
#include <jni.h>
#include <android/log.h>
#include <string>
#include <memory>
#include <vector>
#include <mutex>
#include <unordered_map>

#define LOG_TAG "QuantumMeshWifiDirect"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define LOGW(...) __android_log_print(ANDROID_LOG_WARN, LOG_TAG, __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, __VA_ARGS__)
#define LOGD(...) __android_log_print(ANDROID_LOG_DEBUG, LOG_TAG, __VA_ARGS__)

namespace quantum_mesh {

// Global JNI references
static JavaVM* g_vm = nullptr;
static jclass g_wifi_direct_class = nullptr;
static jmethodID g_on_peer_discovered_method = nullptr;
static jmethodID g_on_discovery_failure_method = nullptr;
static jmethodID g_on_connection_success_method = nullptr;
static jmethodID g_on_connection_failure_method = nullptr;
static jmethodID g_on_data_received_method = nullptr;
static jmethodID g_on_disconnected_method = nullptr;

// Global instance of the callback
static std::shared_ptr<WifiDirectCallback> g_callback = nullptr;
static std::mutex g_callback_mutex;

// JNI method stubs
#ifdef __cplusplus
extern "C" {
#endif

JNIEXPORT jint JNI_OnLoad(JavaVM* vm, void* /*reserved*/) {
    JNIEnv* env;
    g_vm = vm;
    
    if (vm->GetEnv(reinterpret_cast<void**>(&env), JNI_VERSION_1_6) != JNI_OK) {
        return JNI_ERR;
    }
    
    // Find and cache the Java class and method IDs
    jclass local_wifi_direct_class = env->FindClass("com/aiquantummesh/core/WifiDirectManager");
    if (!local_wifi_direct_class) {
        LOGE("Failed to find WifiDirectManager class");
        return JNI_ERR;
    }
    
    // Create a global reference to the class
    g_wifi_direct_class = static_cast<jclass>(env->NewGlobalRef(local_wifi_direct_class));
    env->DeleteLocalRef(local_wifi_direct_class);
    
    // Get method IDs
    g_on_peer_discovered_method = env->GetStaticMethodID(
        g_wifi_direct_class, "onNativePeerDiscovered", "(Ljava/lang/String;Ljava/lang/String;)V");
    g_on_discovery_failure_method = env->GetStaticMethodID(
        g_wifi_direct_class, "onNativeDiscoveryFailure", "(Ljava/lang/String;)V");
    g_on_connection_success_method = env->GetStaticMethodID(
        g_wifi_direct_class, "onNativeConnectionSuccess", "(Ljava/lang/String;Ljava/lang/String;Z)V");
    g_on_connection_failure_method = env->GetStaticMethodID(
        g_wifi_direct_class, "onNativeConnectionFailure", "(Ljava/lang/String;Ljava/lang/String;)V");
    g_on_data_received_method = env->GetStaticMethodID(
        g_wifi_direct_class, "onNativeDataReceived", "(Ljava/lang/String;[B)V");
    g_on_disconnected_method = env->GetStaticMethodID(
        g_wifi_direct_class, "onNativeDisconnected", "(Ljava/lang/String;)V");
    
    if (!g_on_peer_discovered_method || !g_on_discovery_failure_method ||
        !g_on_connection_success_method || !g_on_connection_failure_method ||
        !g_on_data_received_method || !g_on_disconnected_method) {
        LOGE("Failed to get method IDs");
        return JNI_ERR;
    }
    
    return JNI_VERSION_1_6;
}

JNIEXPORT void JNI_OnUnload(JavaVM* vm, void* /*reserved*/) {
    JNIEnv* env;
    if (vm->GetEnv(reinterpret_cast<void**>(&env), JNI_VERSION_1_6) != JNI_OK) {
        return;
    }
    
    // Delete global references
    if (g_wifi_direct_class) {
        env->DeleteGlobalRef(g_wifi_direct_class);
        g_wifi_direct_class = nullptr;
    }
    
    g_vm = nullptr;
}

// Called from Java when a peer is discovered
JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_WifiDirectManager_nativeOnPeerDiscovered(
    JNIEnv* env, jclass /*clazz*/, jstring j_device_address, jstring j_device_name) {
    std::lock_guard<std::mutex> lock(g_callback_mutex);
    if (!g_callback) {
        LOGW("No callback registered for peer discovery");
        return;
    }
    
    const char* device_address = env->GetStringUTFChars(j_device_address, nullptr);
    const char* device_name = env->GetStringUTFChars(j_device_name, nullptr);
    
    if (device_address && device_name) {
        g_callback->onDeviceDiscovered(device_address, device_name);
    }
    
    if (device_address) env->ReleaseStringUTFChars(j_device_address, device_address);
    if (device_name) env->ReleaseStringUTFChars(j_device_name, device_name);
}

// Called from Java when discovery fails
JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_WifiDirectManager_nativeOnDiscoveryFailure(
    JNIEnv* env, jclass /*clazz*/, jstring j_reason) {
    std::lock_guard<std::mutex> lock(g_callback_mutex);
    if (!g_callback) {
        LOGW("No callback registered for discovery failure");
        return;
    }
    
    const char* reason = env->GetStringUTFChars(j_reason, nullptr);
    if (reason) {
        g_callback->onDiscoveryFailure(reason);
        env->ReleaseStringUTFChars(j_reason, reason);
    }
}

// Called from Java when a connection is established
JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_WifiDirectManager_nativeOnConnectionSuccess(
    JNIEnv* env, jclass /*clazz*/, jstring j_device_address, jstring j_info, jboolean j_is_owner) {
    std::lock_guard<std::mutex> lock(g_callback_mutex);
    if (!g_callback) {
        LOGW("No callback registered for connection success");
        return;
    }
    
    const char* device_address = env->GetStringUTFChars(j_device_address, nullptr);
    const char* info = env->GetStringUTFChars(j_info, nullptr);
    
    if (device_address && info) {
        // Note: We're reusing the connection success callback for simplicity
        // In a real implementation, you might want to pass the is_owner flag as well
        g_callback->onConnectionSuccess(device_address, info);
    }
    
    if (device_address) env->ReleaseStringUTFChars(j_device_address, device_address);
    if (info) env->ReleaseStringUTFChars(j_info, info);
}

// Called from Java when a connection attempt fails
JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_WifiDirectManager_nativeOnConnectionFailure(
    JNIEnv* env, jclass /*clazz*/, jstring j_device_address, jstring j_reason) {
    std::lock_guard<std::mutex> lock(g_callback_mutex);
    if (!g_callback) {
        LOGW("No callback registered for connection failure");
        return;
    }
    
    const char* device_address = env->GetStringUTFChars(j_device_address, nullptr);
    const char* reason = env->GetStringUTFChars(j_reason, nullptr);
    
    if (device_address && reason) {
        g_callback->onConnectionFailure(device_address, reason);
    }
    
    if (device_address) env->ReleaseStringUTFChars(j_device_address, device_address);
    if (reason) env->ReleaseStringUTFChars(j_reason, reason);
}

// Called from Java when data is received
JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_WifiDirectManager_nativeOnDataReceived(
    JNIEnv* env, jclass /*clazz*/, jstring j_device_address, jbyteArray j_data) {
    std::lock_guard<std::mutex> lock(g_callback_mutex);
    if (!g_callback) {
        LOGW("No callback registered for data received");
        return;
    }
    
    const char* device_address = env->GetStringUTFChars(j_device_address, nullptr);
    
    if (device_address) {
        jsize length = env->GetArrayLength(j_data);
        std::vector<uint8_t> data(length);
        env->GetByteArrayRegion(j_data, 0, length, reinterpret_cast<jbyte*>(data.data()));
        
        g_callback->onDataReceived(device_address, data);
        env->ReleaseStringUTFChars(j_device_address, device_address);
    }
}

// Called from Java when a peer disconnects
JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_WifiDirectManager_nativeOnDisconnected(
    JNIEnv* env, jclass /*clazz*/, jstring j_device_address) {
    std::lock_guard<std::mutex> lock(g_callback_mutex);
    if (!g_callback) {
        LOGW("No callback registered for disconnection");
        return;
    }
    
    const char* device_address = env->GetStringUTFChars(j_device_address, nullptr);
    if (device_address) {
        g_callback->onDisconnected(device_address);
        env->ReleaseStringUTFChars(j_device_address, device_address);
    }
}

#ifdef __cplusplus
}
#endif

// Implementation of the AndroidWifiDirect class
class AndroidWifiDirect::Impl {
public:
    Impl() = default;
    ~Impl() = default;
    
    bool initialize(std::shared_ptr<WifiDirectCallback> callback) {
        std::lock_guard<std::mutex> lock(g_callback_mutex);
        g_callback = std::move(callback);
        return true;
    }
    
    void shutdown() {
        std::lock_guard<std::mutex> lock(g_callback_mutex);
        g_callback.reset();
    }
    
    // Other implementation methods would go here
    // These would make JNI calls to the Java implementation
    
private:
    // Implementation details
};

// AndroidWifiDirect implementation
AndroidWifiDirect::AndroidWifiDirect() : impl_(std::make_unique<Impl>()) {}
AndroidWifiDirect::~AndroidWifiDirect() = default;

bool AndroidWifiDirect::initialize(std::shared_ptr<WifiDirectCallback> callback) {
    if (!callback) {
        LOGE("Invalid callback provided");
        return false;
    }
    return impl_->initialize(std::move(callback));
}

void AndroidWifiDirect::shutdown() {
    impl_->shutdown();
}

// Stub implementations for the remaining methods
bool AndroidWifiDirect::discover_peers() { return false; }
void AndroidWifiDirect::stop_discovery() {}
bool AndroidWifiDirect::connect_to_peer(const std::string&) { return false; }
void AndroidWifiDirect::disconnect_peer(const std::string&) {}
bool AndroidWifiDirect::send_data(const std::string&, const std::vector<uint8_t>&) { return false; }
std::optional<AndroidWifiDirect::ConnectionInfo> AndroidWifiDirect::get_connection_info(const std::string&) const { return std::nullopt; }
std::vector<std::string> AndroidWifiDirect::get_connected_peers() const { return {}; }
bool AndroidWifiDirect::is_supported() { return false; }
bool AndroidWifiDirect::is_enabled() const { return false; }
std::string AndroidWifiDirect::get_local_address() const { return ""; }
std::string AndroidWifiDirect::get_local_name() const { return ""; }

// Private callback handlers
void AndroidWifiDirect::on_peer_discovered(const std::string&, const std::string&) {}
void AndroidWifiDirect::on_discovery_failed(const std::string&) {}
void AndroidWifiDirect::on_connection_success(const ConnectionInfo&) {}
void AndroidWifiDirect::on_connection_failed(const std::string&, const std::string&) {}
void AndroidWifiDirect::on_data_received(const std::string&, const std::vector<uint8_t>&) {}
void AndroidWifiDirect::on_disconnected(const std::string&) {}

} // namespace quantum_mesh

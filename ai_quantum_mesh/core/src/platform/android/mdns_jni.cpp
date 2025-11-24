#include "platform/android/android_mdns_discovery.hpp"
#include <jni.h>
#include <android/log.h>
#include <string>
#include <memory>
#include <vector>
#include <mutex>
#include <sstream>

#define LOG_TAG "QuantumMeshMDNS"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define LOGW(...) __android_log_print(ANDROID_LOG_WARN, LOG_TAG, __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, __VA_ARGS__)
#define LOGD(...) __android_log_print(ANDROID_LOG_DEBUG, LOG_TAG, __VA_ARGS__)

namespace quantum_mesh {

// Global JNI references
JavaVM* AndroidMdnsDiscovery::jvm_ = nullptr;
jclass AndroidMdnsDiscovery::jni_class_ = nullptr;
jmethodID AndroidMdnsDiscovery::jni_constructor_ = nullptr;
jmethodID AndroidMdnsDiscovery::jni_start_discovery_ = nullptr;
jmethodID AndroidMdnsDiscovery::jni_stop_discovery_ = nullptr;
jmethodID AndroidMdnsDiscovery::jni_register_service_ = nullptr;
jmethodID AndroidMdnsDiscovery::jni_unregister_service_ = nullptr;
jmethodID AndroidMdnsDiscovery::jni_resolve_service_ = nullptr;

// Global instance for callbacks
static std::weak_ptr<AndroidMdnsDiscovery> g_mdns_instance;
static std::mutex g_instance_mutex;

// JNI method stubs
#ifdef __cplusplus
extern "C" {
#endif

JNIEXPORT jint JNI_OnLoad(JavaVM* vm, void* /*reserved*/) {
    JNIEnv* env;
    
    if (vm->GetEnv(reinterpret_cast<void**>(&env), JNI_VERSION_1_6) != JNI_OK) {
        return JNI_ERR;
    }
    
    // Initialize JNI references
    if (!AndroidMdnsDiscovery::initializeJni(env)) {
        return JNI_ERR;
    }
    
    return JNI_VERSION_1_6;
}

JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_MdnsDiscovery_nativeOnServiceFound(
    JNIEnv* env, jobject /*thiz*/,
    jstring j_service_name,
    jstring j_service_type,
    jstring j_host_name,
    jstring j_address,
    jint j_port,
    jobjectArray j_txt_records) {
    
    std::lock_guard<std::mutex> lock(g_instance_mutex);
    auto instance = g_mdns_instance.lock();
    if (!instance) {
        LOGW("No active MDNS instance for service found callback");
        return;
    }
    
    // Convert Java strings to C++ strings
    const char* service_name = env->GetStringUTFChars(j_service_name, nullptr);
    const char* service_type = env->GetStringUTFChars(j_service_type, nullptr);
    const char* host_name = env->GetStringUTFChars(j_host_name, nullptr);
    const char* address = env->GetStringUTFChars(j_address, nullptr);
    
    // Convert TXT records
    std::vector<std::pair<std::string, std::string>> txt_records;
    if (j_txt_records) {
        jsize count = env->GetArrayLength(j_txt_records);
        for (jsize i = 0; i < count; i++) {
            jstring j_record = (jstring)env->GetObjectArrayElement(j_txt_records, i);
            const char* record = env->GetStringUTFChars(j_record, nullptr);
            if (record) {
                std::string record_str(record);
                size_t eq_pos = record_str.find('=');
                if (eq_pos != std::string::npos) {
                    txt_records.emplace_back(
                        record_str.substr(0, eq_pos),
                        record_str.substr(eq_pos + 1)
                    );
                }
                env->ReleaseStringUTFChars(j_record, record);
            }
            env->DeleteLocalRef(j_record);
        }
    }
    
    // Call the instance method
    instance->onServiceDiscovered(
        service_name ? service_name : "",
        service_type ? service_type : "",
        host_name ? host_name : "",
        address ? address : "",
        static_cast<uint16_t>(j_port),
        txt_records
    );
    
    // Release strings
    if (service_name) env->ReleaseStringUTFChars(j_service_name, service_name);
    if (service_type) env->ReleaseStringUTFChars(j_service_type, service_type);
    if (host_name) env->ReleaseStringUTFChars(j_host_name, host_name);
    if (address) env->ReleaseStringUTFChars(j_address, address);
}

JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_MdnsDiscovery_nativeOnServiceLost(
    JNIEnv* env, jobject /*thiz*/,
    jstring j_service_name,
    jstring j_service_type) {
    
    std::lock_guard<std::mutex> lock(g_instance_mutex);
    auto instance = g_mdns_instance.lock();
    if (!instance) {
        LOGW("No active MDNS instance for service lost callback");
        return;
    }
    
    const char* service_name = env->GetStringUTFChars(j_service_name, nullptr);
    const char* service_type = env->GetStringUTFChars(j_service_type, nullptr);
    
    instance->onServiceLost(
        service_name ? service_name : "",
        service_type ? service_type : ""
    );
    
    if (service_name) env->ReleaseStringUTFChars(j_service_name, service_name);
    if (service_type) env->ReleaseStringUTFChars(j_service_type, service_type);
}

JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_MdnsDiscovery_nativeOnServiceResolved(
    JNIEnv* env, jobject /*thiz*/,
    jstring j_service_name,
    jstring j_service_type,
    jstring j_host_name,
    jstring j_address,
    jint j_port,
    jobjectArray j_txt_records) {
    
    std::lock_guard<std::mutex> lock(g_instance_mutex);
    auto instance = g_mdns_instance.lock();
    if (!instance) {
        LOGW("No active MDNS instance for service resolved callback");
        return;
    }
    
    // Convert Java strings to C++ strings
    const char* service_name = env->GetStringUTFChars(j_service_name, nullptr);
    const char* service_type = env->GetStringUTFChars(j_service_type, nullptr);
    const char* host_name = env->GetStringUTFChars(j_host_name, nullptr);
    const char* address = env->GetStringUTFChars(j_address, nullptr);
    
    // Convert TXT records
    std::vector<std::pair<std::string, std::string>> txt_records;
    if (j_txt_records) {
        jsize count = env->GetArrayLength(j_txt_records);
        for (jsize i = 0; i < count; i++) {
            jstring j_record = (jstring)env->GetObjectArrayElement(j_txt_records, i);
            const char* record = env->GetStringUTFChars(j_record, nullptr);
            if (record) {
                std::string record_str(record);
                size_t eq_pos = record_str.find('=');
                if (eq_pos != std::string::npos) {
                    txt_records.emplace_back(
                        record_str.substr(0, eq_pos),
                        record_str.substr(eq_pos + 1)
                    );
                }
                env->ReleaseStringUTFChars(j_record, record);
            }
            env->DeleteLocalRef(j_record);
        }
    }
    
    // Call the instance method
    instance->onServiceResolved(
        service_name ? service_name : "",
        service_type ? service_type : "",
        host_name ? host_name : "",
        address ? address : "",
        static_cast<uint16_t>(j_port),
        txt_records
    );
    
    // Release strings
    if (service_name) env->ReleaseStringUTFChars(j_service_name, service_name);
    if (service_type) env->ReleaseStringUTFChars(j_service_type, service_type);
    if (host_name) env->ReleaseStringUTFChars(j_host_name, host_name);
    if (address) env->ReleaseStringUTFChars(j_address, address);
}

JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_MdnsDiscovery_nativeOnDiscoveryError(
    JNIEnv* env, jobject /*thiz*/,
    jstring j_service_type,
    jstring j_error_message) {
    
    std::lock_guard<std::mutex> lock(g_instance_mutex);
    auto instance = g_mdns_instance.lock();
    if (!instance) {
        LOGW("No active MDNS instance for discovery error callback");
        return;
    }
    
    const char* service_type = env->GetStringUTFChars(j_service_type, nullptr);
    const char* error_message = env->GetStringUTFChars(j_error_message, nullptr);
    
    instance->onDiscoveryError(
        service_type ? service_type : "",
        error_message ? error_message : "Unknown error"
    );
    
    if (service_type) env->ReleaseStringUTFChars(j_service_type, service_type);
    if (error_message) env->ReleaseStringUTFChars(j_error_message, error_message);
}

#ifdef __cplusplus
}
#endif

// AndroidMdnsDiscovery implementation
class AndroidMdnsDiscovery::Impl {
public:
    Impl() = default;
    ~Impl() = default;
    
    jobject createJavaInstance(JNIEnv* env) {
        return env->NewObject(
            AndroidMdnsDiscovery::jni_class_,
            AndroidMdnsDiscovery::jni_constructor_
        );
    }
    
    bool startDiscovery(JNIEnv* env, jobject obj, const std::string& service_type) {
        jstring j_service_type = env->NewStringUTF(service_type.c_str());
        jboolean result = env->CallBooleanMethod(
            obj,
            AndroidMdnsDiscovery::jni_start_discovery_,
            j_service_type
        );
        env->DeleteLocalRef(j_service_type);
        return result == JNI_TRUE;
    }
    
    void stopDiscovery(JNIEnv* env, jobject obj, const std::string& service_type) {
        jstring j_service_type = env->NewStringUTF(service_type.c_str());
        env->CallVoidMethod(
            obj,
            AndroidMdnsDiscovery::jni_stop_discovery_,
            j_service_type
        );
        env->DeleteLocalRef(j_service_type);
    }
    
    bool registerService(
        JNIEnv* env,
        jobject obj,
        const std::string& service_name,
        const std::string& service_type,
        uint16_t port,
        const std::vector<std::pair<std::string, std::string>>& txt_records
    ) {
        // Convert TXT records to Java array
        jobjectArray j_txt_records = nullptr;
        if (!txt_records.empty()) {
            jclass string_class = env->FindClass("java/lang/String");
            j_txt_records = env->NewObjectArray(
                static_cast<jsize>(txt_records.size()),
                string_class,
                nullptr
            );
            
            for (size_t i = 0; i < txt_records.size(); i++) {
                std::ostringstream record;
                record << txt_records[i].first << "=" << txt_records[i].second;
                jstring j_record = env->NewStringUTF(record.str().c_str());
                env->SetObjectArrayElement(j_txt_records, static_cast<jsize>(i), j_record);
                env->DeleteLocalRef(j_record);
            }
            
            env->DeleteLocalRef(string_class);
        }
        
        jstring j_service_name = env->NewStringUTF(service_name.c_str());
        jstring j_service_type = env->NewStringUTF(service_type.c_str());
        
        jboolean result = env->CallBooleanMethod(
            obj,
            AndroidMdnsDiscovery::jni_register_service_,
            j_service_name,
            j_service_type,
            static_cast<jint>(port),
            j_txt_records
        );
        
        // Clean up
        if (j_txt_records) {
            env->DeleteLocalRef(j_txt_records);
        }
        env->DeleteLocalRef(j_service_name);
        env->DeleteLocalRef(j_service_type);
        
        return result == JNI_TRUE;
    }
    
    void unregisterService(
        JNIEnv* env,
        jobject obj,
        const std::string& service_name,
        const std::string& service_type
    ) {
        jstring j_service_name = env->NewStringUTF(service_name.c_str());
        jstring j_service_type = env->NewStringUTF(service_type.c_str());
        
        env->CallVoidMethod(
            obj,
            AndroidMdnsDiscovery::jni_unregister_service_,
            j_service_name,
            j_service_type
        );
        
        env->DeleteLocalRef(j_service_name);
        env->DeleteLocalRef(j_service_type);
    }
    
    bool resolveService(
        JNIEnv* env,
        jobject obj,
        const std::string& service_name,
        const std::string& service_type,
        uint32_t timeout_ms
    ) {
        jstring j_service_name = env->NewStringUTF(service_name.c_str());
        jstring j_service_type = env->NewStringUTF(service_type.c_str());
        
        jboolean result = env->CallBooleanMethod(
            obj,
            AndroidMdnsDiscovery::jni_resolve_service_,
            j_service_name,
            j_service_type,
            static_cast<jint>(timeout_ms)
        );
        
        env->DeleteLocalRef(j_service_name);
        env->DeleteLocalRef(j_service_type);
        
        return result == JNI_TRUE;
    }
    
    std::string getLocalHostname(JNIEnv* env, jobject obj) {
        jclass cls = env->GetObjectClass(obj);
        jmethodID method = env->GetMethodID(cls, "getLocalHostname", "()Ljava/lang/String;");
        
        jstring j_hostname = (jstring)env->CallObjectMethod(obj, method);
        if (!j_hostname) {
            return "";
        }
        
        const char* hostname = env->GetStringUTFChars(j_hostname, nullptr);
        std::string result(hostname ? hostname : "");
        
        if (hostname) {
            env->ReleaseStringUTFChars(j_hostname, hostname);
        }
        
        env->DeleteLocalRef(j_hostname);
        return result;
    }
};

// Initialize JNI references
bool AndroidMdnsDiscovery::initializeJni(JNIEnv* env) {
    if (jni_class_ != nullptr) {
        return true; // Already initialized
    }
    
    // Find the Java class
    jclass local_class = env->FindClass("com/aiquantummesh/core/MdnsDiscovery");
    if (!local_class) {
        LOGE("Failed to find MdnsDiscovery class");
        return false;
    }
    
    // Create a global reference
    jni_class_ = static_cast<jclass>(env->NewGlobalRef(local_class));
    env->DeleteLocalRef(local_class);
    
    // Get method IDs
    jni_constructor_ = env->GetMethodID(jni_class_, "<init>", "()V");
    jni_start_discovery_ = env->GetMethodID(jni_class_, "startDiscovery", "(Ljava/lang/String;)Z");
    jni_stop_discovery_ = env->GetMethodID(jni_class_, "stopDiscovery", "(Ljava/lang/String;)V");
    jni_register_service_ = env->GetMethodID(
        jni_class_,
        "registerService",
        "(Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)Z"
    );
    jni_unregister_service_ = env->GetMethodID(
        jni_class_,
        "unregisterService",
        "(Ljava/lang/String;Ljava/lang/String;)V"
    );
    jni_resolve_service_ = env->GetMethodID(
        jni_class_,
        "resolveService",
        "(Ljava/lang/String;Ljava/lang/String;I)Z"
    );
    
    // Check if all methods were found
    if (!jni_constructor_ || !jni_start_discovery_ || !jni_stop_discovery_ ||
        !jni_register_service_ || !jni_unregister_service_ || !jni_resolve_service_) {
        LOGE("Failed to find one or more JNI methods");
        return false;
    }
    
    return true;
}

// Get JNI environment
JNIEnv* AndroidMdnsDiscovery::getJniEnv() const {
    if (!jvm_) {
        LOGE("JVM not initialized");
        return nullptr;
    }
    
    JNIEnv* env = nullptr;
    jint result = jvm_->GetEnv(reinterpret_cast<void**>(&env), JNI_VERSION_1_6);
    if (result == JNI_EDETACHED) {
        // Attach the current thread to the JVM
        JavaVMAttachArgs args = {JNI_VERSION_1_6, "QuantumMeshMDNS", nullptr};
        if (jvm_->AttachCurrentThread(&env, &args) != JNI_OK) {
            LOGE("Failed to attach thread to JVM");
            return nullptr;
        }
    } else if (result != JNI_OK) {
        LOGE("Failed to get JNI environment");
        return nullptr;
    }
    
    return env;
}

// AndroidMdnsDiscovery implementation
AndroidMdnsDiscovery::AndroidMdnsDiscovery() : impl_(std::make_unique<Impl>()) {
    // Store a weak reference to this instance for callbacks
    std::lock_guard<std::mutex> lock(g_instance_mutex);
    g_mdns_instance = shared_from_this();
}

AndroidMdnsDiscovery::~AndroidMdnsDiscovery() {
    // Clear the global instance reference
    std::lock_guard<std::mutex> lock(g_instance_mutex);
    if (g_mdns_instance.lock().get() == this) {
        g_mdns_instance.reset();
    }
}

bool AndroidMdnsDiscovery::initialize(std::shared_ptr<MdnsDiscoveryCallback> callback) {
    if (!callback) {
        LOGE("Invalid callback provided");
        return false;
    }
    
    std::lock_guard<std::mutex> lock(mutex_);
    callback_ = std::move(callback);
    return true;
}

bool AndroidMdnsDiscovery::startService(
    const std::string& service_name,
    const std::string& service_type,
    uint16_t port,
    const std::vector<std::pair<std::string, std::string>>& txt_records
) {
    JNIEnv* env = getJniEnv();
    if (!env) {
        LOGE("Failed to get JNI environment");
        return false;
    }
    
    jobject obj = impl_->createJavaInstance(env);
    if (!obj) {
        LOGE("Failed to create Java MdnsDiscovery instance");
        return false;
    }
    
    bool result = impl_->registerService(env, obj, service_name, service_type, port, txt_records);
    env->DeleteLocalRef(obj);
    
    return result;
}

void AndroidMdnsDiscovery::stopService(
    const std::string& service_name,
    const std::string& service_type
) {
    JNIEnv* env = getJniEnv();
    if (!env) {
        LOGE("Failed to get JNI environment");
        return;
    }
    
    jobject obj = impl_->createJavaInstance(env);
    if (!obj) {
        LOGE("Failed to create Java MdnsDiscovery instance");
        return;
    }
    
    impl_->unregisterService(env, obj, service_name, service_type);
    env->DeleteLocalRef(obj);
}

bool AndroidMdnsDiscovery::startDiscovery(const std::string& service_type) {
    std::lock_guard<std::mutex> lock(mutex_);
    
    JNIEnv* env = getJniEnv();
    if (!env) {
        LOGE("Failed to get JNI environment");
        return false;
    }
    
    jobject obj = impl_->createJavaInstance(env);
    if (!obj) {
        LOGE("Failed to create Java MdnsDiscovery instance");
        return false;
    }
    
    bool result = impl_->startDiscovery(env, obj, service_type);
    if (result) {
        discovery_states_[service_type] = true;
    }
    
    env->DeleteLocalRef(obj);
    return result;
}

void AndroidMdnsDiscovery::stopDiscovery(const std::string& service_type) {
    std::lock_guard<std::mutex> lock(mutex_);
    
    JNIEnv* env = getJniEnv();
    if (!env) {
        LOGE("Failed to get JNI environment");
        return;
    }
    
    jobject obj = impl_->createJavaInstance(env);
    if (!obj) {
        LOGE("Failed to create Java MdnsDiscovery instance");
        return;
    }
    
    impl_->stopDiscovery(env, obj, service_type);
    discovery_states_.erase(service_type);
    
    env->DeleteLocalRef(obj);
}

bool AndroidMdnsDiscovery::resolveService(
    const std::string& service_name,
    const std::string& service_type,
    uint32_t timeout_ms
) {
    JNIEnv* env = getJniEnv();
    if (!env) {
        LOGE("Failed to get JNI environment");
        return false;
    }
    
    jobject obj = impl_->createJavaInstance(env);
    if (!obj) {
        LOGE("Failed to create Java MdnsDiscovery instance");
        return false;
    }
    
    bool result = impl_->resolveService(env, obj, service_name, service_type, timeout_ms);
    env->DeleteLocalRef(obj);
    
    return result;
}

std::string AndroidMdnsDiscovery::getLocalHostname() const {
    JNIEnv* env = getJniEnv();
    if (!env) {
        LOGE("Failed to get JNI environment");
        return "";
    }
    
    jobject obj = impl_->createJavaInstance(env);
    if (!obj) {
        LOGE("Failed to create Java MdnsDiscovery instance");
        return "";
    }
    
    std::string hostname = impl_->getLocalHostname(env, obj);
    env->DeleteLocalRef(obj);
    
    return hostname;
}

// Callback implementations
void AndroidMdnsDiscovery::onServiceDiscovered(
    const std::string& service_name,
    const std::string& service_type,
    const std::string& host_name,
    const std::string& address,
    uint16_t port,
    const std::vector<std::pair<std::string, std::string>>& txt_records
) {
    std::lock_guard<std::mutex> lock(mutex_);
    if (callback_) {
        callback_->onServiceDiscovered(
            service_name,
            service_type,
            host_name,
            address,
            port,
            txt_records
        );
    }
}

void AndroidMdnsDiscovery::onServiceLost(
    const std::string& service_name,
    const std::string& service_type
) {
    std::lock_guard<std::mutex> lock(mutex_);
    if (callback_) {
        callback_->onServiceRemoved(service_name, service_type);
    }
}

void AndroidMdnsDiscovery::onServiceResolved(
    const std::string& service_name,
    const std::string& service_type,
    const std::string& host_name,
    const std::string& address,
    uint16_t port,
    const std::vector<std::pair<std::string, std::string>>& txt_records
) {
    // For simplicity, we'll treat service resolution the same as discovery
    // In a real implementation, you might want to handle this differently
    onServiceDiscovered(service_name, service_type, host_name, address, port, txt_records);
}

void AndroidMdnsDiscovery::onDiscoveryError(
    const std::string& service_type,
    const std::string& error_message
) {
    std::lock_guard<std::mutex> lock(mutex_);
    if (callback_) {
        callback_->onDiscoveryError("[" + service_type + "] " + error_message);
    }
}

// Static factory method
std::unique_ptr<MdnsDiscovery> MdnsDiscovery::create() {
    return std::make_unique<AndroidMdnsDiscovery>();
}

// Static method to check if mDNS is supported
bool MdnsDiscovery::isSupported() {
    // On Android, mDNS is supported through NSD (Network Service Discovery) API
    // which is available since API level 16 (Android 4.1)
    return true;
}

} // namespace quantum_mesh

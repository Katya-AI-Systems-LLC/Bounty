#include "platform/android/android_bluetooth_le.hpp"
#include <jni.h>
#include <android/log.h>
#include <string>
#include <vector>

#define LOG_TAG "QuantumMeshJNI"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, __VA_ARGS__)

namespace quantum_mesh {

// Global JNI references
static JavaVM* g_vm = nullptr;
static jclass g_bluetooth_le_class = nullptr;
static jmethodID g_on_data_received_method = nullptr;
static jmethodID g_on_device_connected_method = nullptr;
static jmethodID g_on_device_disconnected_method = nullptr;

// Native callback functions
extern "C" {

JNIEXPORT jint JNI_OnLoad(JavaVM* vm, void* /*reserved*/) {
    JNIEnv* env;
    g_vm = vm;
    
    if (vm->GetEnv(reinterpret_cast<void**>(&env), JNI_VERSION_1_6) != JNI_OK) {
        return JNI_ERR;
    }
    
    // Find and cache the Java class and method IDs
    jclass local_bluetooth_le_class = env->FindClass("com/aiquantummesh/core/BluetoothLEService");
    if (!local_bluetooth_le_class) {
        LOGE("Failed to find BluetoothLEService class");
        return JNI_ERR;
    }
    
    // Create a global reference to the class
    g_bluetooth_le_class = static_cast<jclass>(env->NewGlobalRef(local_bluetooth_le_class));
    env->DeleteLocalRef(local_bluetooth_le_class);
    
    // Get method IDs
    g_on_data_received_method = env->GetStaticMethodID(
        g_bluetooth_le_class, "onDataReceived", "([B)V");
    g_on_device_connected_method = env->GetStaticMethodID(
        g_bluetooth_le_class, "onDeviceConnected", "(Ljava/lang/String;)V");
    g_on_device_disconnected_method = env->GetStaticMethodID(
        g_bluetooth_le_class, "onDeviceDisconnected", "(Ljava/lang/String;)V");
    
    if (!g_on_data_received_method || !g_on_device_connected_method || !g_on_device_disconnected_method) {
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
    if (g_bluetooth_le_class) {
        env->DeleteGlobalRef(g_bluetooth_le_class);
        g_bluetooth_le_class = nullptr;
    }
    
    g_vm = nullptr;
}

// Called from Java when data is received from a BLE device
JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_BluetoothLEService_nativeOnDataReceived(JNIEnv* env, jclass /*clazz*/, jbyteArray data) {
    if (!g_on_data_received_method) {
        LOGE("Native method not initialized");
        return;
    }
    
    // Convert the received data to a C++ vector
    jsize length = env->GetArrayLength(data);
    std::vector<uint8_t> buffer(length);
    env->GetByteArrayRegion(data, 0, length, reinterpret_cast<jbyte*>(buffer.data()));
    
    // Forward the data to the C++ implementation
    // Note: This is a simplified example. In a real implementation, you would
    // have a way to route this to the appropriate AndroidBluetoothLE instance.
    // For now, we'll just log it.
    LOGI("Received %d bytes of data", static_cast<int>(buffer.size()));
}

// Called from Java when a BLE device is connected
JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_BluetoothLEService_nativeOnDeviceConnected(JNIEnv* env, jclass /*clazz*/, jstring device_address) {
    if (!g_on_device_connected_method) {
        LOGE("Native method not initialized");
        return;
    }
    
    const char* address = env->GetStringUTFChars(device_address, nullptr);
    if (!address) {
        LOGE("Failed to get device address");
        return;
    }
    
    LOGI("Device connected: %s", address);
    env->ReleaseStringUTFChars(device_address, address);
}

// Called from Java when a BLE device is disconnected
JNIEXPORT void JNICALL
Java_com_aiquantummesh_core_BluetoothLEService_nativeOnDeviceDisconnected(JNIEnv* env, jclass /*clazz*/, jstring device_address) {
    if (!g_on_device_disconnected_method) {
        LOGE("Native method not initialized");
        return;
    }
    
    const char* address = env->GetStringUTFChars(device_address, nullptr);
    if (!address) {
        LOGE("Failed to get device address");
        return;
    }
    
    LOGI("Device disconnected: %s", address);
    env->ReleaseStringUTFChars(device_address, address);
}

} // extern "C"

} // namespace quantum_mesh

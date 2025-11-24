#pragma once

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

namespace quantum_mesh {

/**
 * @brief Android-specific implementation of Bluetooth Low Energy (BLE) functionality
 * 
 * This class provides the platform-specific implementation of BLE for Android,
 * handling device discovery, connection management, and data transmission.
 */
class AndroidBluetoothLE {
public:
    AndroidBluetoothLE();
    ~AndroidBluetoothLE();

    // Prevent copying and moving
    AndroidBluetoothLE(const AndroidBluetoothLE&) = delete;
    AndroidBluetoothLE& operator=(const AndroidBluetoothLE&) = delete;
    AndroidBluetoothLE(AndroidBluetoothLE&&) = delete;
    AndroidBluetoothLE& operator=(AndroidBluetoothLE&&) = delete;

    /**
     * @brief Initialize the BLE stack
     * @return true if initialization was successful, false otherwise
     */
    bool initialize();

    /**
     * @brief Shutdown the BLE stack and release resources
     */
    void shutdown();

    /**
     * @brief Start advertising this device as connectable
     * @param device_name The name to advertise
     * @param service_uuid The UUID of the service to advertise
     * @return true if advertising started successfully, false otherwise
     */
    bool start_advertising(const std::string& device_name, const std::vector<uint8_t>& service_uuid);

    /**
     * @brief Stop advertising this device
     */
    void stop_advertising();

    /**
     * @brief Start scanning for nearby BLE devices
     * @return true if scanning started successfully, false otherwise
     */
    bool start_scan();

    /**
     * @brief Stop scanning for BLE devices
     */
    void stop_scan();

    /**
     * @brief Connect to a BLE device
     * @param device_address The MAC address of the device to connect to
     * @return true if connection was initiated successfully, false otherwise
     */
    bool connect_to_device(const std::string& device_address);

    /**
     * @brief Send data to the connected device
     * @param data The data to send
     * @return true if the data was sent successfully, false otherwise
     */
    bool send_data(const std::vector<uint8_t>& data);

    /**
     * @brief Receive data from the connected device
     * @return The received data, or an empty vector if no data is available
     */
    std::vector<uint8_t> receive_data();

    /**
     * @brief Check if the BLE stack is initialized
     * @return true if initialized, false otherwise
     */
    bool is_initialized() const { return initialized_; }

    /**
     * @brief Check if the device is currently advertising
     * @return true if advertising, false otherwise
     */
    bool is_advertising() const { return is_advertising_; }

    /**
     * @brief Check if the device is currently scanning
     * @return true if scanning, false otherwise
     */
    bool is_scanning() const { return is_scanning_; }

    /**
     * @brief Check if the device is connected to another BLE device
     * @return true if connected, false otherwise
     */
    bool is_connected() const { return is_connected_; }

private:
    class Impl;
    std::unique_ptr<Impl> impl_;
    bool initialized_ = false;
    bool is_advertising_ = false;
    bool is_scanning_ = false;
    bool is_connected_ = false;
};

} // namespace quantum_mesh

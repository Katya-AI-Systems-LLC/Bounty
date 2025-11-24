package com.aiquantummesh.core

import android.bluetooth.*
import android.bluetooth.le.*
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.util.Log
import java.util.*

/**
 * Android service that handles Bluetooth Low Energy operations for the Quantum Mesh network.
 * This service manages BLE advertising, scanning, and connections.
 */
class BluetoothLEService(private val context: Context) {
    companion object {
        private const val TAG = "QuantumMeshBLE"
        private const val SERVICE_UUID = "6E400001-B5A3-F393-E0A9-E50E24DCCA9E"
        private const val CHARACTERISTIC_UUID = "6E400002-B5A3-F393-E0A9-E50E24DCCA9E"
        private const val SCAN_PERIOD: Long = 10000 // 10 seconds
        
        // Load the native library
        init {
            System.loadLibrary("quantum_mesh")
        }
        
        // Native methods
        private external fun nativeOnDataReceived(data: ByteArray)
        private external fun nativeOnDeviceConnected(deviceAddress: String)
        private external fun nativeOnDeviceDisconnected(deviceAddress: String)
        
        // Call these from C++
        @JvmStatic
        fun onDataReceived(data: ByteArray) {
            nativeOnDataReceived(data)
        }
        
        @JvmStatic
        fun onDeviceConnected(deviceAddress: String) {
            nativeOnDeviceConnected(deviceAddress)
        }
        
        @JvmStatic
        fun onDeviceDisconnected(deviceAddress: String) {
            nativeOnDeviceDisconnected(deviceAddress)
        }
    }
    
    private val bluetoothAdapter: BluetoothAdapter? by lazy {
        val bluetoothManager = context.getSystemService(Context.BLUETOOTH_SERVICE) as? BluetoothManager
        bluetoothManager?.adapter
    }
    
    private var bluetoothLeScanner: BluetoothLeScanner? = null
    private var bluetoothGatt: BluetoothGatt? = null
    private var gattServer: BluetoothGattServer? = null
    private var isAdvertising = false
    private var isScanning = false
    private val handler = Handler(Looper.getMainLooper())
    
    // Callback for BLE scan results
    private val leScanCallback = object : ScanCallback() {
        override fun onScanResult(callbackType: Int, result: ScanResult) {
            val device = result.device
            val rssi = result.rssi
            Log.d(TAG, "Found BLE device: ${device.address} (RSSI: $rssi)")
            
            // TODO: Implement device filtering and connection logic
        }
        
        override fun onScanFailed(errorCode: Int) {
            Log.e(TAG, "BLE scan failed with error: $errorCode")
            isScanning = false
        }
    }
    
    // GATT server callback
    private val gattServerCallback = object : BluetoothGattServerCallback() {
        override fun onConnectionStateChange(device: BluetoothDevice, status: Int, newState: Int) {
            super.onConnectionStateChange(device, status, newState)
            when (newState) {
                BluetoothProfile.STATE_CONNECTED -> {
                    Log.i(TAG, "Device connected: ${device.address}")
                    onDeviceConnected(device.address)
                }
                BluetoothProfile.STATE_DISCONNECTED -> {
                    Log.i(TAG, "Device disconnected: ${device.address}")
                    onDeviceDisconnected(device.address)
                }
            }
        }
        
        override fun onCharacteristicReadRequest(
            device: BluetoothDevice,
            requestId: Int,
            offset: Int,
            characteristic: BluetoothGattCharacteristic
        ) {
            super.onCharacteristicReadRequest(device, requestId, offset, characteristic)
            // Handle read requests from clients
            gattServer?.sendResponse(
                device,
                requestId,
                BluetoothGatt.GATT_SUCCESS,
                offset,
                characteristic.value
            )
        }
        
        override fun onCharacteristicWriteRequest(
            device: BluetoothDevice,
            requestId: Int,
            characteristic: BluetoothGattCharacteristic,
            preparedWrite: Boolean,
            responseNeeded: Boolean,
            offset: Int,
            value: ByteArray
        ) {
            super.onCharacteristicWriteRequest(
                device,
                requestId,
                characteristic,
                preparedWrite,
                responseNeeded,
                offset,
                value
            )
            
            if (responseNeeded) {
                gattServer?.sendResponse(
                    device,
                    requestId,
                    BluetoothGatt.GATT_SUCCESS,
                    offset,
                    value
                )
            }
            
            // Notify that data was received
            onDataReceived(value)
        }
    }
    
    // GATT client callback
    private val gattCallback = object : BluetoothGattCallback() {
        override fun onConnectionStateChange(gatt: BluetoothGatt, status: Int, newState: Int) {
            super.onConnectionStateChange(gatt, status, newState)
            when (newState) {
                BluetoothProfile.STATE_CONNECTED -> {
                    Log.i(TAG, "Connected to GATT server")
                    gatt.discoverServices()
                }
                BluetoothProfile.STATE_DISCONNECTED -> {
                    Log.i(TAG, "Disconnected from GATT server")
                    gatt.close()
                    bluetoothGatt = null
                }
            }
        }
        
        override fun onServicesDiscovered(gatt: BluetoothGatt, status: Int) {
            super.onServicesDiscovered(gatt, status)
            if (status == BluetoothGatt.GATT_SUCCESS) {
                Log.i(TAG, "Services discovered")
                // Enable notifications for the characteristic
                val service = gatt.getService(UUID.fromString(SERVICE_UUID))
                val characteristic = service?.getCharacteristic(UUID.fromString(CHARACTERISTIC_UUID))
                
                characteristic?.let { char ->
                    gatt.setCharacteristicNotification(char, true)
                    val descriptor = char.getDescriptor(
                        UUID.fromString("00002902-0000-1000-8000-00805f9b34fb")
                    )
                    descriptor.value = BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE
                    gatt.writeDescriptor(descriptor)
                }
            }
        }
        
        override fun onCharacteristicChanged(
            gatt: BluetoothGatt,
            characteristic: BluetoothGattCharacteristic
        ) {
            super.onCharacteristicChanged(gatt, characteristic)
            val value = characteristic.value
            if (value != null && value.isNotEmpty()) {
                onDataReceived(value)
            }
        }
    }
    
    /**
     * Check if BLE is supported on this device
     */
    fun isBluetoothLESupported(): Boolean {
        return context.packageManager.hasSystemFeature(PackageManager.FEATURE_BLUETOOTH_LE)
    }
    
    /**
     * Check if Bluetooth is enabled
     */
    fun isBluetoothEnabled(): Boolean {
        return bluetoothAdapter?.isEnabled == true
    }
    
    /**
     * Start BLE advertising
     */
    fun startAdvertising(deviceName: String): Boolean {
        if (isAdvertising) {
            Log.w(TAG, "Already advertising")
            return false
        }
        
        if (bluetoothAdapter == null) {
            Log.e(TAG, "Bluetooth not supported")
            return false
        }
        
        // Initialize GATT server if not already done
        if (gattServer == null) {
            val bluetoothManager = context.getSystemService(Context.BLUETOOTH_SERVICE) as BluetoothManager
            gattServer = bluetoothManager.openGattServer(context, gattServerCallback)
            
            // Add service with characteristics
            val service = BluetoothGattService(
                UUID.fromString(SERVICE_UUID),
                BluetoothGattService.SERVICE_TYPE_PRIMARY
            )
            
            val characteristic = BluetoothGattCharacteristic(
                UUID.fromString(CHARACTERISTIC_UUID),
                BluetoothGattCharacteristic.PROPERTY_READ or
                        BluetoothGattCharacteristic.PROPERTY_WRITE or
                        BluetoothGattCharacteristic.PROPERTY_NOTIFY,
                BluetoothGattCharacteristic.PERMISSION_READ or
                        BluetoothGattCharacteristic.PERMISSION_WRITE
            )
            
            val descriptor = BluetoothGattDescriptor(
                UUID.fromString("00002902-0000-1000-8000-00805f9b34fb"),
                BluetoothGattDescriptor.PERMISSION_WRITE
            )
            
            characteristic.addDescriptor(descriptor)
            service.addCharacteristic(characteristic)
            gattServer?.addService(service)
        }
        
        // Set up advertising
        val bluetoothLeAdvertiser = bluetoothAdapter?.bluetoothLeAdvertiser
        if (bluetoothLeAdvertiser == null) {
            Log.e(TAG, "Bluetooth LE Advertiser not supported")
            return false
        }
        
        val settings = AdvertiseSettings.Builder()
            .setAdvertiseMode(AdvertiseSettings.ADVERTISE_MODE_BALANCED)
            .setConnectable(true)
            .setTimeout(0)
            .setTxPowerLevel(AdvertiseSettings.ADVERTISE_TX_POWER_MEDIUM)
            .build()
        
        val data = AdvertiseData.Builder()
            .setIncludeDeviceName(true)
            .addServiceUuid(ParcelUuid(UUID.fromString(SERVICE_UUID)))
            .build()
        
        bluetoothLeAdvertiser.startAdvertising(settings, data, object : AdvertiseCallback() {
            override fun onStartSuccess(settingsInEffect: AdvertiseSettings) {
                super.onStartSuccess(settingsInEffect)
                isAdvertising = true
                Log.i(TAG, "BLE advertising started")
            }
            
            override fun onStartFailure(errorCode: Int) {
                super.onStartFailure(errorCode)
                isAdvertising = false
                Log.e(TAG, "Failed to start BLE advertising: $errorCode")
            }
        })
        
        return true
    }
    
    /**
     * Stop BLE advertising
     */
    fun stopAdvertising() {
        if (!isAdvertising) return
        
        bluetoothAdapter?.bluetoothLeAdvertiser?.stopAdvertising(object : AdvertiseCallback() {})
        isAdvertising = false
        Log.i(TAG, "BLE advertising stopped")
    }
    
    /**
     * Start BLE scanning
     */
    fun startScanning() {
        if (isScanning) {
            Log.w(TAG, "Already scanning")
            return
        }
        
        bluetoothLeScanner = bluetoothAdapter?.bluetoothLeScanner
        if (bluetoothLeScanner == null) {
            Log.e(TAG, "Bluetooth LE Scanner not available")
            return
        }
        
        val filters = mutableListOf<ScanFilter>()
        val settings = ScanSettings.Builder()
            .setScanMode(ScanSettings.SCAN_MODE_LOW_LATENCY)
            .build()
        
        bluetoothLeScanner?.startScan(filters, settings, leScanCallback)
        isScanning = true
        Log.i(TAG, "BLE scanning started")
        
        // Stop scanning after SCAN_PERIOD
        handler.postDelayed({
            stopScanning()
        }, SCAN_PERIOD)
    }
    
    /**
     * Stop BLE scanning
     */
    fun stopScanning() {
        if (!isScanning) return
        
        bluetoothLeScanner?.stopScan(leScanCallback)
        isScanning = false
        Log.i(TAG, "BLE scanning stopped")
    }
    
    /**
     * Connect to a BLE device
     */
    fun connectToDevice(deviceAddress: String): Boolean {
        val device = bluetoothAdapter?.getRemoteDevice(deviceAddress)
        if (device == null) {
            Log.e(TAG, "Device not found: $deviceAddress")
            return false
        }
        
        // Connect to the GATT server on the remote device
        bluetoothGatt = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            device.connectGatt(context, false, gattCallback, BluetoothDevice.TRANSPORT_LE)
        } else {
            device.connectGatt(context, false, gattCallback)
        }
        
        return bluetoothGatt != null
    }
    
    /**
     * Send data to the connected device
     */
    fun sendData(data: ByteArray): Boolean {
        val service = bluetoothGatt?.getService(UUID.fromString(SERVICE_UUID))
        val characteristic = service?.getCharacteristic(UUID.fromString(CHARACTERISTIC_UUID))
        
        return if (characteristic != null) {
            characteristic.value = data
            bluetoothGatt?.writeCharacteristic(characteristic) ?: false
        } else {
            false
        }
    }
    
    /**
     * Clean up resources
     */
    fun cleanup() {
        stopAdvertising()
        stopScanning()
        
        bluetoothGatt?.disconnect()
        bluetoothGatt?.close()
        bluetoothGatt = null
        
        gattServer?.close()
        gattServer = null
    }
}

package com.aiquantummesh.core

import android.Manifest
import android.annotation.SuppressLint
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.net.wifi.WpsInfo
import android.net.wifi.p2p.*
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.util.Log
import androidx.core.app.ActivityCompat
import java.io.IOException
import java.io.InputStream
import java.io.OutputStream
import java.net.InetSocketAddress
import java.net.ServerSocket
import java.net.Socket
import java.util.*
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors

/**
 * Manages Wi-Fi Direct functionality for the Quantum Mesh network.
 * Handles device discovery, connection management, and data transfer.
 */
@SuppressLint("MissingPermission") // Permissions are checked before calling methods
class WifiDirectManager private constructor(private val context: Context) {
    companion object {
        private const val TAG = "QuantumMeshWifiDirect"
        private const val PORT = 8888
        private const val BUFFER_SIZE = 1024
        
        @Volatile
        private var instance: WifiDirectManager? = null
        
        /**
         * Get the singleton instance of WifiDirectManager
         */
        fun getInstance(context: Context): WifiDirectManager {
            return instance ?: synchronized(this) {
                instance ?: WifiDirectManager(context.applicationContext).also { instance = it }
            }
        }
        
        // Load the native library
        init {
            System.loadLibrary("quantum_mesh")
        }
        
        // Native methods
        private external fun nativeOnPeerDiscovered(deviceAddress: String, deviceName: String)
        private external fun nativeOnDiscoveryFailure(reason: String)
        private external fun nativeOnConnectionSuccess(deviceAddress: String, info: String, isOwner: Boolean)
        private external fun nativeOnConnectionFailure(deviceAddress: String, reason: String)
        private external fun nativeOnDataReceived(deviceAddress: String, data: ByteArray)
        private external fun nativeOnDisconnected(deviceAddress: String)
        
        // Called from native code
        @JvmStatic
        fun onNativePeerDiscovered(deviceAddress: String, deviceName: String) {
            nativeOnPeerDiscovered(deviceAddress, deviceName)
        }
        
        @JvmStatic
        fun onNativeDiscoveryFailure(reason: String) {
            nativeOnDiscoveryFailure(reason)
        }
        
        @JvmStatic
        fun onNativeConnectionSuccess(deviceAddress: String, info: String, isOwner: Boolean) {
            nativeOnConnectionSuccess(deviceAddress, info, isOwner)
        }
        
        @JvmStatic
        fun onNativeConnectionFailure(deviceAddress: String, reason: String) {
            nativeOnConnectionFailure(deviceAddress, reason)
        }
        
        @JvmStatic
        fun onNativeDataReceived(deviceAddress: String, data: ByteArray) {
            nativeOnDataReceived(deviceAddress, data)
        }
        
        @JvmStatic
        fun onNativeDisconnected(deviceAddress: String) {
            nativeOnDisconnected(deviceAddress)
        }
    }
    
    private val wifiP2pManager: WifiP2pManager by lazy {
        context.getSystemService(Context.WIFI_P2P_SERVICE) as WifiP2pManager
    }
    
    private var channel: WifiP2pManager.Channel? = null
    private var isDiscovering = false
    private var isConnected = false
    private var isServer = false
    private var serverSocket: ServerSocket? = null
    private var clientSocket: Socket? = null
    private var inputStream: InputStream? = null
    private var outputStream: OutputStream? = null
    private val executor: ExecutorService = Executors.newSingleThreadExecutor()
    private val handler = Handler(Looper.getMainLooper())
    private val peers = mutableMapOf<String, WifiP2pDevice>()
    private var connectionInfoListener: WifiP2pManager.ConnectionInfoListener? = null
    private var peerListListener: WifiP2pManager.PeerListListener? = null
    
    private val intentFilter = IntentFilter().apply {
        addAction(WifiP2pManager.WIFI_P2P_STATE_CHANGED_ACTION)
        addAction(WifiP2pManager.WIFI_P2P_PEERS_CHANGED_ACTION)
        addAction(WifiP2pManager.WIFI_P2P_CONNECTION_CHANGED_ACTION)
        addAction(WifiP2pManager.WIFI_P2P_THIS_DEVICE_CHANGED_ACTION)
    }
    
    private val receiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            when (intent.action) {
                WifiP2pManager.WIFI_P2P_STATE_CHANGED_ACTION -> {
                    val state = intent.getIntExtra(WifiP2pManager.EXTRA_WIFI_STATE, -1)
                    if (state == WifiP2pManager.WIFI_P2P_STATE_DISABLED) {
                        Log.w(TAG, "Wi-Fi Direct is not enabled")
                        nativeOnDiscoveryFailure("Wi-Fi Direct is not enabled")
                    }
                }
                WifiP2pManager.WIFI_P2P_PEERS_CHANGED_ACTION -> {
                    wifiP2pManager.requestPeers(channel) { peerList ->
                        peerList?.deviceList?.let { deviceList ->
                            peers.clear()
                            for (device in deviceList) {
                                peers[device.deviceAddress] = device
                                nativeOnPeerDiscovered(device.deviceAddress, device.deviceName)
                            }
                        }
                    }
                }
                WifiP2pManager.WIFI_P2P_CONNECTION_CHANGED_ACTION -> {
                    val networkInfo = intent.getParcelableExtra<android.net.NetworkInfo>(WifiP2pManager.EXTRA_NETWORK_INFO)
                    networkInfo?.let {
                        if (it.isConnected) {
                            // Connected with the other device, request connection info to find group owner IP
                            wifiP2pManager.requestConnectionInfo(channel, connectionInfoListener)
                        } else {
                            // Connection was lost
                            isConnected = false
                            cleanupConnection()
                            nativeOnDisconnected("")
                        }
                    }
                }
            }
        }
    }
    
    init {
        initialize()
    }
    
    /**
     * Initialize the Wi-Fi Direct manager
     */
    private fun initialize() {
        channel = wifiP2pManager.initialize(context, Looper.getMainLooper(), null)
        
        // Set up connection info listener
        connectionInfoListener = WifiP2pManager.ConnectionInfoListener { info ->
            val groupOwnerAddress = info.groupOwnerAddress.hostAddress
            
            if (info.groupFormed && info.isGroupOwner) {
                // Start server socket
                isServer = true
                startServerSocket()
                nativeOnConnectionSuccess(
                    info.groupOwnerAddress.hostAddress ?: "",
                    "Group Owner: $groupOwnerAddress",
                    true
                )
            } else if (info.groupFormed) {
                // Connect to group owner as client
                isServer = false
                connectToServer(groupOwnerAddress)
                nativeOnConnectionSuccess(
                    info.groupOwnerAddress.hostAddress ?: "",
                    "Connected to: $groupOwnerAddress",
                    false
                )
            }
        }
        
        // Set up peer list listener
        peerListListener = WifiP2pManager.PeerListListener { peerList ->
            peers.clear()
            for (device in peerList.deviceList) {
                peers[device.deviceAddress] = device
                nativeOnPeerDiscovered(device.deviceAddress, device.deviceName)
            }
        }
        
        // Register for broadcasts
        context.registerReceiver(receiver, intentFilter)
    }
    
    /**
     * Start discovering nearby Wi-Fi Direct peers
     */
    fun discoverPeers() {
        if (!hasPermissions()) {
            Log.e(TAG, "Missing required permissions")
            nativeOnDiscoveryFailure("Missing required permissions")
            return
        }
        
        wifiP2pManager.discoverPeers(channel, object : WifiP2pManager.ActionListener {
            override fun onSuccess() {
                isDiscovering = true
                Log.d(TAG, "Discovery started successfully")
            }
            
            override fun onFailure(reason: Int) {
                isDiscovering = false
                val errorMsg = when (reason) {
                    WifiP2pManager.P2P_UNSUPPORTED -> "P2P is not supported on this device"
                    WifiP2pManager.BUSY -> "P2P is busy"
                    WifiP2pManager.ERROR -> "Error starting discovery"
                    else -> "Unknown error: $reason"
                }
                Log.e(TAG, "Discovery failed: $errorMsg")
                nativeOnDiscoveryFailure(errorMsg)
            }
        })
    }
    
    /**
     * Stop discovering peers
     */
    fun stopDiscovery() {
        if (isDiscovering) {
            wifiP2pManager.stopPeerDiscovery(channel, null)
            isDiscovering = false
            Log.d(TAG, "Discovery stopped")
        }
    }
    
    /**
     * Connect to a peer device
     */
    fun connectToPeer(deviceAddress: String) {
        if (!hasPermissions()) {
            Log.e(TAG, "Missing required permissions")
            nativeOnConnectionFailure(deviceAddress, "Missing required permissions")
            return
        }
        
        val device = peers[deviceAddress] ?: run {
            Log.e(TAG, "Device not found: $deviceAddress")
            nativeOnConnectionFailure(deviceAddress, "Device not found")
            return
        }
        
        val config = WifiP2pConfig().apply {
            deviceAddress = device.deviceAddress
            wps.setup = WpsInfo.PBC
        }
        
        wifiP2pManager.connect(channel, config, object : WifiP2pManager.ActionListener {
            override fun onSuccess() {
                Log.d(TAG, "Connection request sent to ${device.deviceName}")
            }
            
            override fun onFailure(reason: Int) {
                val errorMsg = when (reason) {
                    WifiP2pManager.P2P_UNSUPPORTED -> "P2P is not supported on this device"
                    WifiP2pManager.ERROR -> "Error connecting to device"
                    WifiP2pManager.BUSY -> "P2P is busy"
                    else -> "Unknown error: $reason"
                }
                Log.e(TAG, "Connection failed: $errorMsg")
                nativeOnConnectionFailure(deviceAddress, errorMsg)
            }
        })
    }
    
    /**
     * Disconnect from the current group
     */
    fun disconnect() {
        wifiP2pManager.removeGroup(channel, object : WifiP2pManager.ActionListener {
            override fun onSuccess() {
                Log.d(TAG, "Disconnected from group")
                isConnected = false
                cleanupConnection()
                nativeOnDisconnected("")
            }
            
            override fun onFailure(reason: Int) {
                Log.e(TAG, "Failed to disconnect: $reason")
            }
        })
    }
    
    /**
     * Send data to the connected peer
     */
    fun sendData(data: ByteArray): Boolean {
        return try {
            outputStream?.write(data)
            outputStream?.flush()
            true
        } catch (e: IOException) {
            Log.e(TAG, "Error sending data: ${e.message}")
            false
        }
    }
    
    /**
     * Clean up resources
     */
    fun cleanup() {
        try {
            stopDiscovery()
            disconnect()
            context.unregisterReceiver(receiver)
            executor.shutdown()
            cleanupConnection()
        } catch (e: Exception) {
            Log.e(TAG, "Error during cleanup: ${e.message}")
        }
    }
    
    /**
     * Start a server socket to listen for incoming connections
     */
    private fun startServerSocket() {
        executor.execute {
            try {
                serverSocket = ServerSocket(PORT).apply {
                    reuseAddress = true
                    soTimeout = 0
                }
                
                Log.d(TAG, "Server socket started on port $PORT")
                
                while (true) {
                    try {
                        val socket = serverSocket?.accept() ?: break
                        handleClientConnection(socket)
                    } catch (e: IOException) {
                        if (!serverSocket?.isClosed!!) {
                            Log.e(TAG, "Error accepting connection: ${e.message}")
                        }
                        break
                    }
                }
            } catch (e: IOException) {
                Log.e(TAG, "Failed to start server socket: ${e.message}")
                handler.post { nativeOnConnectionFailure("", "Failed to start server: ${e.message}") }
            }
        }
    }
    
    /**
     * Handle a new client connection
     */
    private fun handleClientConnection(socket: Socket) {
        try {
            inputStream = socket.getInputStream()
            outputStream = socket.getOutputStream()
            isConnected = true
            
            val buffer = ByteArray(BUFFER_SIZE)
            var bytesRead: Int
            
            while (isConnected) {
                try {
                    bytesRead = inputStream?.read(buffer) ?: -1
                    if (bytesRead == -1) {
                        // Connection lost
                        break
                    }
                    
                    val data = buffer.copyOf(bytesRead)
                    handler.post {
                        nativeOnDataReceived(socket.inetAddress.hostAddress ?: "", data)
                    }
                } catch (e: IOException) {
                    Log.e(TAG, "Error reading from socket: ${e.message}")
                    break
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error handling client connection: ${e.message}")
        } finally {
            cleanupConnection()
            handler.post { nativeOnDisconnected(socket.inetAddress.hostAddress ?: "") }
        }
    }
    
    /**
     * Connect to the server socket of the group owner
     */
    private fun connectToServer(hostAddress: String) {
        executor.execute {
            try {
                Socket().use { socket ->
                    socket.connect(InetSocketAddress(hostAddress, PORT), 5000)
                    clientSocket = socket
                    inputStream = socket.getInputStream()
                    outputStream = socket.getOutputStream()
                    isConnected = true
                    
                    val buffer = ByteArray(BUFFER_SIZE)
                    var bytesRead: Int
                    
                    while (isConnected) {
                        try {
                            bytesRead = inputStream?.read(buffer) ?: -1
                            if (bytesRead == -1) {
                                // Connection lost
                                break
                            }
                            
                            val data = buffer.copyOf(bytesRead)
                            handler.post {
                                nativeOnDataReceived(hostAddress, data)
                            }
                        } catch (e: IOException) {
                            Log.e(TAG, "Error reading from socket: ${e.message}")
                            break
                        }
                    }
                }
            } catch (e: Exception) {
                Log.e(TAG, "Error connecting to server: ${e.message}")
                handler.post { nativeOnConnectionFailure(hostAddress, "Connection failed: ${e.message}") }
            } finally {
                cleanupConnection()
                handler.post { nativeOnDisconnected(hostAddress) }
            }
        }
    }
    
    /**
     * Clean up connection resources
     */
    private fun cleanupConnection() {
        try {
            inputStream?.close()
            outputStream?.close()
            clientSocket?.close()
            serverSocket?.close()
        } catch (e: IOException) {
            Log.e(TAG, "Error closing socket: ${e.message}")
        } finally {
            inputStream = null
            outputStream = null
            clientSocket = null
            serverSocket = null
            isConnected = false
        }
    }
    
    /**
     * Check if required permissions are granted
     */
    private fun hasPermissions(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            ActivityCompat.checkSelfPermission(
                context,
                Manifest.permission.NEARBY_WIFI_DEVICES
            ) == PackageManager.PERMISSION_GRANTED &&
            ActivityCompat.checkSelfPermission(
                context,
                Manifest.permission.ACCESS_FINE_LOCATION
            ) == PackageManager.PERMISSION_GRANTED
        } else {
            ActivityCompat.checkSelfPermission(
                context,
                Manifest.permission.ACCESS_FINE_LOCATION
            ) == PackageManager.PERMISSION_GRANTED &&
            ActivityCompat.checkSelfPermission(
                context,
                Manifest.permission.ACCESS_WIFI_STATE
            ) == PackageManager.PERMISSION_GRANTED &&
            ActivityCompat.checkSelfPermission(
                context,
                Manifest.permission.CHANGE_WIFI_STATE
            ) == PackageManager.PERMISSION_GRANTED
        }
    }
}

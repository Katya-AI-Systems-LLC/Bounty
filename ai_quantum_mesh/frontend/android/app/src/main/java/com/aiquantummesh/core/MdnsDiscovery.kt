package com.aiquantummesh.core

import android.annotation.SuppressLint
import android.content.Context
import android.net.nsd.NsdManager
import android.net.nsd.NsdServiceInfo
import android.os.Build
import android.util.Log
import androidx.annotation.RequiresApi
import java.net.InetAddress
import java.net.NetworkInterface
import java.util.*
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.Executors
import java.util.concurrent.atomic.AtomicBoolean

/**
 * Android implementation of mDNS service discovery using NsdManager.
 * This class handles service registration, discovery, and resolution.
 */
@RequiresApi(Build.VERSION_CODES.JELLY_BEAN)
class MdnsDiscovery private constructor(private val context: Context) {
    companion object {
        private const val TAG = "QuantumMeshMDNS"
        private const val SERVICE_TYPE = "_quantum-mesh._tcp"
        private const val TXT_RECORD_VERSION = "1.0"
        
        @Volatile
        private var instance: MdnsDiscovery? = null
        
        /**
         * Get the singleton instance of MdnsDiscovery
         */
        fun getInstance(context: Context): MdnsDiscovery {
            return instance ?: synchronized(this) {
                instance ?: MdnsDiscovery(context.applicationContext).also { instance = it }
            }
        }
        
        // Load the native library
        init {
            System.loadLibrary("quantum_mesh")
        }
        
        // Native methods called from JNI
        @JvmStatic
        private external fun nativeOnServiceFound(
            serviceName: String,
            serviceType: String,
            hostName: String,
            address: String,
            port: Int,
            txtRecords: Array<String>
        )
        
        @JvmStatic
        private external fun nativeOnServiceLost(serviceName: String, serviceType: String)
        
        @JvmStatic
        private external fun nativeOnServiceResolved(
            serviceName: String,
            serviceType: String,
            hostName: String,
            address: String,
            port: Int,
            txtRecords: Array<String>
        )
        
        @JvmStatic
        private external fun nativeOnDiscoveryError(serviceType: String, errorMessage: String)
    }
    
    private val nsdManager: NsdManager = context.getSystemService(Context.NSD_SERVICE) as NsdManager
    private val discoveryListeners = ConcurrentHashMap<String, NsdManager.DiscoveryListener>()
    private val registeredServices = ConcurrentHashMap<String, NsdServiceInfo>()
    private val resolvedServices = ConcurrentHashMap<String, NsdServiceInfo>()
    private val executor = Executors.newSingleThreadExecutor()
    private val isInitialized = AtomicBoolean(false)
    
    /**
     * Initialize the mDNS discovery service
     */
    fun initialize() {
        if (isInitialized.getAndSet(true)) {
            Log.d(TAG, "mDNS discovery already initialized")
            return
        }
        Log.d(TAG, "Initializing mDNS discovery")
    }
    
    /**
     * Start discovering services of the specified type
     */
    @Synchronized
    fun startDiscovery(serviceType: String = SERVICE_TYPE): Boolean {
        if (discoveryListeners.containsKey(serviceType)) {
            Log.w(TAG, "Already discovering services of type: $serviceType")
            return true
        }
        
        val discoveryListener = object : NsdManager.DiscoveryListener {
            override fun onStartDiscoveryFailed(serviceType: String, errorCode: Int) {
                val error = when (errorCode) {
                    NsdManager.FAILURE_ALREADY_ACTIVE -> "Service discovery already active"
                    NsdManager.FAILURE_INTERNAL_ERROR -> "Internal error"
                    NsdManager.FAILURE_MAX_LIMIT -> "Maximum outstanding requests reached"
                    else -> "Unknown error: $errorCode"
                }
                Log.e(TAG, "Service discovery failed: $error")
                discoveryListeners.remove(serviceType)
                nativeOnDiscoveryError(serviceType, error)
            }
            
            override fun onStopDiscoveryFailed(serviceType: String, errorCode: Int) {
                Log.e(TAG, "Stop discovery failed: $errorCode")
                // Try to recover by removing the listener
                nsdManager.stopServiceDiscovery(this)
                discoveryListeners.remove(serviceType)
            }
            
            override fun onDiscoveryStarted(serviceType: String) {
                Log.d(TAG, "Service discovery started for: $serviceType")
            }
            
            override fun onDiscoveryStopped(serviceType: String) {
                Log.d(TAG, "Service discovery stopped for: $serviceType")
                discoveryListeners.remove(serviceType)
            }
            
            override fun onServiceFound(serviceInfo: NsdServiceInfo) {
                Log.d(TAG, "Service found: ${serviceInfo.serviceName}")
                // Resolve the service to get connection details
                nsdManager.resolveService(serviceInfo, createResolveListener(serviceInfo.serviceType))
            }
            
            override fun onServiceLost(serviceInfo: NsdServiceInfo) {
                Log.d(TAG, "Service lost: ${serviceInfo.serviceName}")
                resolvedServices.remove(serviceInfo.serviceName)
                executor.execute {
                    nativeOnServiceLost(serviceInfo.serviceName, serviceInfo.serviceType)
                }
            }
        }
        
        return try {
            nsdManager.discoverServices(
                serviceType,
                NsdManager.PROTOCOL_DNS_SD,
                discoveryListener
            )
            discoveryListeners[serviceType] = discoveryListener
            true
        } catch (e: Exception) {
            Log.e(TAG, "Failed to start discovery: ${e.message}", e)
            nativeOnDiscoveryError(serviceType, e.message ?: "Unknown error")
            false
        }
    }
    
    /**
     * Stop discovering services of the specified type
     */
    @Synchronized
    fun stopDiscovery(serviceType: String = SERVICE_TYPE) {
        val listener = discoveryListeners[serviceType] ?: return
        
        try {
            nsdManager.stopServiceDiscovery(listener)
            discoveryListeners.remove(serviceType)
            Log.d(TAG, "Stopped discovery for: $serviceType")
        } catch (e: Exception) {
            Log.e(TAG, "Error stopping discovery: ${e.message}", e)
            // Try to recover by removing the listener
            discoveryListeners.remove(serviceType)
        }
    }
    
    /**
     * Register a service for discovery by other devices
     */
    @Synchronized
    fun registerService(
        serviceName: String,
        serviceType: String = SERVICE_TYPE,
        port: Int,
        txtRecords: Map<String, String> = emptyMap()
    ): Boolean {
        val serviceInfo = NsdServiceInfo().apply {
            this.serviceName = serviceName
            this.serviceType = serviceType
            setPort(port)
            
            // Add standard TXT records
            val records = txtRecords.toMutableMap()
            records["version"] = TXT_RECORD_VERSION
            records["platform"] = "android"
            records["model"] = "${Build.MANUFACTURER} ${Build.MODEL}"
            
            // Set TXT records
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
                val attributes = records.mapValues { it.value.toByteArray() }
                setAttributes(attributes)
            }
        }
        
        return try {
            nsdManager.registerService(
                serviceInfo,
                NsdManager.PROTOCOL_DNS_SD,
                object : NsdManager.RegistrationListener {
                    override fun onServiceRegistered(registeredInfo: NsdServiceInfo) {
                        Log.d(TAG, "Service registered: ${registeredInfo.serviceName}")
                        registeredServices[serviceName] = registeredInfo
                    }
                    
                    override fun onRegistrationFailed(serviceInfo: NsdServiceInfo, errorCode: Int) {
                        val error = when (errorCode) {
                            NsdManager.FAILURE_ALREADY_ACTIVE -> "Service registration already active"
                            NsdManager.FAILURE_INTERNAL_ERROR -> "Internal error"
                            NsdManager.FAILURE_MAX_LIMIT -> "Maximum registrations reached"
                            else -> "Unknown error: $errorCode"
                        }
                        Log.e(TAG, "Service registration failed: $error")
                        registeredServices.remove(serviceName)
                    }
                    
                    override fun onServiceUnregistered(serviceInfo: NsdServiceInfo) {
                        Log.d(TAG, "Service unregistered: ${serviceInfo.serviceName}")
                        registeredServices.remove(serviceName)
                    }
                    
                    override fun onUnregistrationFailed(serviceInfo: NsdServiceInfo, errorCode: Int) {
                        Log.e(TAG, "Service unregistration failed: $errorCode")
                        // Try to recover by removing the service
                        registeredServices.remove(serviceName)
                    }
                }
            )
            true
        } catch (e: Exception) {
            Log.e(TAG, "Failed to register service: ${e.message}", e)
            false
        }
    }
    
    /**
     * Unregister a previously registered service
     */
    @Synchronized
    fun unregisterService(serviceName: String, serviceType: String = SERVICE_TYPE) {
        val serviceInfo = registeredServices[serviceName] ?: return
        
        try {
            nsdManager.unregisterService(object : NsdManager.RegistrationListener {
                override fun onServiceRegistered(registeredInfo: NsdServiceInfo) {}
                override fun onRegistrationFailed(serviceInfo: NsdServiceInfo, errorCode: Int) {}
                override fun onServiceUnregistered(serviceInfo: NsdServiceInfo) {
                    Log.d(TAG, "Service unregistered: ${serviceInfo.serviceName}")
                    registeredServices.remove(serviceName)
                }
                override fun onUnregistrationFailed(serviceInfo: NsdServiceInfo, errorCode: Int) {
                    Log.e(TAG, "Service unregistration failed: $errorCode")
                    registeredServices.remove(serviceName)
                }
            })
        } catch (e: Exception) {
            Log.e(TAG, "Error unregistering service: ${e.message}", e)
            registeredServices.remove(serviceName)
        }
    }
    
    /**
     * Resolve a discovered service to get its connection details
     */
    fun resolveService(serviceName: String, serviceType: String, timeoutMs: Int = 5000): Boolean {
        val serviceInfo = NsdServiceInfo().apply {
            this.serviceName = serviceName
            this.serviceType = serviceType
        }
        
        return try {
            nsdManager.resolveService(
                serviceInfo,
                createResolveListener(serviceType, timeoutMs)
            )
            true
        } catch (e: Exception) {
            Log.e(TAG, "Failed to resolve service: ${e.message}", e)
            false
        }
    }
    
    /**
     * Get the local hostname
     */
    fun getLocalHostname(): String {
        return try {
            // Try to get the device name first
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N_MR1) {
                return Build.MODEL
            }
            
            // Fall back to network interface name
            val networkInterface = NetworkInterface.getByInetAddress(getLocalIpAddress())
            networkInterface?.displayName ?: "unknown"
        } catch (e: Exception) {
            Log.e(TAG, "Error getting local hostname: ${e.message}", e)
            "android-device"
        }
    }
    
    /**
     * Get the local IP address
     */
    @SuppressLint("NewApi")
    private fun getLocalIpAddress(): InetAddress {
        return NetworkInterface.getNetworkInterfaces()
            .asSequence()
            .flatMap { it.inetAddresses.asSequence() }
            .firstOrNull { address ->
                !address.isLoopbackAddress && 
                !address.isLinkLocalAddress &&
                !address.isMulticastAddress &&
                address.hostAddress?.contains(":") == false
            } ?: InetAddress.getLocalHost()
    }
    
    /**
     * Create a resolve listener for service resolution
     */
    private fun createResolveListener(
        serviceType: String,
        timeoutMs: Int = 5000
    ): NsdManager.ResolveListener {
        return object : NsdManager.ResolveListener {
            private val isResolved = AtomicBoolean(false)
            
            init {
                // Set up a timeout for resolution
                executor.schedule({
                    if (isResolved.compareAndSet(false, true)) {
                        Log.w(TAG, "Service resolution timed out for: $serviceType")
                        nativeOnDiscoveryError(serviceType, "Resolution timeout after ${timeoutMs}ms")
                    }
                }, timeoutMs.toLong(), java.util.concurrent.TimeUnit.MILLISECONDS)
            }
            
            override fun onResolveFailed(serviceInfo: NsdServiceInfo, errorCode: Int) {
                if (isResolved.getAndSet(true)) {
                    return // Already handled
                }
                
                val error = when (errorCode) {
                    NsdManager.FAILURE_ALREADY_ACTIVE -> "Resolution already in progress"
                    NsdManager.FAILURE_INTERNAL_ERROR -> "Internal error"
                    NsdManager.FAILURE_MAX_LIMIT -> "Maximum resolutions reached"
                    else -> "Unknown error: $errorCode"
                }
                
                Log.e(TAG, "Failed to resolve service ${serviceInfo.serviceName}: $error")
                nativeOnDiscoveryError(serviceType, error)
            }
            
            override fun onServiceResolved(serviceInfo: NsdServiceInfo) {
                if (isResolved.getAndSet(true)) {
                    return // Already handled
                }
                
                Log.d(TAG, "Service resolved: ${serviceInfo.serviceName} at ${serviceInfo.host}:${serviceInfo.port}")
                
                // Get TXT records if available
                val txtRecords = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
                    serviceInfo.attributes?.map { (key, value) ->
                        "$key=${value?.toString(Charsets.UTF_8) ?: ""}"
                    }?.toTypedArray() ?: emptyArray()
                } else {
                    emptyArray()
                }
                
                val hostAddress = serviceInfo.host?.hostAddress ?: ""
                resolvedServices[serviceInfo.serviceName] = serviceInfo
                
                executor.execute {
                    nativeOnServiceResolved(
                        serviceInfo.serviceName,
                        serviceInfo.serviceType,
                        serviceInfo.host?.hostName ?: "",
                        hostAddress,
                        serviceInfo.port,
                        txtRecords
                    )
                }
            }
        }
    }
    
    /**
     * Clean up resources
     */
    fun cleanup() {
        try {
            // Stop all active discoveries
            discoveryListeners.keys.forEach { serviceType ->
                stopDiscovery(serviceType)
            }
            
            // Unregister all services
            registeredServices.keys.toList().forEach { serviceName ->
                unregisterService(serviceName)
            }
            
            // Shutdown executor
            executor.shutdown()
            
            isInitialized.set(false)
            Log.d(TAG, "mDNS discovery cleaned up")
        } catch (e: Exception) {
            Log.e(TAG, "Error during cleanup: ${e.message}", e)
        }
    }
}

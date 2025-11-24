package com.aiquantummesh.ai_quantum_mesh

import android.content.Context
import android.util.Log
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import java.util.concurrent.Executors

/** QuantumMeshPlugin */
class QuantumMeshPlugin : FlutterPlugin, MethodCallHandler {
    private lateinit var channel: MethodChannel
    private lateinit var context: Context
    private val executor = Executors.newSingleThreadExecutor()
    private var isMeshRunning = false

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "ai_quantum_mesh")
        channel.setMethodCallHandler(this)
        context = flutterPluginBinding.applicationContext
        
        // Load the native library
        System.loadLibrary("quantum_mesh")
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "startMeshNode" -> {
                executor.execute {
                    try {
                        if (!isMeshRunning) {
                            nativeStartMeshNode()
                            isMeshRunning = true
                        }
                        result.success(null)
                    } catch (e: Exception) {
                        result.error("MESH_ERROR", "Failed to start mesh node", e.message)
                    }
                }
            }
            "stopMeshNode" -> {
                executor.execute {
                    try {
                        if (isMeshRunning) {
                            nativeStopMeshNode()
                            isMeshRunning = false
                        }
                        result.success(null)
                    } catch (e: Exception) {
                        result.error("MESH_ERROR", "Failed to stop mesh node", e.message)
                    }
                }
            }
            else -> result.notImplemented()
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        executor.shutdown()
    }

    // Native methods
    private external fun nativeStartMeshNode()
    private external fun nativeStopMeshNode()
    
    companion object {
        // Quantum circuit native methods
        @JvmStatic
        external fun nativeInit(): Int
        
        @JvmStatic
        external fun createCircuit(numQubits: Int): Long
        
        @JvmStatic
        external fun addHadamardGate(circuitPtr: Long, qubit: Int)
        
        @JvmStatic
        external fun addCNOTGate(circuitPtr: Long, controlQubit: Int, targetQubit: Int)
        
        @JvmStatic
        external fun runCircuit(circuitPtr: Long, initialState: DoubleArray): DoubleArray
        
        @JvmStatic
        external fun destroyCircuit(circuitPtr: Long)
    }
}

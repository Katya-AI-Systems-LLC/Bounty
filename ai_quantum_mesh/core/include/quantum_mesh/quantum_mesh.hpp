#pragma once

/**
 * @file quantum_mesh.hpp
 * @brief Main include file for the Quantum Mesh library
 * 
 * This file provides the main interface for the Quantum Mesh library,
 * including all necessary components for quantum computing and mesh networking.
 */

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

namespace quantum_mesh {

// Forward declarations
class QuantumCircuit;
class MeshNetwork;
class QuantumEncryption;

/**
 * @brief Core class for the Quantum Mesh system
 * 
 * This class serves as the main entry point for the Quantum Mesh system,
 * providing access to quantum computing and mesh networking capabilities.
 */
class QuantumMesh {
public:
    /**
     * @brief Construct a new Quantum Mesh instance
     * @param node_id Unique identifier for this node in the mesh network
     */
    explicit QuantumMesh(const std::string& node_id);
    ~QuantumMesh();

    // Delete copy and move constructors/assignment operators
    QuantumMesh(const QuantumMesh&) = delete;
    QuantumMesh& operator=(const QuantumMesh&) = delete;
    QuantumMesh(QuantumMesh&&) = delete;
    QuantumMesh& operator=(QuantumMesh&&) = delete;

    /**
     * @brief Initialize the Quantum Mesh system
     * @return true if initialization was successful, false otherwise
     */
    bool initialize();

    /**
     * @brief Shutdown the Quantum Mesh system
     */
    void shutdown();

    /**
     * @brief Get the quantum circuit interface
     * @return Reference to the quantum circuit instance
     */
    QuantumCircuit& get_quantum_circuit();

    /**
     * @brief Get the mesh network interface
     * @return Reference to the mesh network instance
     */
    MeshNetwork& get_mesh_network();

    /**
     * @brief Get the quantum encryption interface
     * @return Reference to the quantum encryption instance
     */
    QuantumEncryption& get_quantum_encryption();

private:
    class Impl;
    std::unique_ptr<Impl> impl_;
};

} // namespace quantum_mesh

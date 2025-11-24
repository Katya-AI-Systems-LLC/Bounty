#include "quantum_mesh/quantum_mesh.hpp"
#include "quantum/quantum_circuit_impl.hpp"
#include "mesh/mesh_network_impl.hpp"
#include "crypto/quantum_encryption_impl.hpp"

namespace quantum_mesh {

class QuantumMesh::Impl {
public:
    Impl(const std::string& node_id)
        : node_id_(node_id)
        , circuit_(std::make_unique<QuantumCircuitImpl>())
        , network_(std::make_unique<MeshNetworkImpl>(node_id))
        , encryption_(std::make_unique<QuantumEncryptionImpl>())
    {}

    ~Impl() = default;

    bool initialize() {
        if (!network_->initialize()) {
            return false;
        }
        if (!encryption_->initialize()) {
            return false;
        }
        return true;
    }

    void shutdown() {
        network_->shutdown();
    }

    QuantumCircuit& get_quantum_circuit() { return *circuit_; }
    MeshNetwork& get_mesh_network() { return *network_; }
    QuantumEncryption& get_quantum_encryption() { return *encryption_; }

private:
    std::string node_id_;
    std::unique_ptr<QuantumCircuit> circuit_;
    std::unique_ptr<MeshNetwork> network_;
    std::unique_ptr<QuantumEncryption> encryption_;
};

// QuantumMesh implementation
QuantumMesh::QuantumMesh(const std::string& node_id)
    : impl_(std::make_unique<Impl>(node_id)) {}

QuantumMesh::~QuantumMesh() = default;

bool QuantumMesh::initialize() {
    return impl_->initialize();
}

void QuantumMesh::shutdown() {
    impl_->shutdown();
}

QuantumCircuit& QuantumMesh::get_quantum_circuit() {
    return impl_->get_quantum_circuit();
}

MeshNetwork& QuantumMesh::get_mesh_network() {
    return impl_->get_mesh_network();
}

QuantumEncryption& QuantumMesh::get_quantum_encryption() {
    return impl_->get_quantum_encryption();
}

} // namespace quantum_mesh

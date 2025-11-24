#include "quantum/quantum_circuit.hpp"
#include <stdexcept>

namespace quantum {

// Hadamard gate implementation
MatrixXcd HadamardGate::getMatrix() const {
    const double inv_sqrt2 = 1.0 / std::sqrt(2.0);
    MatrixXcd h(2, 2);
    h << inv_sqrt2,  inv_sqrt2,
         inv_sqrt2, -inv_sqrt2;
    return h;
}

// CNOT gate implementation
CNOTGate::CNOTGate(size_t control, size_t target, size_t num_qubits)
    : control_qubit_(control), target_qubit_(target), num_qubits_(num_qubits) {
    if (control >= num_qubits || target >= num_qubits) {
        throw std::invalid_argument("Qubit index out of range");
    }
    if (control == target) {
        throw std::invalid_argument("Control and target qubits must be different");
    }
}

MatrixXcd CNOTGate::getMatrix() const {
    const size_t dim = 1 << num_qubits_;
    MatrixXcd cnot = MatrixXcd::Identity(dim, dim);
    
    // Flip the target qubit when control is |1>
    for (size_t i = 0; i < dim; ++i) {
        if (i & (1 << control_qubit_)) {
            size_t j = i ^ (1 << target_qubit_);
            cnot(i, i) = 0;
            cnot(j, i) = 1;
        }
    }
    
    return cnot;
}

std::string CNOTGate::getName() const {
    return "CNOT(" + std::to_string(control_qubit_) + "," + 
           std::to_string(target_qubit_) + ")";
}

// QuantumCircuit implementation
QuantumCircuit::QuantumCircuit(size_t num_qubits) 
    : num_qubits_(num_qubits) {}

void QuantumCircuit::addGate(std::unique_ptr<QuantumGate> gate) {
    gates_.push_back(std::move(gate));
}

VectorXcd QuantumCircuit::apply(const VectorXcd& state) const {
    if (state.size() != (1 << num_qubits_)) {
        throw std::invalid_argument("State vector size doesn't match number of qubits");
    }
    
    VectorXcd result = state;
    for (const auto& gate : gates_) {
        const MatrixXcd& matrix = gate->getMatrix();
        result = matrix * result;
    }
    
    return result;
}

MatrixXcd QuantumCircuit::getUnitaryMatrix() const {
    const size_t dim = 1 << num_qubits_;
    MatrixXcd unitary = MatrixXcd::Identity(dim, dim);
    
    // Apply all gates to build the full unitary
    for (const auto& gate : gates_) {
        unitary = gate->getMatrix() * unitary;
    }
    
    return unitary;
}

} // namespace quantum

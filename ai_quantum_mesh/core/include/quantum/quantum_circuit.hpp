#pragma once

#include <vector>
#include <complex>
#include <memory>
#include <string>
#include <Eigen/Dense>

namespace quantum {

using Complex = std::complex<double>;
using MatrixXcd = Eigen::MatrixXcd;
using VectorXcd = Eigen::VectorXcd;

class QuantumGate {
public:
    virtual ~QuantumGate() = default;
    virtual MatrixXcd getMatrix() const = 0;
    virtual std::string getName() const = 0;
};

class HadamardGate : public QuantumGate {
public:
    MatrixXcd getMatrix() const override;
    std::string getName() const override { return "H"; }
};

class CNOTGate : public QuantumGate {
    size_t control_qubit_;
    size_t target_qubit_;
    size_t num_qubits_;
    
public:
    CNOTGate(size_t control, size_t target, size_t num_qubits);
    MatrixXcd getMatrix() const override;
    std::string getName() const override;
};

class QuantumCircuit {
    size_t num_qubits_;
    std::vector<std::unique_ptr<QuantumGate>> gates_;
    
public:
    explicit QuantumCircuit(size_t num_qubits);
    
    void addGate(std::unique_ptr<QuantumGate> gate);
    
    // Apply the circuit to a quantum state
    VectorXcd apply(const VectorXcd& state) const;
    
    // Get unitary matrix representing the entire circuit
    MatrixXcd getUnitaryMatrix() const;
    
    size_t getNumQubits() const { return num_qubits_; }
    size_t getNumGates() const { return gates_.size(); }
};

} // namespace quantum

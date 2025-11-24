#pragma once

#include "quantum_mesh/quantum_circuit.hpp"
#include <eigen3/Eigen/Dense>

namespace quantum_mesh {

class QuantumCircuitImpl : public QuantumCircuit {
public:
    QuantumCircuitImpl();
    ~QuantumCircuitImpl() override = default;

    // Circuit initialization
    void initialize(size_t num_qubits) override;
    void reset() override;

    // Single-qubit gates
    void x(Qubit target) override;
    void y(Qubit target) override;
    void z(Qubit target) override;
    void h(Qubit target) override;
    void s(Qubit target) override;
    void t(Qubit target) override;
    void rx(Qubit target, double angle) override;
    void ry(Qubit target, double angle) override;
    void rz(Qubit target, double angle) override;
    void phase(Qubit target, double angle) override;

    // Two-qubit gates
    void cnot(Qubit control, Qubit target) override;
    void swap(Qubit q1, Qubit q2) override;
    void cz(Qubit control, Qubit target) override;
    void cy(Qubit control, Qubit target) override;

    // Multi-qubit gates
    void ccx(Qubit control1, Qubit control2, Qubit target) override;
    void cswap(Qubit control, Qubit target1, Qubit target2) override;

    // Measurement
    bool measure(Qubit qubit) override;
    std::vector<bool> measure_all() override;

    // State manipulation
    std::vector<Complex> get_state() const override;
    void set_state(const std::vector<Complex>& state) override;

    // Circuit information
    size_t get_num_qubits() const override { return num_qubits_; }
    size_t get_depth() const override { return circuit_depth_; }

private:
    using StateVector = Eigen::VectorXcd;
    using Matrix = Eigen::MatrixXcd;

    void apply_single_qubit_gate(Qubit target, const Matrix& gate);
    void apply_controlled_gate(Qubit control, Qubit target, const Matrix& gate);
    void apply_double_controlled_gate(Qubit control1, Qubit control2, Qubit target, const Matrix& gate);
    
    StateVector state_;
    size_t num_qubits_ = 0;
    size_t circuit_depth_ = 0;
    std::mt19937_64 rng_{std::random_device{}()};
};

} // namespace quantum_mesh

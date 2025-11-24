#pragma once

#include <complex>
#include <cstddef>
#include <vector>

namespace quantum_mesh {

using Complex = std::complex<double>;
using Qubit = size_t;

/**
 * @brief Interface for quantum circuit operations
 */
class QuantumCircuit {
public:
    virtual ~QuantumCircuit() = default;

    // Circuit initialization
    virtual void initialize(size_t num_qubits) = 0;
    virtual void reset() = 0;

    // Single-qubit gates
    virtual void x(Qubit target) = 0;
    virtual void y(Qubit target) = 0;
    virtual void z(Qubit target) = 0;
    virtual void h(Qubit target) = 0;
    virtual void s(Qubit target) = 0;
    virtual void t(Qubit target) = 0;
    virtual void rx(Qubit target, double angle) = 0;
    virtual void ry(Qubit target, double angle) = 0;
    virtual void rz(Qubit target, double angle) = 0;
    virtual void phase(Qubit target, double angle) = 0;

    // Two-qubit gates
    virtual void cnot(Qubit control, Qubit target) = 0;
    virtual void swap(Qubit q1, Qubit q2) = 0;
    virtual void cz(Qubit control, Qubit target) = 0;
    virtual void cy(Qubit control, Qubit target) = 0;

    // Multi-qubit gates
    virtual void ccx(Qubit control1, Qubit control2, Qubit target) = 0;
    virtual void cswap(Qubit control, Qubit target1, Qubit target2) = 0;

    // Measurement
    virtual bool measure(Qubit qubit) = 0;
    virtual std::vector<bool> measure_all() = 0;

    // State manipulation
    virtual std::vector<Complex> get_state() const = 0;
    virtual void set_state(const std::vector<Complex>& state) = 0;

    // Circuit information
    virtual size_t get_num_qubits() const = 0;
    virtual size_t get_depth() const = 0;
};

} // namespace quantum_mesh

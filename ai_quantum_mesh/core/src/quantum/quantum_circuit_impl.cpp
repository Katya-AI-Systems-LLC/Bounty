#include "quantum/quantum_circuit_impl.hpp"
#include <stdexcept>
#include <cmath>
#include <random>

namespace quantum_mesh {

namespace {
    constexpr double PI = 3.14159265358979323846;

    // Helper function to create a 2x2 matrix
    Eigen::Matrix2cd make_matrix(Complex a, Complex b, Complex c, Complex d) {
        Eigen::Matrix2cd m;
        m << a, b, c, d;
        return m;
    }

    // Common quantum gates
    const auto X = make_matrix(0, 1, 1, 0);
    const auto Y = make_matrix(0, Complex(0, -1), Complex(0, 1), 0);
    const auto Z = make_matrix(1, 0, 0, -1);
    const auto H = (1.0 / std::sqrt(2)) * make_matrix(1, 1, 1, -1);
    const auto S = make_matrix(1, 0, 0, Complex(0, 1));
    const auto T = make_matrix(1, 0, 0, std::exp(Complex(0, PI / 4)));
    const auto I = make_matrix(1, 0, 0, 1);

    // Rotation gates
    Eigen::Matrix2cd rotation_x(double angle) {
        const double half_angle = angle / 2.0;
        return make_matrix(
            std::cos(half_angle), Complex(0, -std::sin(half_angle)),
            Complex(0, -std::sin(half_angle)), std::cos(half_angle)
        );
    }

    Eigen::Matrix2cd rotation_y(double angle) {
        const double half_angle = angle / 2.0;
        return make_matrix(
            std::cos(half_angle), -std::sin(half_angle),
            std::sin(half_angle), std::cos(half_angle)
        );
    }

    Eigen::Matrix2cd rotation_z(double angle) {
        const double half_angle = angle / 2.0;
        return make_matrix(
            std::exp(Complex(0, -half_angle)), 0,
            0, std::exp(Complex(0, half_angle))
        );
    }

    Eigen::Matrix2cd phase_gate(double angle) {
        return make_matrix(1, 0, 0, std::exp(Complex(0, angle)));
    }
}

QuantumCircuitImpl::QuantumCircuitImpl() = default;

void QuantumCircuitImpl::initialize(size_t num_qubits) {
    if (num_qubits == 0) {
        throw std::invalid_argument("Number of qubits must be greater than zero");
    }
    
    num_qubits_ = num_qubits;
    const size_t dim = 1ULL << num_qubits_;
    state_ = StateVector::Zero(dim);
    state_(0) = 1.0;  // Initialize to |0...0⟩
    circuit_depth_ = 0;
}

void QuantumCircuitImpl::reset() {
    if (num_qubits_ > 0) {
        state_ = StateVector::Zero(1ULL << num_qubits_);
        state_(0) = 1.0;
        circuit_depth_ = 0;
    }
}

// Single-qubit gates
void QuantumCircuitImpl::x(Qubit target) { apply_single_qubit_gate(target, X); }
void QuantumCircuitImpl::y(Qubit target) { apply_single_qubit_gate(target, Y); }
void QuantumCircuitImpl::z(Qubit target) { apply_single_qubit_gate(target, Z); }
void QuantumCircuitImpl::h(Qubit target) { apply_single_qubit_gate(target, H); }
void QuantumCircuitImpl::s(Qubit target) { apply_single_qubit_gate(target, S); }
void QuantumCircuitImpl::t(Qubit target) { apply_single_qubit_gate(target, T); }
void QuantumCircuitImpl::rx(Qubit target, double angle) { apply_single_qubit_gate(target, rotation_x(angle)); }
void QuantumCircuitImpl::ry(Qubit target, double angle) { apply_single_qubit_gate(target, rotation_y(angle)); }
void QuantumCircuitImpl::rz(Qubit target, double angle) { apply_single_qubit_gate(target, rotation_z(angle)); }
void QuantumCircuitImpl::phase(Qubit target, double angle) { apply_single_qubit_gate(target, phase_gate(angle)); }

// Two-qubit gates
void QuantumCircuitImpl::cnot(Qubit control, Qubit target) {
    // CNOT is equivalent to controlled-X
    apply_controlled_gate(control, target, X);
}

void QuantumCircuitImpl::swap(Qubit q1, Qubit q2) {
    // SWAP can be implemented with 3 CNOTs
    cnot(q1, q2);
    cnot(q2, q1);
    cnot(q1, q2);
}

void QuantumCircuitImpl::cz(Qubit control, Qubit target) {
    apply_controlled_gate(control, target, Z);
}

void QuantumCircuitImpl::cy(Qubit control, Qubit target) {
    apply_controlled_gate(control, target, Y);
}

// Multi-qubit gates
void QuantumCircuitImpl::ccx(Qubit control1, Qubit control2, Qubit target) {
    // Toffoli gate implementation
    h(target);
    cz(control2, target);
    t_dagger(target);
    cnot(control1, control2);
    t(control2);
    cnot(control1, control2);
    t_dagger(control2);
    cnot(control1, target);
    t_dagger(target);
    t(control1);
    t(control2);
    h(target);
    cnot(control1, control2);
    t(control2);
    t_dagger(control1);
    cnot(control1, control2);
}

void QuantumCircuitImpl::cswap(Qubit control, Qubit target1, Qubit target2) {
    // Controlled SWAP (Fredkin gate)
    cnot(target2, target1);
    ccx(control, target1, target2);
    cnot(target2, target1);
}

// Measurement
bool QuantumCircuitImpl::measure(Qubit qubit) {
    // Implementation of quantum measurement
    std::vector<double> probs(1 << num_qubits_);
    std::vector<size_t> indices(1 << num_qubits_);
    
    // Calculate probabilities
    for (size_t i = 0; i < state_.size(); ++i) {
        probs[i] = std::norm(state_(i));
        indices[i] = i;
    }
    
    // Sample from the distribution
    std::discrete_distribution<size_t> dist(probs.begin(), probs.end());
    size_t result = dist(rng_);
    
    // Collapse the state
    for (size_t i = 0; i < state_.size(); ++i) {
        if (((i >> qubit) & 1) != ((result >> qubit) & 1)) {
            state_(i) = 0;
        } else {
            state_(i) /= std::sqrt(probs[result]);
        }
    }
    
    return (result >> qubit) & 1;
}

std::vector<bool> QuantumCircuitImpl::measure_all() {
    std::vector<bool> results(num_qubits_);
    for (size_t i = 0; i < num_qubits_; ++i) {
        results[i] = measure(i);
    }
    return results;
}

// State manipulation
std::vector<Complex> QuantumCircuitImpl::get_state() const {
    return std::vector<Complex>(state_.data(), state_.data() + state_.size());
}

void QuantumCircuitImpl::set_state(const std::vector<Complex>& state) {
    if (state.size() != (1ULL << num_qubits_)) {
        throw std::invalid_argument("State vector size does not match number of qubits");
    }
    
    // Normalize the state
    double norm = 0.0;
    for (const auto& amp : state) {
        norm += std::norm(amp);
    }
    norm = std::sqrt(norm);
    
    // Copy and normalize the state
    for (size_t i = 0; i < state.size(); ++i) {
        state_(i) = state[i] / norm;
    }
}

// Helper methods
void QuantumCircuitImpl::apply_single_qubit_gate(Qubit target, const Matrix& gate) {
    if (target >= num_qubits_) {
        throw std::out_of_range("Qubit index out of range");
    }
    
    const size_t stride = 1ULL << target;
    const size_t num_states = 1ULL << num_qubits_;
    
    for (size_t i = 0; i < num_states; i += (1ULL << (target + 1))) {
        for (size_t j = 0; j < stride; ++j) {
            const size_t k = i + j;
            const size_t l = k + stride;
            
            const Complex v0 = state_(k);
            const Complex v1 = state_(l);
            
            state_(k) = gate(0, 0) * v0 + gate(0, 1) * v1;
            state_(l) = gate(1, 0) * v0 + gate(1, 1) * v1;
        }
    }
    
    circuit_depth_++;
}

void QuantumCircuitImpl::apply_controlled_gate(Qubit control, Qubit target, const Matrix& gate) {
    if (control >= num_qubits_ || target >= num_qubits_ || control == target) {
        throw std::invalid_argument("Invalid qubit indices");
    }
    
    const size_t control_mask = 1ULL << control;
    const size_t target_mask = 1ULL << target;
    const size_t num_states = 1ULL << num_qubits_;
    
    for (size_t i = 0; i < num_states; ++i) {
        if (i & control_mask) {
            const size_t j = i ^ target_mask;
            if (j > i) {
                const Complex v0 = state_(i);
                const Complex v1 = state_(j);
                
                state_(i) = gate(0, 0) * v0 + gate(0, 1) * v1;
                state_(j) = gate(1, 0) * v0 + gate(1, 1) * v1;
            }
        }
    }
    
    circuit_depth_++;
}

void QuantumCircuitImpl::apply_double_controlled_gate(Qubit control1, Qubit control2, Qubit target, const Matrix& gate) {
    if (control1 >= num_qubits_ || control2 >= num_qubits_ || target >= num_qubits_ ||
        control1 == control2 || control1 == target || control2 == target) {
        throw std::invalid_argument("Invalid qubit indices");
    }
    
    const size_t c1_mask = 1ULL << control1;
    const size_t c2_mask = 1ULL << control2;
    const size_t t_mask = 1ULL << target;
    const size_t num_states = 1ULL << num_qubits_;
    
    for (size_t i = 0; i < num_states; ++i) {
        if ((i & c1_mask) && (i & c2_mask)) {
            const size_t j = i ^ t_mask;
            if (j > i) {
                const Complex v0 = state_(i);
                const Complex v1 = state_(j);
                
                state_(i) = gate(0, 0) * v0 + gate(0, 1) * v1;
                state_(j) = gate(1, 0) * v0 + gate(1, 1) * v1;
            }
        }
    }
    
    circuit_depth_++;
}

} // namespace quantum_mesh

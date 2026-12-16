import shared_proof_support.poseidon.Equations

namespace RLN.Poseidon

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem unary_ordered : ordered 4 unary.rows = true := by decide +kernel
theorem binary_ordered : ordered 4 binary.rows = true := by decide +kernel
theorem ternary_ordered : ordered 4 ternary.rows = true := by decide +kernel

end RLN.Poseidon

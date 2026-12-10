import frozen_deposits_refund.proofs.satisfiability.Witness

namespace frozen_deposits_refund.proofs.satisfiability
open frozen_deposits_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The concrete accepted fallback refund has the intended amount and public context.
Its first slot is active. Every private field and public result in the unused suffix is zero. -/
theorem example_profile : Cert.program.accepts .lower Witness.assignment ∧
    (Witness.assignment 4).val = 10 ∧
    (Witness.assignment 5).val = 0xe5ec ∧
    (Witness.assignment 6).val = 0x9a71 ∧
    (Witness.assignment 500).val = 0 ∧
    (Witness.assignment 1000).val ≠ 0 ∧
    (Witness.assignment 75).val = 10 ∧
    ((List.range 340).all (fun i => (Witness.assignment (160 + i)).val == 0)) = true ∧
    ((List.range 4).all (fun i => (Witness.assignment (1001 + i)).val == 0)) = true := by
  exact ⟨Witness.accepted, by decide +kernel⟩

end frozen_deposits_refund.proofs.satisfiability

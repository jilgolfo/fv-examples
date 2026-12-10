import unprocessed_deposit_refund.proofs.satisfiability.Witness

namespace unprocessed_deposit_refund.proofs.satisfiability
open unprocessed_deposit_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The concrete accepted fallback refund has the intended amount and public context.
The original message position and frozen inbox cursor coincide at the initial position. -/
theorem example_profile : Cert.program.accepts .lower Witness.assignment ∧
    (Witness.assignment 4).val = 10 ∧
    (Witness.assignment 5).val = 0xe5ec ∧
    (Witness.assignment 6).val = 0x9a71 ∧
    (Witness.assignment 78).val = 0 ∧
    (Witness.assignment 578).val ≠ 0 ∧
    (Witness.assignment 8).val = 0 ∧
    (Witness.assignment 13).val = 0 := by
  exact ⟨Witness.accepted, by decide +kernel⟩

end unprocessed_deposit_refund.proofs.satisfiability

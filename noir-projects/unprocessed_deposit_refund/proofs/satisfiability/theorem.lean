import unprocessed_deposit_refund.proofs.satisfiability.Relation
import unprocessed_deposit_refund.proofs.satisfiability.Witness

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace unprocessed_deposit_refund.proofs.satisfiability

open unprocessed_deposit_refund.transpile_acir_lean

/-- unprocessed_deposit_refund · ∃ x ∈ X, w ∈ W. R(x,w).
The public vector includes the return. The private vector contains the parameters in ABI order.
The internal assignment supplies the remaining witnesses and hint outputs. The theorem uses the lower
acceptance relation for the shipped program, with all ABI inputs free to choose. Oxide's pinned Noir
runtime executed a synthetic refund of ten units signed with the project's fallback-key test vector.
Lean checks each opcode against the resulting assignment. -/
theorem satisfiable : ∃ x, X x ∧ ∃ w, W w ∧ R .lower x w := by
  refine ⟨_, ?_, _, ?_, Witness.assignment, Witness.accepted, rfl, rfl⟩
  · unfold X
    rw [List.length_map]
    rfl
  · unfold W
    rw [List.length_map]
    rfl

end unprocessed_deposit_refund.proofs.satisfiability

import crates.withdraw.proofs.property_4.Statement
import crates.withdraw.proofs.satisfiability.Sample

namespace RLN.Withdraw
open Sample

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Sanity check of both clauses on the satisfiability assignment. -/
theorem honest : R .lower samplePublic samplePrivate ∧ Ideal samplePublic samplePrivate := by
  refine ⟨valid, ?_⟩
  unfold Ideal Canonical FieldSpec
  decide +kernel

end RLN.Withdraw


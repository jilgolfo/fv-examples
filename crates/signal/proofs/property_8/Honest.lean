import crates.signal.proofs.property_8.Statement
import crates.signal.proofs.satisfiability.Sample

namespace RLN.Signal
open Sample

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Sanity check of all seven clauses on the satisfiability assignment. -/
theorem honest : R .lower samplePublic samplePrivate ∧ Ideal samplePublic samplePrivate := by
  refine ⟨valid, ?_⟩
  unfold Ideal Directions Outputs
  decide +kernel

end RLN.Signal

import crates.secret_commitment.proofs.satisfiability.Execution

open Lampe
namespace Ledger.secret_commitment

/-- secret_commitment **`∃ x ∈ X, w ∈ W. R(x,w)`**

x contains commitment. The private tuple w is secret. The binders follow ABI order
with any assigned public return last. R uses the extracted main in its generated
environment at BN254 without generics. It starts empty and admits some final state.
No values were fixed. Lean checks the all-zero input and its computed digest using the execution rules. -/
theorem satisfiable : ∃ (a y : Bytes), R a y := by
  refine ⟨List.Vector.replicate 32 0,hash32 (List.Vector.replicate 32 0), ?_⟩
  rw [run]

end Ledger.secret_commitment

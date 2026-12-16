import crates.scale_factor.proofs.satisfiability.Execution

open Lampe
namespace Ledger.scale_factor

/-- scale_factor **`∃ x ∈ X, w ∈ W. R(x,w)`**

x contains scale. The private tuple w is x. The binders follow ABI order
with any assigned public return last. R uses the extracted main in its generated
environment at BN254 without generics. It starts empty and admits some final state.
No values were fixed. Lean checks the sample arguments in Prover.toml using the execution rules. -/
theorem satisfiable : ∃ (a y : F), R a y := by
  refine ⟨3,10, ?_⟩
  rw [run]
  exact by decide

end Ledger.scale_factor

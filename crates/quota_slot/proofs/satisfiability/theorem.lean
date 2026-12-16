import crates.quota_slot.proofs.satisfiability.Execution

open Lampe
namespace Ledger.quota_slot

/-- quota_slot **`∃ x ∈ X, w ∈ W. R(x,w)`**

x contains limit. The private tuple w is slot. The binders follow ABI order
with any assigned public return last. R uses the extracted main in its generated
environment at BN254 without generics. It starts empty and admits some final state.
No values were fixed. Lean checks the sample arguments in Prover.toml using the execution rules. -/
theorem satisfiable : ∃ (a b : U 32), R a b := by
  refine ⟨3,1, ?_⟩
  rw [run]
  exact by decide

end Ledger.quota_slot

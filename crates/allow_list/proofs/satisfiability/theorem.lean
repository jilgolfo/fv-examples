import crates.allow_list.proofs.satisfiability.Execution

open Lampe
namespace Ledger.allow_list

/-- allow_list **`∃ x ∈ X, w ∈ W. R(x,w)`**

x contains list. The private tuple w is item. The binders follow ABI order
with any assigned public return last. R uses the extracted main in its generated
environment at BN254 without generics. It starts empty and admits some final state.
No values were fixed. Lean checks the sample arguments in Prover.toml using the execution rules. -/
theorem satisfiable : ∃ (a : Words) (b : F), R a b := by
  refine ⟨⟨[11,22,33,44],rfl⟩,22, ?_⟩
  rw [run]
  exact ⟨1, rfl⟩

end Ledger.allow_list

import crates.note_pair.proofs.satisfiability.Execution

open Lampe
namespace Ledger.note_pair

/-- note_pair **`∃ x ∈ X, w ∈ W. R(x,w)`**

x contains total. The private tuple w is first, second. The binders follow ABI order
with any assigned public return last. R uses the extracted main in its generated
environment at BN254 without generics. It starts empty and admits some final state.
No values were fixed. Lean checks the sample arguments in Prover.toml using the execution rules. -/
theorem satisfiable : ∃ (a b : U 64) (c : F), R a b c := by
  refine ⟨3,5,8, ?_⟩
  rw [run]
  exact by decide

end Ledger.note_pair

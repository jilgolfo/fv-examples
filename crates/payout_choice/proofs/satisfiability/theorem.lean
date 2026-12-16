import crates.payout_choice.proofs.satisfiability.Execution

open Lampe
namespace Ledger.payout_choice

/-- payout_choice **`∃ x ∈ X, w ∈ W. R(x,w)`**

x contains first, second, chosen. The private tuple w is take_second. The binders follow ABI order
with any assigned public return last. R uses the extracted main in its generated
environment at BN254 without generics. It starts empty and admits some final state.
No values were fixed. Lean checks the sample arguments in Prover.toml using the execution rules. -/
theorem satisfiable : ∃ (a b d c : F), R a b d c := by
  refine ⟨5,9,0,5, ?_⟩
  rw [run]
  exact by decide

end Ledger.payout_choice

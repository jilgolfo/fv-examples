import crates.order_total.proofs.satisfiability.Execution

open Lampe
namespace Ledger.order_total

/-- order_total **`∃ x ∈ X, w ∈ W. R(x,w)`**

x contains price, quantity, total. The private tuple w is empty. The binders follow ABI order
with any assigned public return last. R uses the extracted main in its generated
environment at BN254 without generics. It starts empty and admits some final state.
No values were fixed. Lean checks the sample arguments in Prover.toml using the execution rules. -/
theorem satisfiable : ∃ (a b : U 32) (c : U 64), R a b c := by
  refine ⟨3,4,12, ?_⟩
  rw [run]
  exact by decide

end Ledger.order_total

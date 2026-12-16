import crates.mid_price.proofs.satisfiability.Execution

open Lampe
namespace Ledger.mid_price

/-- mid_price **`∃ x ∈ X, w ∈ W. R(x,w)`**

x contains bid, ask, mid. The private tuple w is odd. The binders follow ABI order
with any assigned public return last. R uses the extracted main in its generated
environment at BN254 without generics. It starts empty and admits some final state.
No values were fixed. Lean checks the sample arguments in Prover.toml using the execution rules. -/
theorem satisfiable : ∃ (a b c : U 64) (d : Bool), R a b c d := by
  refine ⟨10,15,12,true, ?_⟩
  rw [run]
  exact by decide

end Ledger.mid_price

import crates.pool_fee.proofs.satisfiability.Execution

open Lampe
namespace Ledger.pool_fee

/-- pool_fee **`∃ x ∈ X, w ∈ W. R(x,w)`**

x contains amount, rate_bps, fee. The private tuple w is rest. The binders follow ABI order
with any assigned public return last. R uses the extracted main in its generated
environment at BN254 without generics. It starts empty and admits some final state.
No values were fixed. Lean checks the sample arguments in Prover.toml using the execution rules. -/
theorem satisfiable : ∃ (a b c d : U 64), R a b c d := by
  refine ⟨12345,30,37,350, ?_⟩
  rw [run]
  exact by decide

end Ledger.pool_fee

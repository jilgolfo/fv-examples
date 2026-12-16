import crates.mid_price.proofs.property_1.Facts

open Lampe
namespace Ledger.mid_price

/-- Completeness Q1.1 for mid_price. Rounded midpoint.

Target $`S(x,w)\Rightarrow (a+b\lt 2^{64})`$. Refutation by a fixed assignment.
a, b, c and d denote bid, ask, mid and odd. R uses the extracted entry. S denotes the owner requirements.
Use the exact natural sum with both checked additions. Equal inputs of 2^63 overflow. -/
theorem claim4 : ∃ (a b c : U 64) (d : Bool), S a b c d ∧ ¬ a.toNat+b.toNat < 2^64 := by
  refine ⟨9223372036854775808,9223372036854775808,9223372036854775808,false,validOverflow.1,?_⟩
  decide
end Ledger.mid_price

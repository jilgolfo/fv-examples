import crates.mid_price.proofs.property_1.Facts

open Lampe
namespace Ledger.mid_price

/-- Completeness Q-shared.1 for mid_price. Joint execution.

Target $`S(x,w)\Rightarrow R(x,w)`$. Refutation by a fixed assignment.
a, b, c and d denote bid, ask, mid and odd. R uses the extracted entry. S denotes the owner requirements.
Use the exact natural sum with both checked additions. Equal inputs of 2^63 overflow. -/
theorem claim6 : ∃ (a b c : U 64) (d : Bool), S a b c d ∧ ¬ R a b c d := ⟨_,_,_,_,validOverflow⟩
end Ledger.mid_price

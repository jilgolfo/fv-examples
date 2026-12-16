import crates.mid_price.proofs.property_1.Facts

open Lampe
namespace Ledger.mid_price

/-- Soundness P-shared.1 for mid_price. Joint guarantee.

Target $`R(x,w)\Rightarrow S(x,w)`$.
a, b, c and d denote bid, ask, mid and odd. R uses the extracted entry. S denotes the owner requirements.
Use the exact natural sum with both checked additions. Equal inputs of 2^63 overflow. -/
theorem claim3 : ∀ (a b c : U 64) (d : Bool), R a b c d → S a b c d := fun a b c d h => ((exactMid a b c d).mp h).1
end Ledger.mid_price

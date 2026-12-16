import crates.mid_price.proofs.property_1.Facts

open Lampe
namespace Ledger.mid_price

/-- Soundness P1.1 for mid_price. Rounded midpoint.

Target $`R(x,w)\Rightarrow (c=\lfloor (a+b)/2\rfloor)`$.
a, b, c and d denote bid, ask, mid and odd. R uses the extracted entry. S denotes the owner requirements.
Use the exact natural sum with both checked additions. Equal inputs of 2^63 overflow. -/
theorem claim1 : ∀ (a b c : U 64) (d : Bool), R a b c d → c.toNat = (a.toNat+b.toNat)/2 := fun a b c d h => ((exactMid a b c d).mp h).1.1
end Ledger.mid_price

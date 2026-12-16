import crates.mid_price.proofs.property_1.Facts

open Lampe
namespace Ledger.mid_price

/-- Soundness P2.1 for mid_price. Parity.

Target $`R(x,w)\Rightarrow (d=(a+b)\bmod 2)`$.
a, b, c and d denote bid, ask, mid and odd. R uses the extracted entry. S denotes the owner requirements.
Use the exact natural sum with both checked additions. Equal inputs of 2^63 overflow. -/
theorem claim2 : ∀ (a b c : U 64) (d : Bool), R a b c d → d.toNat = (a.toNat+b.toNat)%2 := fun a b c d h => ((exactMid a b c d).mp h).1.2
end Ledger.mid_price

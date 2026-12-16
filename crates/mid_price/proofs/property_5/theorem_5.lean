import crates.mid_price.proofs.property_1.Facts

open Lampe
namespace Ledger.mid_price

/-- Completeness Q2.1 for mid_price. Parity.

Target $`S(x,w)\Rightarrow (2c+d=a+b)`$.
a, b, c and d denote bid, ask, mid and odd. R uses the extracted entry. S denotes the owner requirements.
Use the exact natural sum with both checked additions. Equal inputs of 2^63 overflow. -/
theorem claim5 : ∀ (a b c : U 64) (d : Bool), S a b c d → 2*c.toNat+d.toNat = a.toNat+b.toNat := by
  intro a b c d h
  rw [h.1,h.2,Nat.div_add_mod]
end Ledger.mid_price

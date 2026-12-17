import crates.price_band.proofs.property_1.Execution

open Lampe
namespace Price

variable (p : Lampe.Prime) (r a k v d m s : U 32)

/-- price_band Q1.1 · completeness · Basis point guard.
For every ABI tuple (reference, basis points, tick, price, width, remainder, steps), the claim is $`S\Rightarrow a\le10000`$.
R is successful unit return and S uses the exact intended bounds.
Project the original basis point bound. -/
theorem limitGuard (h : S r a k v d m s) : a.toNat ≤ 10000 := h.1

end Price

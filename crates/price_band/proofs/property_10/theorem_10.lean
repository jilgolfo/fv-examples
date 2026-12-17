import crates.price_band.proofs.property_1.Execution

open Lampe
namespace Price

variable (p : Lampe.Prime) (r a k v d m s : U 32)

theorem fractional : S 101 100 1 102 1 100 102 := by
  unfold S
  decide

/-- price_band Q2.2 · completeness · Upper guard.
For every ABI tuple (reference, basis points, tick, price, width, remainder, steps), the claim is $`S\Rightarrow v\lt r+d`$.
R is successful unit return and S uses the exact intended bounds.
A price one unit above reference lies inside a radius of 1.01,
yet the integer width is only one. -/
theorem upperGuard : ¬ (∀ r a k v d m s, S r a k v d m s → v.toNat < r.toNat + d.toNat) := by
  intro h
  exact (Nat.lt_irrefl 102) (h _ _ _ _ _ _ _ fractional)

end Price

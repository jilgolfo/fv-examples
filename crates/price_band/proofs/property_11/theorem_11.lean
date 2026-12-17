import crates.price_band.proofs.property_1.Execution

open Lampe
namespace Price

variable (p : Lampe.Prime) (r a k v d m s : U 32)

/-- price_band Q3.1 · completeness · Tick product.
For every ABI tuple (reference, basis points, tick, price, width, remainder, steps), the claim is $`S\Rightarrow v=sk`$.
R is successful unit return and S uses the exact intended bounds.
Use the supplied grid coordinate at the supplied tick. -/
theorem gridGuard (h : S r a k v d m s) : v.toNat = s.toNat * k.toNat :=
  h.2.2.2.2.2.2

end Price

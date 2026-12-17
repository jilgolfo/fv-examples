import crates.price_band.proofs.property_1.Execution

open Lampe
namespace Price

variable (p : Lampe.Prime) (r a k v d m s : U 32)

/-- price_band P3.2 · soundness · Grid index.
For every ABI tuple (reference, basis points, tick, price, width, remainder, steps), the claim is $`R\Rightarrow v=sk`$.
R is successful unit return and S uses the exact intended bounds.
The last comparison gives exact multiplication even when the tick vanishes. -/
theorem grid (h : R p r a k v d m s) : v.toNat = s.toNat * k.toNat :=
  ((accepted p r a k v d m s).mp h).2.2.2.2.2.2

end Price

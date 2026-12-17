import crates.price_band.proofs.property_1.Execution

open Lampe
namespace Price

variable (p : Lampe.Prime) (r a k v d m s : U 32)

/-- price_band P2.3 · soundness · Strict upper distance.
For every ABI tuple (reference, basis points, tick, price, width, remainder, steps), the claim is $`R\Rightarrow 10000v\lt10000r+ra`$.
R is successful unit return and S uses the exact intended bounds.
The upper bound is strict even before adding the nonnegative remainder. -/
theorem upper (h : R p r a k v d m s) :
    10000 * v.toNat < 10000 * r.toNat + r.toNat * a.toNat := by
  obtain ⟨_, _, eq, _, _, hi, _⟩ := (accepted p r a k v d m s).mp h
  rw [eq]
  omega

end Price

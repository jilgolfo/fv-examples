import crates.price_band.proofs.property_1.Execution

open Lampe
namespace Price

variable (p : Lampe.Prime) (r a k v d m s : U 32)

/-- price_band Q2.1 · completeness · Division and lower guards.
For every ABI tuple (reference, basis points, tick, price, width, remainder, steps), the claim is $`S\Rightarrow D\land d\le r\land r-d\le v`$.
R is successful unit return and S uses the exact intended bounds.
The basis point limit bounds the width. Integrality and the strict
remainder limit give the lower comparison and prevent underflow. -/
theorem lowerGuards (h : S r a k v d m s) :
    (r.toNat * a.toNat = d.toNat * 10000 + m.toNat ∧ m.toNat < 10000) ∧
    d.toNat ≤ r.toNat ∧ r.toNat - d.toNat ≤ v.toNat := by
  obtain ⟨bound, rest, eq, lo, _⟩ := h
  have cap := Nat.mul_le_mul_left r.toNat bound
  refine ⟨⟨eq, rest⟩, ?_, ?_⟩ <;> omega

end Price

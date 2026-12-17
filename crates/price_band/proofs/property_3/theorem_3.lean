import crates.price_band.proofs.property_1.Execution

open Lampe
namespace Price

variable (p : Lampe.Prime) (r a k v d m s : U 32)

theorem atLower : R p 10000 100 5 9900 100 0 1980 := by
  rw [accepted]
  decide

/-- price_band P2.2 · soundness · Strict lower distance.
For every ABI tuple (reference, basis points, tick, price, width, remainder, steps), the claim is $`R\Rightarrow 10000r\lt10000v+ra`$.
R is successful unit return and S uses the exact intended bounds.
At 100 basis points the lower endpoint passes with a positive tick. -/
theorem lower : ¬ (∀ r a k v d m s, R p r a k v d m s →
    10000 * r.toNat < 10000 * v.toNat + r.toNat * a.toNat) := by
  intro h
  have bad := h _ _ _ _ _ _ _ (atLower p)
  exact (by decide : ¬ (10000 * 10000 < 10000 * 9900 + 10000 * 100 : Prop)) bad

/-- The exact distance limit on the low side may be attained. -/
theorem lowerBound (h : R p r a k v d m s) :
    10000 * r.toNat ≤ 10000 * v.toNat + r.toNat * a.toNat := by
  obtain ⟨_, _, eq, _, lo, _⟩ := (accepted p r a k v d m s).mp h
  rw [eq]
  omega

end Price

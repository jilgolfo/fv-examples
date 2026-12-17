import crates.price_band.proofs.property_1.Execution

open Lampe
namespace Price

variable (p : Lampe.Prime) (r a k v d m s : U 32)

theorem zeroTick : R p 1 10000 0 0 1 0 0 := by
  rw [accepted]
  decide

theorem zeroForcesEndpoint (h : R p r a k v d m s) (hz : k.toNat = 0) :
    v.toNat = 0 ∧ 10000 * r.toNat = 10000 * v.toNat + r.toNat * a.toNat := by
  obtain ⟨bound, _, eq, _, lo, _, gridEq⟩ := (accepted p r a k v d m s).mp h
  rw [hz, Nat.mul_zero] at gridEq
  have cap := Nat.mul_le_mul_left r.toNat bound
  omega

/-- price_band P3.1 · soundness · Positive tick.
For every ABI tuple (reference, basis points, tick, price, width, remainder, steps), the claim is $`R\Rightarrow 0\lt k`$.
R is successful unit return and S uses the exact intended bounds.
A full-width band admits price zero with tick zero. The isolation lemma
shows that every such case also hits the lower endpoint. -/
theorem positive : ¬ (∀ r a k v d m s, R p r a k v d m s → 0 < k.toNat) := by
  intro h
  exact (Nat.lt_irrefl 0) (h _ _ _ _ _ _ _ (zeroTick p))

/-- Zero tick is confined to the zero-price lower endpoint. -/
theorem tickBound (h : R p r a k v d m s) :
    0 < k.toNat ∨ (v.toNat = 0 ∧ 10000 * r.toNat = r.toNat * a.toNat) := by
  rcases Nat.eq_zero_or_pos k.toNat with hz | hp
  · obtain ⟨hv,he⟩ := zeroForcesEndpoint p r a k v d m s h hz
    exact .inr ⟨hv, by simpa [hv] using he⟩
  · exact .inl hp

end Price

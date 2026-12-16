import crates.price_band.proofs.property_1.Model

open Lampe
namespace Price

theorem zeroCase (p : Prime) : R p (1,10000,0) (0,1,0,0) := by
  rw [characterize]
  unfold Actual
  decide

/-- price_band · P3.1 soundness refutation · Positive tick
Goal: R(x,w)\Rightarrow 0\lt h. Here x and w are the public and private ABI vectors.
`reference` (r) and `band_bps` (b) and `tick` (h) and `price` (a) and `width` (m) and `rest` (d) and `steps` (s). B = 10000.
The accepted boundary assignment contradicts the required conclusion. -/
theorem positiveTick (p : Prime) :
    ¬ (∀ x w, R p x w → 0 < tickN x) := by
  intro all
  have h := all _ _ (zeroCase p)
  revert h
  decide

/-- A zero tick forces zero price at the lower edge of a full-width band. -/
theorem tickBoundary (p : Prime) (x : X) (w : W) (h : R p x w) :
    0 < tickN x ∨ (priceN w = 0 ∧ widthN w = refN x ∧ 0 < refN x ∧
      rateN x = 10000 ∧ restN w = 0) := by
  obtain ⟨hb, _, eq, hw, hl, hu, grid⟩ := (characterize p x w).mp h
  by_cases hz : 0 < tickN x
  · exact Or.inl hz
  have zero : tickN x = 0 := by omega
  rw [zero, Nat.mul_zero] at grid
  have same : widthN w = refN x := by omega
  rw [same] at eq
  have bound := Nat.mul_le_mul_left (refN x) hb
  have rate : rateN x = 10000 := by
    by_contra hne
    have := Nat.mul_lt_mul_of_pos_left (show rateN x < 10000 by omega)
      (show 0 < refN x by omega)
    omega
  exact Or.inr ⟨grid, same, by omega, rate, by omega⟩

end Price

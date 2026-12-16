import crates.price_band.proofs.property_7.theorem_7
import crates.price_band.proofs.property_12.theorem_12

namespace Price

def Core (x : X) (w : W) :=
  rateN x ≤ 10000 ∧ restN w < 10000 ∧ refN x * rateN x = widthN w * 10000 + restN w ∧
  0 < tickN x ∧ priceN w = stepsN w * tickN x

def Exact (x : X) (w : W) :=
  refN x * 10000 < priceN w * 10000 + refN x * rateN x ∧
  priceN w * 10000 < refN x * 10000 + refN x * rateN x

theorem closed (p : Lampe.Prime) (x : X) (w : W) (h : R p x w) :
    refN x ≤ priceN w + widthN w ∧ priceN w ≤ refN x + widthN w :=
  ⟨lowerBound p x w h, le_of_lt (upperStrict p x w h)⟩

theorem exactInclusive (x : X) (w : W) (h : Core x w) :
    (refN x ≤ priceN w + widthN w ∧ priceN w ≤ refN x + widthN w) ↔
    (refN x * 10000 ≤ priceN w * 10000 + refN x * rateN x ∧
     priceN w * 10000 ≤ refN x * 10000 + refN x * rateN x) := by
  obtain ⟨_, hd, eq, _⟩ := h
  omega

theorem halfOpen (p : Lampe.Prime) (x : X) (w : W) (h : Core x w)
    (lo : refN x ≤ priceN w + widthN w) (hi : priceN w < refN x + widthN w) : R p x w := by
  obtain ⟨hb, hd, he, _, ht⟩ := h
  have bound := Nat.mul_le_mul_left (refN x) hb
  exact (characterize p x w).mpr ⟨hb, hd, he, by omega, lo, hi, ht⟩

theorem upperRejected (p : Lampe.Prime) :
    let x : X := (10000,100,5)
    let w : W := (10100,100,0,2020)
    Core x w ∧ refN x < priceN w + widthN w ∧ priceN w = refN x + widthN w ∧ ¬ R p x w := by
  dsimp only
  rw [characterize]
  unfold Core Actual
  decide

theorem exactLower (p : Lampe.Prime) :
    R p (10000,100,5) (9900,100,0,1980) ∧ ¬ Exact (10000,100,5) (9900,100,0,1980) :=
  ⟨edgeCase p, by unfold Exact; decide⟩

theorem fractionalRejected (p : Lampe.Prime) :
    let x : X := (10001,100,1)
    let w : W := (10101,100,100,10101)
    Core x w ∧ Exact x w ∧ ¬ R p x w := by
  dsimp only
  rw [characterize]
  unfold Core Exact Actual
  decide

end Price

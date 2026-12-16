import crates.price_band.proofs.property_1.Model
import crates.price_band.proofs.property_1.theorem_1
import crates.price_band.proofs.property_2.theorem_2
import crates.price_band.proofs.property_3.theorem_3
import crates.price_band.proofs.property_4.theorem_4
import crates.price_band.proofs.property_5.theorem_5
import crates.price_band.proofs.property_6.theorem_6

open Lampe
namespace Price

/-- price_band · P-shared.1 soundness refutation · Full soundness
Goal: R(x,w)\Rightarrow S(x,w). Here x and w are the public and private ABI vectors.
`reference` (r) and `band_bps` (b) and `tick` (h) and `price` (a) and `width` (m) and `rest` (d) and `steps` (s). B = 10000.
The accepted boundary assignment contradicts the required conclusion. -/
theorem soundness (p : Prime) :
    ¬ (∀ x w, R p x w → S x w) := by
  exact fun all => positiveTick p (fun x w h => (all x w h).2.2.2.2.2.1)

theorem retained (p : Prime) (x : X) (w : W) (h : R p x w) :
    rateN x ≤ 10000 ∧ restN w < 10000 ∧ refN x * rateN x = widthN w * 10000 + restN w ∧
    refN x ≤ priceN w + widthN w ∧ priceN w < refN x + widthN w ∧
    (0 < tickN x ∨ (priceN w = 0 ∧ widthN w = refN x ∧ 0 < refN x ∧
      rateN x = 10000 ∧ restN w = 0)) ∧ priceN w = stepsN w * tickN x :=
  ⟨rate p x w h, (division p x w h).1, (division p x w h).2,
    lowerBound p x w h, upperStrict p x w h, tickBoundary p x w h, multiple p x w h⟩

end Price

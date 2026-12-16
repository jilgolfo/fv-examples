import crates.price_band.proofs.property_1.Model

open Lampe
namespace Price

theorem edgeCase (p : Prime) : R p (10000,100,5) (9900,100,0,1980) := by
  rw [characterize]
  unfold Actual
  decide

/-- price_band · P2.2 soundness refutation · Strict lower edge
Goal: R(x,w)\Rightarrow r\lt a+m. Here x and w are the public and private ABI vectors.
`reference` (r) and `band_bps` (b) and `tick` (h) and `price` (a) and `width` (m) and `rest` (d) and `steps` (s). B = 10000.
The accepted boundary assignment contradicts the required conclusion. -/
theorem lowerStrict (p : Prime) :
    ¬ (∀ x w, R p x w → refN x < priceN w + widthN w) := by
  intro all
  have h := all _ _ (edgeCase p)
  revert h
  decide

theorem lowerBound (p : Prime) (x : X) (w : W) (h : R p x w) :
    refN x ≤ priceN w + widthN w := ((characterize p x w).mp h).2.2.2.2.1

end Price

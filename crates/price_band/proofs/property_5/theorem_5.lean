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

end Price

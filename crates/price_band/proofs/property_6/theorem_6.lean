import crates.price_band.proofs.property_1.Model

open Lampe
namespace Price

/-- price_band · P3.2 soundness · Tick count and divisibility
Goal: R(x,w)\Rightarrow a=sh. Here x and w are the public and private ABI vectors.
`reference` (r) and `band_bps` (b) and `tick` (h) and `price` (a) and `width` (m) and `rest` (d) and `steps` (s). B = 10000.
Project the guard from the exact entry characterization. -/
theorem multiple (p : Prime) :
    ∀ x w, R p x w → priceN w = stepsN w * tickN x := by
  exact fun x w h => ((characterize p x w).mp h).2.2.2.2.2.2

end Price

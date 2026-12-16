import crates.price_band.proofs.property_1.Model

open Lampe
namespace Price

/-- price_band · P1.1 soundness · Rate limit
Goal: R(x,w)\Rightarrow b\le B. Here x and w are the public and private ABI vectors.
`reference` (r) and `band_bps` (b) and `tick` (h) and `price` (a) and `width` (m) and `rest` (d) and `steps` (s). B = 10000.
Project the guard from the exact entry characterization. -/
theorem rate (p : Prime) :
    ∀ x w, R p x w → rateN x ≤ 10000 := by
  exact fun x w h => ((characterize p x w).mp h).1

end Price

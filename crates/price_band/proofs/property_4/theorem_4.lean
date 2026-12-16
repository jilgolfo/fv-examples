import crates.price_band.proofs.property_1.Model

open Lampe
namespace Price

/-- price_band · P2.3 soundness · Strict upper edge
Goal: R(x,w)\Rightarrow a\lt r+m. Here x and w are the public and private ABI vectors.
`reference` (r) and `band_bps` (b) and `tick` (h) and `price` (a) and `width` (m) and `rest` (d) and `steps` (s). B = 10000.
Project the guard from the exact entry characterization. -/
theorem upperStrict (p : Prime) :
    ∀ x w, R p x w → priceN w < refN x + widthN w := by
  exact fun x w h => ((characterize p x w).mp h).2.2.2.2.2.1

end Price

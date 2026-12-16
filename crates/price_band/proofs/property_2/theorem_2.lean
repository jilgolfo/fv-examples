import crates.price_band.proofs.property_1.Model

open Lampe
namespace Price

/-- price_band · P2.1 soundness · Canonical division
Goal: R(x,w)\Rightarrow d\lt B\land rb=mB+d. Here x and w are the public and private ABI vectors.
`reference` (r) and `band_bps` (b) and `tick` (h) and `price` (a) and `width` (m) and `rest` (d) and `steps` (s). B = 10000.
Project the guard from the exact entry characterization. -/
theorem division (p : Prime) :
    ∀ x w, R p x w → restN w < 10000 ∧ refN x * rateN x = widthN w * 10000 + restN w := by
  intro x w h
  obtain ⟨_, d, eq, _⟩ := (characterize p x w).mp h
  exact ⟨d, eq⟩

end Price

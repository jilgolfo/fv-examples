import crates.price_band.proofs.property_1.Model
import crates.price_band.proofs.property_8.theorem_8
import crates.price_band.proofs.property_9.theorem_9
import crates.price_band.proofs.property_10.theorem_10
import crates.price_band.proofs.property_11.theorem_11

open Lampe
namespace Price

/-- price_band · Q-shared.1 completeness · Full completeness
Goal: S(x,w)\Rightarrow R(x,w). Here x and w are the public and private ABI vectors.
`reference` (r) and `band_bps` (b) and `tick` (h) and `price` (a) and `width` (m) and `rest` (d) and `steps` (s). B = 10000.
Combine all guards in the reverse direction of the entry characterization. -/
theorem completeness (p : Prime) :
    ∀ x w, S x w → R p x w := by
  intro x w h
  obtain ⟨hd, he⟩ := divisionCheck x w h
  obtain ⟨hw, hl, hu⟩ := bandCheck x w h
  exact (characterize p x w).mpr
    ⟨rateCheck x w h, hd, he, hw, hl, hu, gridCheck x w h⟩

end Price

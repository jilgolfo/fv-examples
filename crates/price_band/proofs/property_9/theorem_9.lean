import crates.price_band.proofs.property_1.Model

open Lampe
namespace Price

/-- price_band · Q2.1 completeness · Realize division
Goal: S(x,w)\Rightarrow d\lt B\land rb=mB+d. Here x and w are the public and private ABI vectors.
`reference` (r) and `band_bps` (b) and `tick` (h) and `price` (a) and `width` (m) and `rest` (d) and `steps` (s). B = 10000.
Use the specified integer bounds and equalities on the same inputs. -/
theorem divisionCheck :
    ∀ x w, S x w → restN w < 10000 ∧ refN x * rateN x = widthN w * 10000 + restN w := by
  exact fun _ _ h => ⟨h.2.1, h.2.2.1⟩

end Price

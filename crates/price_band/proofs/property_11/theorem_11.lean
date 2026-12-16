import crates.price_band.proofs.property_1.Model

open Lampe
namespace Price

/-- price_band · Q3.1 completeness · Realize tick product
Goal: S(x,w)\Rightarrow a=sh. Here x and w are the public and private ABI vectors.
`reference` (r) and `band_bps` (b) and `tick` (h) and `price` (a) and `width` (m) and `rest` (d) and `steps` (s). B = 10000.
Use the specified integer bounds and equalities on the same inputs. -/
theorem gridCheck :
    ∀ x w, S x w → priceN w = stepsN w * tickN x := by
  exact fun _ _ h => h.2.2.2.2.2.2

end Price

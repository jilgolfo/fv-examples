import crates.price_band.proofs.property_1.Model

open Lampe
namespace Price

/-- price_band · Q1.1 completeness · Pass rate check
Goal: S(x,w)\Rightarrow b\le B. Here x and w are the public and private ABI vectors.
`reference` (r) and `band_bps` (b) and `tick` (h) and `price` (a) and `width` (m) and `rest` (d) and `steps` (s). B = 10000.
Use the specified integer bounds and equalities on the same inputs. -/
theorem rateCheck :
    ∀ x w, S x w → rateN x ≤ 10000 := by
  exact fun _ _ h => h.1

end Price

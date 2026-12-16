import crates.price_band.proofs.property_1.Model

open Lampe
namespace Price

/-- price_band · Q2.2 completeness · Safe band comparisons
Goal: S(x,w)\Rightarrow m\le r\land r\le a+m\land a\lt r+m. Here x and w are the public and private ABI vectors.
`reference` (r) and `band_bps` (b) and `tick` (h) and `price` (a) and `width` (m) and `rest` (d) and `steps` (s). B = 10000.
Use the specified integer bounds and equalities on the same inputs. -/
theorem bandCheck :
    ∀ x w, S x w → widthN w ≤ refN x ∧ refN x ≤ priceN w + widthN w ∧ priceN w < refN x + widthN w := by
  rintro x w ⟨hb, _, he, hl, hu, _⟩
  have bound := Nat.mul_le_mul_left (refN x) hb
  exact ⟨by omega, le_of_lt hl, hu⟩

end Price

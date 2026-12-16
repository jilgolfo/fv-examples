import crates.bid_range.proofs.property_1.Model
import crates.bid_range.proofs.property_4.theorem_4

open Lampe
namespace Bid

/-- bid_range · Q-shared.1 completeness · Full completeness
Goal: S(x,w)\Rightarrow R(x,w). Here x and w are the public and private ABI vectors.
`floor` (f) and `cap` (c) and `bid` (a).
Combine all guards in the reverse direction of the entry characterization. -/
theorem completeness (p : Prime) :
    ∀ x w, S x w → R p x w := by
  exact fun x w h => (characterize p x w).mpr (comparisons x w h)

end Bid

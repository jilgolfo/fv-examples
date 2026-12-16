import crates.bid_range.proofs.property_1.Model

open Lampe
namespace Bid

/-- bid_range · Q1.1 completeness · Realize both comparisons
Goal: S(x,w)\Rightarrow f\le a\land a\lt c. Here x and w are the public and private ABI vectors.
`floor` (f) and `cap` (c) and `bid` (a).
Use the specified integer bounds and equalities on the same inputs. -/
theorem comparisons :
    ∀ x w, S x w → Actual x w := by
  exact fun _ _ h => ⟨le_of_lt h.1, h.2⟩

end Bid

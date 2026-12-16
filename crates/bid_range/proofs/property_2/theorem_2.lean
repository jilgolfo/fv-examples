import crates.bid_range.proofs.property_1.Model

open Lampe
namespace Bid

/-- bid_range · P1.2 soundness · Strict cap
Goal: R(x,w)\Rightarrow a\lt c. Here x and w are the public and private ABI vectors.
`floor` (f) and `cap` (c) and `bid` (a).
Project the guard from the exact entry characterization. -/
theorem capStrict (p : Prime) :
    ∀ x w, R p x w → w.toNat < x.2.toNat := by
  exact fun x w h => ((characterize p x w).mp h).2

end Bid

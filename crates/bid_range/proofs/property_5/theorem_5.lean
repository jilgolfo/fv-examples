import crates.bid_range.proofs.property_1.Execution
import crates.bid_range.proofs.property_4.theorem_4

open Lampe
namespace Bid

variable (p : Lampe.Prime) (f c b : U 64)

/-- bid_range Q-shared.1 · completeness · Accept every valid bid.
For every ABI tuple (floor, cap, bid), the claim is $`S\Rightarrow R`$.
R is successful unit return and S uses the exact intended bounds.
Apply both guards to construct the successful call on these values. -/
theorem complete (h : S f c b) : R p f c b :=
  (accepted p f c b).mpr (guards f c b h)

end Bid

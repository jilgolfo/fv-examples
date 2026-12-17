import crates.bid_range.proofs.property_1.Execution

open Lampe
namespace Bid

variable (p : Lampe.Prime) (f c b : U 64)

/-- bid_range P1.2 · soundness · Strict cap.
For every ABI tuple (floor, cap, bid), the claim is $`R\Rightarrow b\lt c`$.
R is successful unit return and S uses the exact intended bounds.
Invert both assertion steps and project the strict cap. -/
theorem below (h : R p f c b) : b < c :=
  ((accepted p f c b).mp h).2

end Bid

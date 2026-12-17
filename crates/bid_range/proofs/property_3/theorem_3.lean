import crates.bid_range.proofs.property_1.Execution
import crates.bid_range.proofs.property_1.theorem_1

open Lampe
namespace Bid

variable (p : Lampe.Prime) (f c b : U 64)

/-- bid_range P-shared.1 · soundness · Both bid bounds.
For every ABI tuple (floor, cap, bid), the claim is $`R\Rightarrow S`$.
R is successful unit return and S uses the exact intended bounds.
The first conjunct would imply the refuted floor claim. -/
theorem sound : ¬ (∀ f c b, R p f c b → S f c b) := by
  intro h
  exact above p fun _ _ _ hR => (h _ _ _ hR).1

end Bid

import crates.bid_range.proofs.property_1.Execution

open Lampe
namespace Bid

variable (p : Lampe.Prime) (f c b : U 64)

theorem atFloor : R p 100 200 100 := by
  rw [accepted]
  decide

/-- bid_range P1.1 · soundness · Strict floor.
For every ABI tuple (floor, cap, bid), the claim is $`R\Rightarrow f\lt b`$.
R is successful unit return and S uses the exact intended bounds.
Refuted by the exact floor, with the cap strictly above it. -/
theorem above  : ¬ (∀ f c b, R p f c b → f < b) := by
  intro h
  exact (by decide : ¬ (100 : U 64) < 100) (h _ _ _ (atFloor p))

/-- The sealed bid cannot fall below the floor. -/
theorem floorBound (h : R p f c b) : f ≤ b := ((accepted p f c b).mp h).1

end Bid

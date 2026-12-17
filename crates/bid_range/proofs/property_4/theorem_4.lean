import crates.bid_range.proofs.property_1.Execution

open Lampe
namespace Bid

variable (p : Lampe.Prime) (f c b : U 64)

/-- bid_range Q1.1 · completeness · Both comparison guards.
For every ABI tuple (floor, cap, bid), the claim is $`S\Rightarrow f\le b\land b\lt c`$.
R is successful unit return and S uses the exact intended bounds.
Weaken strictness on the left to satisfy the comparison. -/
theorem guards (h : S f c b) : f ≤ b ∧ b < c :=
  ⟨BitVec.le_def.mpr (Nat.le_of_lt (BitVec.lt_def.mp h.1)), h.2⟩

end Bid

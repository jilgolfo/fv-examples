import crates.bid_range.proofs.property_1.Model

open Lampe
namespace Bid

theorem floorCase (p : Prime) : R p (100,200) 100 := by
  rw [characterize]
  unfold Actual
  decide

/-- bid_range · P1.1 soundness refutation · Strict floor
Goal: R(x,w)\Rightarrow f\lt a. Here x and w are the public and private ABI vectors.
`floor` (f) and `cap` (c) and `bid` (a).
The accepted boundary assignment contradicts the required conclusion. -/
theorem floorStrict (p : Prime) :
    ¬ (∀ x w, R p x w → x.1.toNat < w.toNat) := by
  intro all
  have h := all (100,200) 100 (floorCase p)
  exact (by decide : ¬ (100 : U 64).toNat < (100 : U 64).toNat) h

theorem floorBound (p : Prime) (x : X) (w : W) (h : R p x w) :
    x.1.toNat ≤ w.toNat := ((characterize p x w).mp h).1

end Bid

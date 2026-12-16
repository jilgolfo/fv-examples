import crates.bid_range.proofs.property_1.Model
import crates.bid_range.proofs.property_1.theorem_1
import crates.bid_range.proofs.property_2.theorem_2

open Lampe
namespace Bid

/-- bid_range · P-shared.1 soundness refutation · Full soundness
Goal: R(x,w)\Rightarrow S(x,w). Here x and w are the public and private ABI vectors.
`floor` (f) and `cap` (c) and `bid` (a).
The accepted boundary assignment contradicts the required conclusion. -/
theorem soundness (p : Prime) :
    ¬ (∀ x w, R p x w → S x w) := by
  exact fun all => floorStrict p (fun x w h => (all x w h).1)

theorem retained (p : Prime) (x : X) (w : W) (h : R p x w) :
    x.1.toNat ≤ w.toNat ∧ w.toNat < x.2.toNat :=
  ⟨floorBound p x w h, capStrict p x w h⟩

end Bid

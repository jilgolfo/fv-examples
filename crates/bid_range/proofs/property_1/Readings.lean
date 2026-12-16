import crates.bid_range.proofs.property_3.theorem_3
import crates.bid_range.proofs.property_5.theorem_5
namespace Bid

theorem closed (p : Lampe.Prime) (x : X) (w : W) (h : R p x w) :
    x.1.toNat ≤ w.toNat ∧ w.toNat ≤ x.2.toNat :=
  ⟨floorBound p x w h, le_of_lt (capStrict p x w h)⟩

theorem capRejected (p : Lampe.Prime) :
    (100 : Lampe.U 64).toNat < (200 : Lampe.U 64).toNat ∧
    (200 : Lampe.U 64).toNat ≤ (200 : Lampe.U 64).toNat ∧ ¬ R p (100,200) 200 := by
  rw [characterize]
  unfold Actual
  decide

end Bid

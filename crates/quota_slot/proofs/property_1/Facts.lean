import crates.quota_slot.proofs.satisfiability.theorem

open Lampe
namespace Ledger.quota_slot
set_option maxHeartbeats 1500000

def S (a b : U 32) := b.toNat < a.toNat

theorem honest : R 3 1 ∧ S 3 1 := by rw [run]; unfold S; decide

theorem endpoint : R 3 3 ∧ ¬ S 3 3 := by rw [run]; unfold S; decide

theorem first : S 3 0 ∧ ¬ R 3 0 := by rw [run]; unfold S; decide

theorem inclusive {a b : U 32} (h : R a b) : b.toNat ≤ a.toNat :=
  BitVec.le_def.mp ((run a b).mp h).2

theorem commonRange (a b : U 32) (h : S a b) : R a b ↔ b ≠ 0 := by
  rw [run, and_iff_left (BitVec.le_def.mpr (le_of_lt h))]

end Ledger.quota_slot

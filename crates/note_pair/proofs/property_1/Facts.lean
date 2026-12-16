import crates.note_pair.proofs.satisfiability.theorem

open Lampe
namespace Ledger.note_pair
set_option maxHeartbeats 1500000

def S (a b : U 64) (c : F) := a ≠ b ∧ ((a.toNat + b.toNat : Nat) : F) = c

theorem ordered (a b : U 64) (c : F) : R a b c ↔ S a b c ∧ a < b := by
  rw [run]
  unfold S
  rw [Nat.cast_add]
  exact ⟨fun h => ⟨⟨fun he => (Nat.ne_of_lt (BitVec.lt_def.mp h.1)) (congrArg BitVec.toNat he),h.2⟩,h.1⟩,fun h => ⟨h.2,h.1.2⟩⟩

theorem descending : S 5 3 8 ∧ ¬ R 5 3 8 := by rw [run]; unfold S; decide

end Ledger.note_pair

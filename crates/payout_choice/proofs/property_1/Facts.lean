import crates.payout_choice.proofs.satisfiability.theorem

open Lampe
namespace Ledger.payout_choice
set_option maxHeartbeats 1500000

def S (a b d c : F) :=
  (d = 0 ∨ d = 1) ∧ (d = 0 → c = a) ∧ (d = 1 → c = b)

theorem honest : R 5 9 0 5 ∧ S 5 9 0 5 ∧ R 5 9 1 9 ∧ S 5 9 1 9 := by
  rw [run,run]
  unfold S
  decide

theorem branches {a b d c : F} (h : R a b d c) :
    (d = 0 → c = a) ∧ (d = 1 → c = b) := by
  rw [run] at h
  constructor <;> intro hd <;> rw [h,hd] <;> ring

theorem third : R 5 9 2 13 ∧ (2 : F) ≠ 0 ∧ (2 : F) ≠ 1 ∧
    (13 : F) ≠ 5 ∧ (13 : F) ≠ 9 ∧ ¬ ∃ d : F, S 5 9 d 13 := by
  rw [run]
  refine ⟨by decide,by decide,by decide,by decide,by decide,?_⟩
  rintro ⟨d,(h|h),h0,h1⟩
  · exact (by decide : (13 : F) ≠ 5) (h0 h)
  · exact (by decide : (13 : F) ≠ 9) (h1 h)

theorem pay {a b d c : F} (h : S a b d c) : R a b d c := by
  rw [run]
  rcases h with ⟨(h|h),h0,h1⟩
  · rw [h0 h,h]; ring
  · rw [h1 h,h]; ring

end Ledger.payout_choice

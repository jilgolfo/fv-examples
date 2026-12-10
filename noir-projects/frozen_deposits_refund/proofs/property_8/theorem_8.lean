import frozen_deposits_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundArithmetic

namespace frozen_deposits_refund.properties
local instance : NeZero Acir.p := ⟨by decide⟩

open Acir AcirLib Oxide.RefundArithmetic frozen_deposits_refund.transpile_acir_lean frozen_deposits_refund.proofs.satisfiability

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Amounts of the 5 original ABI slots, in order, as natural numbers. -/
def itemAmounts (w : List (Fin p)) : List Nat :=
  [68, 153, 238, 323, 408].map (fun i => (w.getD i 0).val)

/-- Every accepted upper-side assignment conserves value in the integers. Every item and every
prefix sum is below 2^128, including the full batch. Zero-amount slots contribute zero. -/
theorem value_conservation {x w} (h : R .upper x w) :
    (x.getD 4 0).val = (itemAmounts w).sum ∧
    (∀ v ∈ itemAmounts w, v < 2 ^ 128) ∧
    ∀ n, ((itemAmounts w).take n).sum < 2 ^ 128 := by
  obtain ⟨σ, accepted, rfl, rfl⟩ := h
  change (σ 4).val = [(σ 75).val, (σ 160).val, (σ 245).val, (σ 330).val, (σ 415).val].sum ∧ (∀ v ∈ [(σ 75).val, (σ 160).val, (σ 245).val, (σ 330).val, (σ 415).val], v < 2^128) ∧ ∀ n, ([(σ 75).val, (σ 160).val, (σ 245).val, (σ 330).val, (σ 415).val].take n).sum < 2^128
  have b75 := bounded (pp := Cert.parts) accepted 0 5 75 128 rfl
  have b160 := bounded (pp := Cert.parts) accepted 0 6 160 128 rfl
  have b245 := bounded (pp := Cert.parts) accepted 0 7 245 128 rfl
  have b330 := bounded (pp := Cert.parts) accepted 0 8 330 128 rfl
  have b415 := bounded (pp := Cert.parts) accepted 0 9 415 128 rfl
  obtain ⟨s7098, b7098⟩ := add128 (pp := Cert.parts) accepted 40 175 40 176 75 160 7098 b75 b160 rfl rfl
  obtain ⟨s9250, b9250⟩ := add128 (pp := Cert.parts) accepted 54 127 54 128 7098 245 9250 b7098 b245 rfl rfl
  obtain ⟨s11402, b11402⟩ := add128 (pp := Cert.parts) accepted 68 79 68 80 9250 330 11402 b9250 b330 rfl rfl
  obtain ⟨s13554, b13554⟩ := add128 (pp := Cert.parts) accepted 82 31 82 32 11402 415 13554 b11402 b415 rfl rfl
  have total := congrArg Fin.val (eq_of_neg_add (x := 4) (y := 13554) (assertZero_at (PP := Cert.parts) accepted 82 33 rfl))
  have hs : (σ 4).val = [(σ 75).val, (σ 160).val, (σ 245).val, (σ 330).val, (σ 415).val].sum := by
    simp only [List.sum_cons, List.sum_nil]
    omega
  refine ⟨hs, ?_, ?_⟩
  · intro v hv
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
    omega
  · intro n
    have hprefix := prefix_le_total [(σ 75).val, (σ 160).val, (σ 245).val, (σ 330).val, (σ 415).val] n
    omega

/-- If the suffix from the declared active count consists of zero amounts, the public
total equals the sum over that exact active prefix of the original ABI vector. -/
theorem prefix_conservation {x w} (h : R .upper x w) (n : Nat)
    (padding : ∀ a ∈ (itemAmounts w).drop n, a = 0) :
    (x.getD 4 0).val = ((itemAmounts w).take n).sum := by
  obtain ⟨eqTotal, _, _⟩ := value_conservation h
  have zeroSum : ∀ ys : List Nat, (∀ a ∈ ys, a = 0) → ys.sum = 0 := by
    intro ys
    induction ys with
    | nil => simp
    | cons a rest ih =>
      intro all
      have ha := all a List.mem_cons_self
      have hr := ih (fun v hv => all v (List.mem_cons_of_mem _ hv))
      simp [ha, hr]
  have sums := congrArg List.sum (List.take_append_drop n (itemAmounts w))
  rw [List.sum_append, zeroSum _ padding, Nat.add_zero] at sums
  exact eqTotal.trans sums.symm

end frozen_deposits_refund.properties

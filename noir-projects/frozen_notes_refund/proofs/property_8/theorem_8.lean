import frozen_notes_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundArithmetic

namespace frozen_notes_refund.properties
local instance : NeZero Acir.p := ⟨by decide⟩

open Acir AcirLib Oxide.RefundArithmetic frozen_notes_refund.transpile_acir_lean frozen_notes_refund.proofs.satisfiability

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Amounts of the 20 original ABI slots, in order, as natural numbers. -/
def itemAmounts (w : List (Fin p)) : List Nat :=
  [53, 145, 237, 329, 421, 513, 605, 697, 789, 881, 973, 1065, 1157, 1249, 1341, 1433, 1525, 1617, 1709, 1801].map (fun i => (w.getD i 0).val)

/-- Every accepted upper-side assignment conserves value in the integers. Every item and every
prefix sum is below 2^128, including the full batch. Zero-amount slots contribute zero. -/
theorem value_conservation {x w} (h : R .upper x w) :
    (x.getD 5 0).val = (itemAmounts w).sum ∧
    (∀ v ∈ itemAmounts w, v < 2 ^ 128) ∧
    ∀ n, ((itemAmounts w).take n).sum < 2 ^ 128 := by
  obtain ⟨σ, accepted, rfl, rfl⟩ := h
  change (σ 5).val = [(σ 61).val, (σ 153).val, (σ 245).val, (σ 337).val, (σ 429).val, (σ 521).val, (σ 613).val, (σ 705).val, (σ 797).val, (σ 889).val, (σ 981).val, (σ 1073).val, (σ 1165).val, (σ 1257).val, (σ 1349).val, (σ 1441).val, (σ 1533).val, (σ 1625).val, (σ 1717).val, (σ 1809).val].sum ∧ (∀ v ∈ [(σ 61).val, (σ 153).val, (σ 245).val, (σ 337).val, (σ 429).val, (σ 521).val, (σ 613).val, (σ 705).val, (σ 797).val, (σ 889).val, (σ 981).val, (σ 1073).val, (σ 1165).val, (σ 1257).val, (σ 1349).val, (σ 1441).val, (σ 1533).val, (σ 1625).val, (σ 1717).val, (σ 1809).val], v < 2^128) ∧ ∀ n, ([(σ 61).val, (σ 153).val, (σ 245).val, (σ 337).val, (σ 429).val, (σ 521).val, (σ 613).val, (σ 705).val, (σ 797).val, (σ 889).val, (σ 981).val, (σ 1073).val, (σ 1165).val, (σ 1257).val, (σ 1349).val, (σ 1441).val, (σ 1533).val, (σ 1625).val, (σ 1717).val, (σ 1809).val].take n).sum < 2^128
  have b61 := bounded (pp := Cert.parts) accepted 0 5 61 128 rfl
  have b153 := bounded (pp := Cert.parts) accepted 0 6 153 128 rfl
  have b245 := bounded (pp := Cert.parts) accepted 0 7 245 128 rfl
  have b337 := bounded (pp := Cert.parts) accepted 0 8 337 128 rfl
  have b429 := bounded (pp := Cert.parts) accepted 0 9 429 128 rfl
  have b521 := bounded (pp := Cert.parts) accepted 0 10 521 128 rfl
  have b613 := bounded (pp := Cert.parts) accepted 0 11 613 128 rfl
  have b705 := bounded (pp := Cert.parts) accepted 0 12 705 128 rfl
  have b797 := bounded (pp := Cert.parts) accepted 0 13 797 128 rfl
  have b889 := bounded (pp := Cert.parts) accepted 0 14 889 128 rfl
  have b981 := bounded (pp := Cert.parts) accepted 0 15 981 128 rfl
  have b1073 := bounded (pp := Cert.parts) accepted 0 16 1073 128 rfl
  have b1165 := bounded (pp := Cert.parts) accepted 0 17 1165 128 rfl
  have b1257 := bounded (pp := Cert.parts) accepted 0 18 1257 128 rfl
  have b1349 := bounded (pp := Cert.parts) accepted 0 19 1349 128 rfl
  have b1441 := bounded (pp := Cert.parts) accepted 0 20 1441 128 rfl
  have b1533 := bounded (pp := Cert.parts) accepted 0 21 1533 128 rfl
  have b1625 := bounded (pp := Cert.parts) accepted 0 22 1625 128 rfl
  have b1717 := bounded (pp := Cert.parts) accepted 0 23 1717 128 rfl
  have b1809 := bounded (pp := Cert.parts) accepted 0 24 1809 128 rfl
  obtain ⟨s4336, b4336⟩ := add128 (pp := Cert.parts) accepted 11 72 11 73 61 153 4336 b61 b153 rfl rfl
  obtain ⟨s5051, b5051⟩ := add128 (pp := Cert.parts) accepted 14 178 14 179 4336 245 5051 b4336 b245 rfl rfl
  obtain ⟨s5766, b5766⟩ := add128 (pp := Cert.parts) accepted 18 84 18 85 5051 337 5766 b5051 b337 rfl rfl
  obtain ⟨s6481, b6481⟩ := add128 (pp := Cert.parts) accepted 21 190 21 191 5766 429 6481 b5766 b429 rfl rfl
  obtain ⟨s7196, b7196⟩ := add128 (pp := Cert.parts) accepted 25 96 25 97 6481 521 7196 b6481 b521 rfl rfl
  obtain ⟨s7911, b7911⟩ := add128 (pp := Cert.parts) accepted 29 2 29 3 7196 613 7911 b7196 b613 rfl rfl
  obtain ⟨s8626, b8626⟩ := add128 (pp := Cert.parts) accepted 32 108 32 109 7911 705 8626 b7911 b705 rfl rfl
  obtain ⟨s9341, b9341⟩ := add128 (pp := Cert.parts) accepted 36 14 36 15 8626 797 9341 b8626 b797 rfl rfl
  obtain ⟨s10056, b10056⟩ := add128 (pp := Cert.parts) accepted 39 120 39 121 9341 889 10056 b9341 b889 rfl rfl
  obtain ⟨s10771, b10771⟩ := add128 (pp := Cert.parts) accepted 43 26 43 27 10056 981 10771 b10056 b981 rfl rfl
  obtain ⟨s11486, b11486⟩ := add128 (pp := Cert.parts) accepted 46 132 46 133 10771 1073 11486 b10771 b1073 rfl rfl
  obtain ⟨s12201, b12201⟩ := add128 (pp := Cert.parts) accepted 50 38 50 39 11486 1165 12201 b11486 b1165 rfl rfl
  obtain ⟨s12916, b12916⟩ := add128 (pp := Cert.parts) accepted 53 144 53 145 12201 1257 12916 b12201 b1257 rfl rfl
  obtain ⟨s13631, b13631⟩ := add128 (pp := Cert.parts) accepted 57 50 57 51 12916 1349 13631 b12916 b1349 rfl rfl
  obtain ⟨s14346, b14346⟩ := add128 (pp := Cert.parts) accepted 60 156 60 157 13631 1441 14346 b13631 b1441 rfl rfl
  obtain ⟨s15061, b15061⟩ := add128 (pp := Cert.parts) accepted 64 62 64 63 14346 1533 15061 b14346 b1533 rfl rfl
  obtain ⟨s15776, b15776⟩ := add128 (pp := Cert.parts) accepted 67 168 67 169 15061 1625 15776 b15061 b1625 rfl rfl
  obtain ⟨s16491, b16491⟩ := add128 (pp := Cert.parts) accepted 71 74 71 75 15776 1717 16491 b15776 b1717 rfl rfl
  obtain ⟨s17206, b17206⟩ := add128 (pp := Cert.parts) accepted 74 180 74 181 16491 1809 17206 b16491 b1809 rfl rfl
  have total := congrArg Fin.val (eq_of_neg_add (x := 5) (y := 17206) (assertZero_at (PP := Cert.parts) accepted 74 182 rfl))
  have hs : (σ 5).val = [(σ 61).val, (σ 153).val, (σ 245).val, (σ 337).val, (σ 429).val, (σ 521).val, (σ 613).val, (σ 705).val, (σ 797).val, (σ 889).val, (σ 981).val, (σ 1073).val, (σ 1165).val, (σ 1257).val, (σ 1349).val, (σ 1441).val, (σ 1533).val, (σ 1625).val, (σ 1717).val, (σ 1809).val].sum := by
    simp only [List.sum_cons, List.sum_nil]
    omega
  refine ⟨hs, ?_, ?_⟩
  · intro v hv
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
    omega
  · intro n
    have hprefix := prefix_le_total [(σ 61).val, (σ 153).val, (σ 245).val, (σ 337).val, (σ 429).val, (σ 521).val, (σ 613).val, (σ 705).val, (σ 797).val, (σ 889).val, (σ 981).val, (σ 1073).val, (σ 1165).val, (σ 1257).val, (σ 1349).val, (σ 1441).val, (σ 1533).val, (σ 1625).val, (σ 1717).val, (σ 1809).val] n
    omega

/-- If the suffix from the declared active count consists of zero amounts, the public
total equals the sum over that exact active prefix of the original ABI vector. -/
theorem prefix_conservation {x w} (h : R .upper x w) (n : Nat)
    (padding : ∀ a ∈ (itemAmounts w).drop n, a = 0) :
    (x.getD 5 0).val = ((itemAmounts w).take n).sum := by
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

end frozen_notes_refund.properties

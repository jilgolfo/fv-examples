import frozen_deposits_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundSum

namespace frozen_deposits_refund.properties
open Acir AcirLib Oxide.RefundArithmetic Oxide.RefundSum frozen_deposits_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Amount coordinates of the original ABI batch. -/
def slotValues (σ : Assignment) : List Nat := [75, 160, 245, 330, 415].map (fun i => (σ i).val)

/-- Assign each internal sum wire its exact prefix sum and preserve all other wires. -/
def withSubtotals (σ : Assignment) (w : Nat) : Fin p :=
  if w < 1005 then σ w else match w with
  | 7098 => Fin.ofNat p ((slotValues σ).take 2).sum
  | 9250 => Fin.ofNat p ((slotValues σ).take 3).sum
  | 11402 => Fin.ofNat p ((slotValues σ).take 4).sum
  | 13554 => Fin.ofNat p ((slotValues σ).take 5).sum
  | i => σ i

/-- Coordinates of each certified addition, its range gate and the public total equality. -/
def sumGates : List (Nat × Nat) := [(40, 175), (40, 176), (54, 127), (54, 128), (68, 79), (68, 80), (82, 31), (82, 32), (82, 33)]

/-- Every batch whose integer sum fits and equals the proposed public amount admits one
assignment to all its accumulation gates. This assignment preserves every ABI input and return. -/
theorem realize_subtotals (σ : Assignment) (limit : (slotValues σ).sum < 2^128)
    (total : (σ ABI.amount.first).val = (slotValues σ).sum) :
    ∃ τ : Assignment,
      (∀ i, i < 1005 → τ i = σ i) ∧
      ∀ jk ∈ sumGates, GateAt Cert.parts τ jk.1 jk.2 := by
  change (σ 4).val = (slotValues σ).sum at total
  let τ := withSubtotals σ
  refine ⟨τ, ?_, ?_⟩
  · intro i hi
    exact ite_eq_left hi
  have add2 := addition (pp := Cert.parts) τ 40 175 40 176 75 160 7098 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 2).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 2).sum = (σ 75).val + (σ 160).val
    simp [slotValues]) (by
    change (Fin.ofNat p ((slotValues σ).take 2).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add3 := addition (pp := Cert.parts) τ 54 127 54 128 7098 245 9250 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 3).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 3).sum = (Fin.ofNat p ((slotValues σ).take 2).sum).val + (σ 245).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 2 (by change 2 < 5; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 3).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add4 := addition (pp := Cert.parts) τ 68 79 68 80 9250 330 11402 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 4).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 4).sum = (Fin.ofNat p ((slotValues σ).take 3).sum).val + (σ 330).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 3 (by change 3 < 5; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 4).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add5 := addition (pp := Cert.parts) τ 82 31 82 32 11402 415 13554 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 5).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 5).sum = (Fin.ofNat p ((slotValues σ).take 4).sum).val + (σ 415).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 4 (by change 4 < 5; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 5).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have output := terminal (pp := Cert.parts) τ 82 33 4 13554 rfl (by
    change (Fin.ofNat p ((slotValues σ).take 5).sum).val = (σ 4).val
    rw [canonPrefix _ _ limit, total]
    rfl)
  intro jk mem
  simp only [sumGates, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact add2.1
  · exact add2.2
  · exact add3.1
  · exact add3.2
  · exact add4.1
  · exact add4.2
  · exact add5.1
  · exact add5.2
  · exact output

end frozen_deposits_refund.properties

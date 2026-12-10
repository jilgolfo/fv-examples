import frozen_deposits_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundPadding

namespace frozen_deposits_refund.properties
open Acir AcirLib Oxide.RefundPadding Oxide.RefundSum frozen_deposits_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- ABI amounts, internal item digests and ABI return positions, in slot order. -/
def outputSlots : List (Nat × Nat × Nat) := [(75, 4548, 1000), (160, 6700, 1001), (245, 8852, 1002), (330, 11004, 1003), (415, 13156, 1004)]

def outputGates : List (Nat × Nat) := [(122, 186), (122, 187), (122, 188), (122, 189), (122, 190)]

/-- Given each computed slot digest and its prescribed public result, one assignment to all masks
satisfies every selection gate, preserving the original ABI and the input digests at those gates. -/
theorem realize_return_selections (σ : Assignment)
    (returns : ∀ s ∈ outputSlots, (σ s.2.2).val = if (σ s.1).val = 0 then 0 else (σ s.2.1).val) :
    ∃ τ : Assignment, (∀ i, i < 1005 → τ i = σ i) ∧
      (∀ s ∈ outputSlots, τ s.2.1 = σ s.2.1) ∧
      ∀ jk ∈ outputGates, GateAt Cert.parts τ jk.1 jk.2 := by
  let τ : Assignment := fun w => if w < 1005 then σ w else match w with
    | 4945 => if (σ 75).val = 0 then 0 else 1
    | 7096 => if (σ 160).val = 0 then 0 else 1
    | 9248 => if (σ 245).val = 0 then 0 else 1
    | 11400 => if (σ 330).val = 0 then 0 else 1
    | 13552 => if (σ 415).val = 0 then 0 else 1
    | w => σ w
  refine ⟨τ, fun _ h => ite_eq_left h, ?_, ?_⟩
  · intro s hs
    simp only [outputSlots, List.mem_cons, List.not_mem_nil, or_false] at hs
    rcases hs with rfl | rfl | rfl | rfl | rfl <;> rfl
  intro slot mem
  simp only [outputGates, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl
  · apply fillReturn (pp := Cert.parts) τ 122 186 75 4548 4945 1000 rfl
    · by_cases zero : (σ 75).val = 0
      · change ((if (σ 75).val = 0 then (0 : Fin p) else 1).val) = if (σ 75).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 75).val = 0 then (0 : Fin p) else 1).val) = if (σ 75).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (75,4548,1000) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 122 187 160 6700 7096 1001 rfl
    · by_cases zero : (σ 160).val = 0
      · change ((if (σ 160).val = 0 then (0 : Fin p) else 1).val) = if (σ 160).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 160).val = 0 then (0 : Fin p) else 1).val) = if (σ 160).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (160,6700,1001) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 122 188 245 8852 9248 1002 rfl
    · by_cases zero : (σ 245).val = 0
      · change ((if (σ 245).val = 0 then (0 : Fin p) else 1).val) = if (σ 245).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 245).val = 0 then (0 : Fin p) else 1).val) = if (σ 245).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (245,8852,1002) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 122 189 330 11004 11400 1003 rfl
    · by_cases zero : (σ 330).val = 0
      · change ((if (σ 330).val = 0 then (0 : Fin p) else 1).val) = if (σ 330).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 330).val = 0 then (0 : Fin p) else 1).val) = if (σ 330).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (330,11004,1003) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 122 190 415 13156 13552 1004 rfl
    · by_cases zero : (σ 415).val = 0
      · change ((if (σ 415).val = 0 then (0 : Fin p) else 1).val) = if (σ 415).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 415).val = 0 then (0 : Fin p) else 1).val) = if (σ 415).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (415,13156,1004) (by decide)

end frozen_deposits_refund.properties

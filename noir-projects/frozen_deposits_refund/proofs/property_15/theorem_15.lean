import frozen_deposits_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundPadding

namespace frozen_deposits_refund.properties
open Acir AcirLib Oxide.RefundPadding Oxide.RefundSum frozen_deposits_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- For each original amount and public return, identify its activity mask and the lower-side gates. -/
def slotPaddingGates : List ((Nat × Nat × Nat) × List (Nat × Nat)) := [
  ((75, 1000, 4945), [(27, 14), (27, 15), (27, 16), (27, 19), (122, 186)]),
  ((160, 1001, 7096), [(40, 164), (40, 165), (40, 166), (40, 169), (122, 187)]),
  ((245, 1002, 9248), [(54, 116), (54, 117), (54, 118), (54, 121), (122, 188)]),
  ((330, 1003, 11400), [(68, 68), (68, 69), (68, 70), (68, 73), (122, 189)]),
  ((415, 1004, 13552), [(82, 20), (82, 21), (82, 22), (82, 25), (122, 190)])]

/-- Any individual padding slot with its prescribed zero return can populate its guard and output
on the lower side while preserving all ABI coordinates. Other slots and their compatibility are open. -/
theorem realize_padding_slot (σ : Assignment) :
    ∀ spec ∈ slotPaddingGates, (σ spec.1.1).val = 0 → (σ spec.1.2.1).val = 0 →
      ∃ τ : Assignment, (∀ i, i < 1005 → τ i = σ i) ∧ (τ spec.1.2.2).val = 0 ∧
        ∀ jk ∈ spec.2, GateAt Cert.parts τ jk.1 jk.2 := by
  intro slot mem
  simp only [slotPaddingGates, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl
  · exact fillPadding (pp := Cert.parts) σ 1005 10 75 4942 4943 4945 4548 1000 [(27, 14), (27, 15), (27, 16)] [(27, 19)] [(122, 186)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 1005 10 160 7093 7094 7096 6700 1001 [(40, 164), (40, 165), (40, 166)] [(40, 169)] [(122, 187)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 1005 10 245 9245 9246 9248 8852 1002 [(54, 116), (54, 117), (54, 118)] [(54, 121)] [(122, 188)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 1005 10 330 11397 11398 11400 11004 1003 [(68, 68), (68, 69), (68, 70)] [(68, 73)] [(122, 189)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 1005 10 415 13549 13550 13552 13156 1004 [(82, 20), (82, 21), (82, 22)] [(82, 25)] [(122, 190)]
      (by decide) (by decide) (by decide) rfl rfl rfl

end frozen_deposits_refund.properties

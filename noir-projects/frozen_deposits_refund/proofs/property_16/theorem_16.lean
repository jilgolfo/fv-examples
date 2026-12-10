import frozen_deposits_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundRootConstruction

namespace frozen_deposits_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundRootConstruction Oxide.RefundSum frozen_deposits_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Final item tree child witnesses, compression output and certified coordinates by slot. -/
def itemTerminalGates : List ((Nat × Nat × Nat) × (Nat × Nat)) := [
  ((4535,4536,4537), (24, 176)),
  ((6689,6690,6691), (38, 129)),
  ((8841,8842,8843), (52, 81)),
  ((10993,10994,10995), (66, 33)),
  ((13145,13146,13147), (79, 185))]

/-- The last compression of any prescribed item opening can realize the original frozen root
on the lower side while preserving all ABI fields and both children. -/
theorem realize_item_root (σ : Assignment) :
    ∀ slot ∈ itemTerminalGates, (σ (ABI.frozen_tip.first + 2)).val = hashPair 2982624097 (σ slot.1.1).val (σ slot.1.2.1).val →
      ∃ τ : Assignment, (∀ w, w < 1005 → τ w = σ w) ∧ τ slot.1.1 = σ slot.1.1 ∧ τ slot.1.2.1 = σ slot.1.2.1 ∧
        τ slot.1.2.2 = σ (ABI.frozen_tip.first + 2) ∧ GateAt Cert.parts τ slot.2.1 slot.2.2 := by
  intro slot mem
  simp only [itemTerminalGates, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 1005 2982624097 10 4535 4536 1091 1094 4537 4538 4539 4540 2 160 2 165 24 176
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 1005 2982624097 10 6689 6690 1091 1094 6691 6692 6693 6694 2 160 2 165 38 129
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 1005 2982624097 10 8841 8842 1091 1094 8843 8844 8845 8846 2 160 2 165 52 81
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 1005 2982624097 10 10993 10994 1091 1094 10995 10996 10997 10998 2 160 2 165 66 33
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 1005 2982624097 10 13145 13146 1091 1094 13147 13148 13149 13150 2 160 2 165 79 185
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩

end frozen_deposits_refund.properties

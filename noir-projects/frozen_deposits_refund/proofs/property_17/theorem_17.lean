import frozen_deposits_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundRootConstruction

namespace frozen_deposits_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundRootConstruction Oxide.RefundSum frozen_deposits_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Final predecessor tree child witnesses, compression output and certified coordinates by slot. -/
def predecessorTerminalGates : List ((Nat × Nat × Nat) × (Nat × Nat)) := [
  ((4936,4937,4938), (27, 13)),
  ((7087,7088,7089), (40, 163)),
  ((9239,9240,9241), (54, 115)),
  ((11391,11392,11393), (68, 67)),
  ((13543,13544,13545), (82, 19))]

/-- The last compression of any prescribed predecessor opening can realize the original frozen root
on the lower side while preserving all ABI fields and both children. -/
theorem realize_predecessor_root (σ : Assignment) :
    ∀ slot ∈ predecessorTerminalGates, (σ (ABI.frozen_tip.first + 6)).val = hashPair 1157584160 (σ slot.1.1).val (σ slot.1.2.1).val →
      ∃ τ : Assignment, (∀ w, w < 1005 → τ w = σ w) ∧ τ slot.1.1 = σ slot.1.1 ∧ τ slot.1.2.1 = σ slot.1.2.1 ∧
        τ slot.1.2.2 = σ (ABI.frozen_tip.first + 6) ∧ GateAt Cert.parts τ slot.2.1 slot.2.2 := by
  intro slot mem
  simp only [predecessorTerminalGates, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 1005 1157584160 14 4936 4937 4689 1094 4938 4939 4940 4941 26 5 2 165 27 13
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 1005 1157584160 14 7087 7088 4689 1094 7089 7090 7091 7092 26 5 2 165 40 163
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 1005 1157584160 14 9239 9240 4689 1094 9241 9242 9243 9244 26 5 2 165 54 115
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 1005 1157584160 14 11391 11392 4689 1094 11393 11394 11395 11396 26 5 2 165 68 67
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 1005 1157584160 14 13543 13544 4689 1094 13545 13546 13547 13548 26 5 2 165 82 19
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩

end frozen_deposits_refund.properties

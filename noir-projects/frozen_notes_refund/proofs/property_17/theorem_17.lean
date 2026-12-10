import frozen_notes_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundRootConstruction

namespace frozen_notes_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundRootConstruction Oxide.RefundSum frozen_notes_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Final predecessor tree child witnesses, compression output and certified coordinates by slot. -/
def predecessorTerminalGates : List ((Nat × Nat × Nat) × (Nat × Nat)) := [
  ((3611,3612,3613), (7, 156)),
  ((4325,4326,4327), (11, 60)),
  ((5040,5041,5042), (14, 166)),
  ((5755,5756,5757), (18, 72)),
  ((6470,6471,6472), (21, 178)),
  ((7185,7186,7187), (25, 84)),
  ((7900,7901,7902), (28, 190)),
  ((8615,8616,8617), (32, 96)),
  ((9330,9331,9332), (36, 2)),
  ((10045,10046,10047), (39, 108)),
  ((10760,10761,10762), (43, 14)),
  ((11475,11476,11477), (46, 120)),
  ((12190,12191,12192), (50, 26)),
  ((12905,12906,12907), (53, 132)),
  ((13620,13621,13622), (57, 38)),
  ((14335,14336,14337), (60, 144)),
  ((15050,15051,15052), (64, 50)),
  ((15765,15766,15767), (67, 156)),
  ((16480,16481,16482), (71, 62)),
  ((17195,17196,17197), (74, 168))]

/-- The last compression of any prescribed predecessor opening can realize the original frozen root
on the lower side while preserving all ABI fields and both children. -/
theorem realize_predecessor_root (σ : Assignment) :
    ∀ slot ∈ predecessorTerminalGates, (σ (ABI.frozen_tip.first + 6)).val = hashPair 1157584160 (σ slot.1.1).val (σ slot.1.2.1).val →
      ∃ τ : Assignment, (∀ w, w < 2435 → τ w = σ w) ∧ τ slot.1.1 = σ slot.1.1 ∧ τ slot.1.2.1 = σ slot.1.2.1 ∧
        τ slot.1.2.2 = σ (ABI.frozen_tip.first + 6) ∧ GateAt Cert.parts τ slot.2.1 slot.2.2 := by
  intro slot mem
  simp only [predecessorTerminalGates, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 3611 3612 3364 2524 3613 3614 3615 3616 6 148 2 180 7 156
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 4325 4326 3364 2524 4327 4328 4329 4330 6 148 2 180 11 60
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 5040 5041 3364 2524 5042 5043 5044 5045 6 148 2 180 14 166
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 5755 5756 3364 2524 5757 5758 5759 5760 6 148 2 180 18 72
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 6470 6471 3364 2524 6472 6473 6474 6475 6 148 2 180 21 178
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 7185 7186 3364 2524 7187 7188 7189 7190 6 148 2 180 25 84
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 7900 7901 3364 2524 7902 7903 7904 7905 6 148 2 180 28 190
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 8615 8616 3364 2524 8617 8618 8619 8620 6 148 2 180 32 96
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 9330 9331 3364 2524 9332 9333 9334 9335 6 148 2 180 36 2
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 10045 10046 3364 2524 10047 10048 10049 10050 6 148 2 180 39 108
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 10760 10761 3364 2524 10762 10763 10764 10765 6 148 2 180 43 14
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 11475 11476 3364 2524 11477 11478 11479 11480 6 148 2 180 46 120
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 12190 12191 3364 2524 12192 12193 12194 12195 6 148 2 180 50 26
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 12905 12906 3364 2524 12907 12908 12909 12910 6 148 2 180 53 132
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 13620 13621 3364 2524 13622 13623 13624 13625 6 148 2 180 57 38
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 14335 14336 3364 2524 14337 14338 14339 14340 6 148 2 180 60 144
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 15050 15051 3364 2524 15052 15053 15054 15055 6 148 2 180 64 50
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 15765 15766 3364 2524 15767 15768 15769 15770 6 148 2 180 67 156
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 16480 16481 3364 2524 16482 16483 16484 16485 6 148 2 180 71 62
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 1157584160 14 17195 17196 3364 2524 17197 17198 17199 17200 6 148 2 180 74 168
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩

end frozen_notes_refund.properties

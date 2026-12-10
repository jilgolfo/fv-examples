import frozen_notes_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundRootConstruction

namespace frozen_notes_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundRootConstruction Oxide.RefundSum frozen_notes_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Final item tree child witnesses, compression output and certified coordinates by slot. -/
def itemTerminalGates : List ((Nat × Nat × Nat) × (Nat × Nat)) := [
  ((3221,3222,3223), (5, 124)),
  ((3936,3937,3938), (9, 29)),
  ((4651,4652,4653), (12, 135)),
  ((5366,5367,5368), (16, 41)),
  ((6081,6082,6083), (19, 147)),
  ((6796,6797,6798), (23, 53)),
  ((7511,7512,7513), (26, 159)),
  ((8226,8227,8228), (30, 65)),
  ((8941,8942,8943), (33, 171)),
  ((9656,9657,9658), (37, 77)),
  ((10371,10372,10373), (40, 183)),
  ((11086,11087,11088), (44, 89)),
  ((11801,11802,11803), (47, 195)),
  ((12516,12517,12518), (51, 101)),
  ((13231,13232,13233), (55, 7)),
  ((13946,13947,13948), (58, 113)),
  ((14661,14662,14663), (62, 19)),
  ((15376,15377,15378), (65, 125)),
  ((16091,16092,16093), (69, 31)),
  ((16806,16807,16808), (72, 137))]

/-- The last compression of any prescribed item opening can realize the original frozen root
on the lower side while preserving all ABI fields and both children. -/
theorem realize_item_root (σ : Assignment) :
    ∀ slot ∈ itemTerminalGates, (σ (ABI.frozen_tip.first + 4)).val = hashPair 2982624097 (σ slot.1.1).val (σ slot.1.2.1).val →
      ∃ τ : Assignment, (∀ w, w < 2435 → τ w = σ w) ∧ τ slot.1.1 = σ slot.1.1 ∧ τ slot.1.2.1 = σ slot.1.2.1 ∧
        τ slot.1.2.2 = σ (ABI.frozen_tip.first + 4) ∧ GateAt Cert.parts τ slot.2.1 slot.2.2 := by
  intro slot mem
  simp only [itemTerminalGates, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 3221 3222 2521 2524 3223 3224 3225 3226 2 175 2 180 5 124
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 3936 3937 2521 2524 3938 3939 3940 3941 2 175 2 180 9 29
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 4651 4652 2521 2524 4653 4654 4655 4656 2 175 2 180 12 135
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 5366 5367 2521 2524 5368 5369 5370 5371 2 175 2 180 16 41
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 6081 6082 2521 2524 6083 6084 6085 6086 2 175 2 180 19 147
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 6796 6797 2521 2524 6798 6799 6800 6801 2 175 2 180 23 53
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 7511 7512 2521 2524 7513 7514 7515 7516 2 175 2 180 26 159
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 8226 8227 2521 2524 8228 8229 8230 8231 2 175 2 180 30 65
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 8941 8942 2521 2524 8943 8944 8945 8946 2 175 2 180 33 171
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 9656 9657 2521 2524 9658 9659 9660 9661 2 175 2 180 37 77
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 10371 10372 2521 2524 10373 10374 10375 10376 2 175 2 180 40 183
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 11086 11087 2521 2524 11088 11089 11090 11091 2 175 2 180 44 89
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 11801 11802 2521 2524 11803 11804 11805 11806 2 175 2 180 47 195
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 12516 12517 2521 2524 12518 12519 12520 12521 2 175 2 180 51 101
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 13231 13232 2521 2524 13233 13234 13235 13236 2 175 2 180 55 7
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 13946 13947 2521 2524 13948 13949 13950 13951 2 175 2 180 58 113
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 14661 14662 2521 2524 14663 14664 14665 14666 2 175 2 180 62 19
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 15376 15377 2521 2524 15378 15379 15380 15381 2 175 2 180 65 125
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 16091 16092 2521 2524 16093 16094 16095 16096 2 175 2 180 69 31
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩
  · intro rootEq
    obtain ⟨τ,keep,hl,hr,out,_,_,proof⟩ := fillRoot (pp := Cert.parts) σ 2435 2982624097 12 16806 16807 2521 2524 16808 16809 16810 16811 2 175 2 180 72 137
      (by decide) (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw; omega) (by decide) rfl rfl rfl rootEq
    exact ⟨τ,keep,hl,hr,out,proof⟩

end frozen_notes_refund.properties

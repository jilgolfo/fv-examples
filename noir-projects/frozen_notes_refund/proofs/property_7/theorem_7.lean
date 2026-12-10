import frozen_notes_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundSlots

namespace frozen_notes_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundSlots AcirLib.Gadgets frozen_notes_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Original amount and two children at the last predecessor tree compression for every slot. -/
def predecessorRootInputs : List (Nat × Nat × Nat) := [(61, 3611, 3612), (153, 4325, 4326), (245, 5040, 5041), (337, 5755, 5756), (429, 6470, 6471), (521, 7185, 7186), (613, 7900, 7901), (705, 8615, 8616), (797, 9330, 9331), (889, 10045, 10046), (981, 10760, 10761), (1073, 11475, 11476), (1165, 12190, 12191), (1257, 12905, 12906), (1349, 13620, 13621), (1441, 14335, 14336), (1533, 15050, 15051), (1625, 15765, 15766), (1717, 16480, 16481), (1809, 17195, 17196)]

/-- Every active slot binds its last predecessor compression to the original frozen-header root.
This theorem assumes the field law for the activity test. The complete leaf and path have separate obligations. -/
theorem predecessor_root_binding (field : NoZeroDivisors) (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    ∀ slot ∈ predecessorRootInputs, (σ slot.1).val ≠ 0 →
      (σ (ABI.frozen_tip.first + 6)).val = hashPair 1157584160 (σ slot.2.1).val (σ slot.2.2).val := by
  intro slot mem
  simp only [predecessorRootInputs, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(7, 157), (7, 158), (7, 159)] [(7, 162)] 8 61 3617 3618 3620 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 7 164 14 3613 3620 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 7 156 3364 3611 3612 2524 3613 3614 3615 3616 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(11, 61), (11, 62), (11, 63)] [(11, 66)] 8 153 4331 4332 4334 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 11 68 14 4327 4334 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 11 60 3364 4325 4326 2524 4327 4328 4329 4330 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(14, 167), (14, 168), (14, 169)] [(14, 172)] 8 245 5046 5047 5049 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 14 174 14 5042 5049 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 14 166 3364 5040 5041 2524 5042 5043 5044 5045 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(18, 73), (18, 74), (18, 75)] [(18, 78)] 8 337 5761 5762 5764 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 18 80 14 5757 5764 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 18 72 3364 5755 5756 2524 5757 5758 5759 5760 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(21, 179), (21, 180), (21, 181)] [(21, 184)] 8 429 6476 6477 6479 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 21 186 14 6472 6479 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 21 178 3364 6470 6471 2524 6472 6473 6474 6475 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(25, 85), (25, 86), (25, 87)] [(25, 90)] 8 521 7191 7192 7194 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 25 92 14 7187 7194 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 25 84 3364 7185 7186 2524 7187 7188 7189 7190 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(28, 191), (28, 192), (28, 193)] [(28, 196)] 8 613 7906 7907 7909 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 28 198 14 7902 7909 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 28 190 3364 7900 7901 2524 7902 7903 7904 7905 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(32, 97), (32, 98), (32, 99)] [(32, 102)] 8 705 8621 8622 8624 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 32 104 14 8617 8624 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 32 96 3364 8615 8616 2524 8617 8618 8619 8620 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(36, 3), (36, 4), (36, 5)] [(36, 8)] 8 797 9336 9337 9339 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 36 10 14 9332 9339 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 36 2 3364 9330 9331 2524 9332 9333 9334 9335 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(39, 109), (39, 110), (39, 111)] [(39, 114)] 8 889 10051 10052 10054 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 39 116 14 10047 10054 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 39 108 3364 10045 10046 2524 10047 10048 10049 10050 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(43, 15), (43, 16), (43, 17)] [(43, 20)] 8 981 10766 10767 10769 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 43 22 14 10762 10769 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 43 14 3364 10760 10761 2524 10762 10763 10764 10765 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(46, 121), (46, 122), (46, 123)] [(46, 126)] 8 1073 11481 11482 11484 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 46 128 14 11477 11484 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 46 120 3364 11475 11476 2524 11477 11478 11479 11480 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(50, 27), (50, 28), (50, 29)] [(50, 32)] 8 1165 12196 12197 12199 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 50 34 14 12192 12199 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 50 26 3364 12190 12191 2524 12192 12193 12194 12195 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(53, 133), (53, 134), (53, 135)] [(53, 138)] 8 1257 12911 12912 12914 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 53 140 14 12907 12914 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 53 132 3364 12905 12906 2524 12907 12908 12909 12910 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(57, 39), (57, 40), (57, 41)] [(57, 44)] 8 1349 13626 13627 13629 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 57 46 14 13622 13629 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 57 38 3364 13620 13621 2524 13622 13623 13624 13625 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(60, 145), (60, 146), (60, 147)] [(60, 150)] 8 1441 14341 14342 14344 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 60 152 14 14337 14344 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 60 144 3364 14335 14336 2524 14337 14338 14339 14340 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(64, 51), (64, 52), (64, 53)] [(64, 56)] 8 1533 15056 15057 15059 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 64 58 14 15052 15059 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 64 50 3364 15050 15051 2524 15052 15053 15054 15055 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(67, 157), (67, 158), (67, 159)] [(67, 162)] 8 1625 15771 15772 15774 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 67 164 14 15767 15774 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 67 156 3364 15765 15766 2524 15767 15768 15769 15770 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(71, 63), (71, 64), (71, 65)] [(71, 68)] 8 1717 16486 16487 16489 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 71 70 14 16482 16489 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 71 62 3364 16480 16481 2524 16482 16483 16484 16485 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(74, 169), (74, 170), (74, 171)] [(74, 174)] 8 1809 17201 17202 17204 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 74 176 14 17197 17204 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 74 168 3364 17195 17196 2524 17197 17198 17199 17200 1157584160 (constant_at (pp := Cert.parts) h 6 148 3364 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)

end frozen_notes_refund.properties

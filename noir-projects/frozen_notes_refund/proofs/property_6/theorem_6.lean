import frozen_notes_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundSlots

namespace frozen_notes_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundSlots AcirLib.Gadgets frozen_notes_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Original amount and two children at the last item tree compression for every slot. -/
def itemRootInputs : List (Nat × Nat × Nat) := [(61, 3221, 3222), (153, 3936, 3937), (245, 4651, 4652), (337, 5366, 5367), (429, 6081, 6082), (521, 6796, 6797), (613, 7511, 7512), (705, 8226, 8227), (797, 8941, 8942), (889, 9656, 9657), (981, 10371, 10372), (1073, 11086, 11087), (1165, 11801, 11802), (1257, 12516, 12517), (1349, 13231, 13232), (1441, 13946, 13947), (1533, 14661, 14662), (1625, 15376, 15377), (1717, 16091, 16092), (1809, 16806, 16807)]

/-- Every active slot binds its last item compression to the original frozen-header root.
This theorem assumes the field law for the activity test. The complete leaf and path have separate obligations. -/
theorem item_root_binding (field : NoZeroDivisors) (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    ∀ slot ∈ itemRootInputs, (σ slot.1).val ≠ 0 →
      (σ (ABI.frozen_tip.first + 4)).val = hashPair 2982624097 (σ slot.2.1).val (σ slot.2.2).val := by
  intro slot mem
  simp only [itemRootInputs, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(7, 157), (7, 158), (7, 159)] [(7, 162)] 8 61 3617 3618 3620 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 7 160 12 3223 3618 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 5 124 2521 3221 3222 2524 3223 3224 3225 3226 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(11, 61), (11, 62), (11, 63)] [(11, 66)] 8 153 4331 4332 4334 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 11 64 12 3938 4332 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 9 29 2521 3936 3937 2524 3938 3939 3940 3941 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(14, 167), (14, 168), (14, 169)] [(14, 172)] 8 245 5046 5047 5049 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 14 170 12 4653 5047 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 12 135 2521 4651 4652 2524 4653 4654 4655 4656 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(18, 73), (18, 74), (18, 75)] [(18, 78)] 8 337 5761 5762 5764 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 18 76 12 5368 5762 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 16 41 2521 5366 5367 2524 5368 5369 5370 5371 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(21, 179), (21, 180), (21, 181)] [(21, 184)] 8 429 6476 6477 6479 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 21 182 12 6083 6477 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 19 147 2521 6081 6082 2524 6083 6084 6085 6086 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(25, 85), (25, 86), (25, 87)] [(25, 90)] 8 521 7191 7192 7194 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 25 88 12 6798 7192 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 23 53 2521 6796 6797 2524 6798 6799 6800 6801 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(28, 191), (28, 192), (28, 193)] [(28, 196)] 8 613 7906 7907 7909 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 28 194 12 7513 7907 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 26 159 2521 7511 7512 2524 7513 7514 7515 7516 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(32, 97), (32, 98), (32, 99)] [(32, 102)] 8 705 8621 8622 8624 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 32 100 12 8228 8622 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 30 65 2521 8226 8227 2524 8228 8229 8230 8231 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(36, 3), (36, 4), (36, 5)] [(36, 8)] 8 797 9336 9337 9339 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 36 6 12 8943 9337 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 33 171 2521 8941 8942 2524 8943 8944 8945 8946 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(39, 109), (39, 110), (39, 111)] [(39, 114)] 8 889 10051 10052 10054 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 39 112 12 9658 10052 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 37 77 2521 9656 9657 2524 9658 9659 9660 9661 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(43, 15), (43, 16), (43, 17)] [(43, 20)] 8 981 10766 10767 10769 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 43 18 12 10373 10767 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 40 183 2521 10371 10372 2524 10373 10374 10375 10376 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(46, 121), (46, 122), (46, 123)] [(46, 126)] 8 1073 11481 11482 11484 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 46 124 12 11088 11482 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 44 89 2521 11086 11087 2524 11088 11089 11090 11091 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(50, 27), (50, 28), (50, 29)] [(50, 32)] 8 1165 12196 12197 12199 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 50 30 12 11803 12197 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 47 195 2521 11801 11802 2524 11803 11804 11805 11806 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(53, 133), (53, 134), (53, 135)] [(53, 138)] 8 1257 12911 12912 12914 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 53 136 12 12518 12912 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 51 101 2521 12516 12517 2524 12518 12519 12520 12521 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(57, 39), (57, 40), (57, 41)] [(57, 44)] 8 1349 13626 13627 13629 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 57 42 12 13233 13627 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 55 7 2521 13231 13232 2524 13233 13234 13235 13236 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(60, 145), (60, 146), (60, 147)] [(60, 150)] 8 1441 14341 14342 14344 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 60 148 12 13948 14342 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 58 113 2521 13946 13947 2524 13948 13949 13950 13951 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(64, 51), (64, 52), (64, 53)] [(64, 56)] 8 1533 15056 15057 15059 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 64 54 12 14663 15057 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 62 19 2521 14661 14662 2524 14663 14664 14665 14666 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(67, 157), (67, 158), (67, 159)] [(67, 162)] 8 1625 15771 15772 15774 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 67 160 12 15378 15772 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 65 125 2521 15376 15377 2524 15378 15379 15380 15381 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(71, 63), (71, 64), (71, 65)] [(71, 68)] 8 1717 16486 16487 16489 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 71 66 12 16093 16487 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 69 31 2521 16091 16092 2524 16093 16094 16095 16096 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(74, 169), (74, 170), (74, 171)] [(74, 174)] 8 1809 17201 17202 17204 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 74 172 12 16808 17202 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 72 137 2521 16806 16807 2524 16808 16809 16810 16811 2982624097 (constant_at (pp := Cert.parts) h 2 175 2521 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl)

end frozen_notes_refund.properties

import frozen_notes_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundSlots

namespace frozen_notes_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundSlots AcirLib.Gadgets frozen_notes_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- For each slot, its original amount, intermediate inner nullifier and public return. -/
def nullifierPositions : List (Nat × Nat × Nat) := [(61, 2924, 2415), (153, 3640, 2416), (245, 4355, 2417), (337, 5070, 2418), (429, 5785, 2419), (521, 6500, 2420), (613, 7215, 2421), (705, 7930, 2422), (797, 8645, 2423), (889, 9360, 2424), (981, 10075, 2425), (1073, 10790, 2426), (1165, 11505, 2427), (1257, 12220, 2428), (1349, 12935, 2429), (1441, 13650, 2430), (1533, 14365, 2431), (1625, 15080, 2432), (1717, 15795, 2433), (1809, 16510, 2434)]

/-- Under the BN254 no-zero-divisors law, each public slot selects its corresponding token-siloed
hash or zero using the original ABI amount. The inner derivation and freshness have separate obligations. -/
theorem selected_nullifiers (field : NoZeroDivisors) (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    ∀ slot ∈ nullifierPositions, (σ slot.2.2).val = if (σ slot.1).val = 0 then 0
      else hashPair 57496191 (σ ABI.l2_token.first).val (σ slot.2.1).val := by
  intro slot mem
  simp only [nullifierPositions, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · have hs := selectDigest (pp := Cert.parts) field h [(7, 157), (7, 158), (7, 159)] [(7, 162)] 8 61 3617 3618 3620 2929 2415 115 143 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 4 70 2928 3 2924 2524 2929 2930 2931 2932 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(11, 61), (11, 62), (11, 63)] [(11, 66)] 8 153 4331 4332 4334 3644 2416 115 144 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 7 175 2928 3 3640 2524 3644 3645 3646 3647 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(14, 167), (14, 168), (14, 169)] [(14, 172)] 8 245 5046 5047 5049 4359 2417 115 145 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 11 81 2928 3 4355 2524 4359 4360 4361 4362 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(18, 73), (18, 74), (18, 75)] [(18, 78)] 8 337 5761 5762 5764 5074 2418 115 146 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 14 187 2928 3 5070 2524 5074 5075 5076 5077 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(21, 179), (21, 180), (21, 181)] [(21, 184)] 8 429 6476 6477 6479 5789 2419 115 147 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 18 93 2928 3 5785 2524 5789 5790 5791 5792 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(25, 85), (25, 86), (25, 87)] [(25, 90)] 8 521 7191 7192 7194 6504 2420 115 148 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 21 199 2928 3 6500 2524 6504 6505 6506 6507 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(28, 191), (28, 192), (28, 193)] [(28, 196)] 8 613 7906 7907 7909 7219 2421 115 149 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 25 105 2928 3 7215 2524 7219 7220 7221 7222 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(32, 97), (32, 98), (32, 99)] [(32, 102)] 8 705 8621 8622 8624 7934 2422 115 150 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 29 11 2928 3 7930 2524 7934 7935 7936 7937 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(36, 3), (36, 4), (36, 5)] [(36, 8)] 8 797 9336 9337 9339 8649 2423 115 151 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 32 117 2928 3 8645 2524 8649 8650 8651 8652 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(39, 109), (39, 110), (39, 111)] [(39, 114)] 8 889 10051 10052 10054 9364 2424 115 152 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 36 23 2928 3 9360 2524 9364 9365 9366 9367 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(43, 15), (43, 16), (43, 17)] [(43, 20)] 8 981 10766 10767 10769 10079 2425 115 153 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 39 129 2928 3 10075 2524 10079 10080 10081 10082 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(46, 121), (46, 122), (46, 123)] [(46, 126)] 8 1073 11481 11482 11484 10794 2426 115 154 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 43 35 2928 3 10790 2524 10794 10795 10796 10797 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(50, 27), (50, 28), (50, 29)] [(50, 32)] 8 1165 12196 12197 12199 11509 2427 115 155 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 46 141 2928 3 11505 2524 11509 11510 11511 11512 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(53, 133), (53, 134), (53, 135)] [(53, 138)] 8 1257 12911 12912 12914 12224 2428 115 156 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 50 47 2928 3 12220 2524 12224 12225 12226 12227 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(57, 39), (57, 40), (57, 41)] [(57, 44)] 8 1349 13626 13627 13629 12939 2429 115 157 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 53 153 2928 3 12935 2524 12939 12940 12941 12942 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(60, 145), (60, 146), (60, 147)] [(60, 150)] 8 1441 14341 14342 14344 13654 2430 115 158 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 57 59 2928 3 13650 2524 13654 13655 13656 13657 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(64, 51), (64, 52), (64, 53)] [(64, 56)] 8 1533 15056 15057 15059 14369 2431 115 159 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 60 165 2928 3 14365 2524 14369 14370 14371 14372 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(67, 157), (67, 158), (67, 159)] [(67, 162)] 8 1625 15771 15772 15774 15084 2432 115 160 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 64 71 2928 3 15080 2524 15084 15085 15086 15087 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(71, 63), (71, 64), (71, 65)] [(71, 68)] 8 1717 16486 16487 16489 15799 2433 115 161 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 67 177 2928 3 15795 2524 15799 15800 15801 15802 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(74, 169), (74, 170), (74, 171)] [(74, 174)] 8 1809 17201 17202 17204 16514 2434 115 162 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 71 83 2928 3 16510 2524 16514 16515 16516 16517 57496191
      (constant_at (pp := Cert.parts) h 4 69 2928 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs

end frozen_notes_refund.properties

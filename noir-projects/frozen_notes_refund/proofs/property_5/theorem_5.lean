import frozen_notes_refund.proofs.satisfiability.Relation
import frozen_notes_refund.proofs.property_5.SparseCounterexample
import shared_proof_support.RefundSlots

namespace frozen_notes_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundSlots AcirLib.Gadgets frozen_notes_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Original ABI amount and public return witness at each slot, in order. -/
def paddingPositions : List (Nat × Nat) := [(61, 2415), (153, 2416), (245, 2417), (337, 2418), (429, 2419), (521, 2420), (613, 2421), (705, 2422), (797, 2423), (889, 2424), (981, 2425), (1073, 2426), (1165, 2427), (1257, 2428), (1349, 2429), (1441, 2430), (1533, 2431), (1625, 2432), (1717, 2433), (1809, 2434)]

/-- A necessary consequence of the specified nonempty positive-prefix layout. -/
def hasLeadingActiveSlot (σ : Assignment) : Prop := (σ 61).val > 0

/-- Any slot of zero amount returns zero, for every accepted assignment. -/
theorem zero_padding_outputs (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    ∀ slot ∈ paddingPositions, (σ slot.1).val = 0 → (σ slot.2).val = 0 := by
  intro slot mem
  simp only [paddingPositions, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact padding (pp := Cert.parts) h [(7, 157), (7, 158), (7, 159)] [(7, 162)] 8 61 3617 3618 3620 2929 2415 115 143 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(11, 61), (11, 62), (11, 63)] [(11, 66)] 8 153 4331 4332 4334 3644 2416 115 144 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(14, 167), (14, 168), (14, 169)] [(14, 172)] 8 245 5046 5047 5049 4359 2417 115 145 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(18, 73), (18, 74), (18, 75)] [(18, 78)] 8 337 5761 5762 5764 5074 2418 115 146 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(21, 179), (21, 180), (21, 181)] [(21, 184)] 8 429 6476 6477 6479 5789 2419 115 147 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(25, 85), (25, 86), (25, 87)] [(25, 90)] 8 521 7191 7192 7194 6504 2420 115 148 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(28, 191), (28, 192), (28, 193)] [(28, 196)] 8 613 7906 7907 7909 7219 2421 115 149 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(32, 97), (32, 98), (32, 99)] [(32, 102)] 8 705 8621 8622 8624 7934 2422 115 150 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(36, 3), (36, 4), (36, 5)] [(36, 8)] 8 797 9336 9337 9339 8649 2423 115 151 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(39, 109), (39, 110), (39, 111)] [(39, 114)] 8 889 10051 10052 10054 9364 2424 115 152 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(43, 15), (43, 16), (43, 17)] [(43, 20)] 8 981 10766 10767 10769 10079 2425 115 153 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(46, 121), (46, 122), (46, 123)] [(46, 126)] 8 1073 11481 11482 11484 10794 2426 115 154 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(50, 27), (50, 28), (50, 29)] [(50, 32)] 8 1165 12196 12197 12199 11509 2427 115 155 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(53, 133), (53, 134), (53, 135)] [(53, 138)] 8 1257 12911 12912 12914 12224 2428 115 156 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(57, 39), (57, 40), (57, 41)] [(57, 44)] 8 1349 13626 13627 13629 12939 2429 115 157 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(60, 145), (60, 146), (60, 147)] [(60, 150)] 8 1441 14341 14342 14344 13654 2430 115 158 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(64, 51), (64, 52), (64, 53)] [(64, 56)] 8 1533 15056 15057 15059 14369 2431 115 159 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(67, 157), (67, 158), (67, 159)] [(67, 162)] 8 1625 15771 15772 15774 15084 2432 115 160 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(71, 63), (71, 64), (71, 65)] [(71, 68)] 8 1717 16486 16487 16489 15799 2433 115 161 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(74, 169), (74, 170), (74, 171)] [(74, 174)] 8 1809 17201 17202 17204 16514 2434 115 162 rfl rfl rfl

/-- The shipped program accepts an empty first slot followed by an active second slot. -/
theorem sparse_profile :
    (frozen_notes_refund.proofs.property_5.SparseCounterexample.assignment 61).val = 0 ∧
    (frozen_notes_refund.proofs.property_5.SparseCounterexample.assignment 153).val = 10 ∧
    (frozen_notes_refund.proofs.property_5.SparseCounterexample.assignment 2415).val = 0 ∧
    (frozen_notes_refund.proofs.property_5.SparseCounterexample.assignment 2416).val ≠ 0 := by
  decide +kernel

/-- Refutation of the specified nonempty positive-prefix requirement. -/
theorem sparse_batch_accepted :
    Cert.program.accepts .lower
        frozen_notes_refund.proofs.property_5.SparseCounterexample.assignment ∧
    ¬ hasLeadingActiveSlot
        frozen_notes_refund.proofs.property_5.SparseCounterexample.assignment := by
  refine ⟨frozen_notes_refund.proofs.property_5.SparseCounterexample.accepted, ?_⟩
  rw [hasLeadingActiveSlot, sparse_profile.1]
  exact Nat.not_lt_zero 0

end frozen_notes_refund.properties

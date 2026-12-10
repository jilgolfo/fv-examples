import frozen_notes_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundPadding

namespace frozen_notes_refund.properties
open Acir AcirLib Oxide.RefundPadding Oxide.RefundSum frozen_notes_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- For each original amount and public return, identify its activity mask and the lower-side gates. -/
def slotPaddingGates : List ((Nat × Nat × Nat) × List (Nat × Nat)) := [
  ((61, 2415, 3620), [(7, 157), (7, 158), (7, 159), (7, 162), (115, 143)]),
  ((153, 2416, 4334), [(11, 61), (11, 62), (11, 63), (11, 66), (115, 144)]),
  ((245, 2417, 5049), [(14, 167), (14, 168), (14, 169), (14, 172), (115, 145)]),
  ((337, 2418, 5764), [(18, 73), (18, 74), (18, 75), (18, 78), (115, 146)]),
  ((429, 2419, 6479), [(21, 179), (21, 180), (21, 181), (21, 184), (115, 147)]),
  ((521, 2420, 7194), [(25, 85), (25, 86), (25, 87), (25, 90), (115, 148)]),
  ((613, 2421, 7909), [(28, 191), (28, 192), (28, 193), (28, 196), (115, 149)]),
  ((705, 2422, 8624), [(32, 97), (32, 98), (32, 99), (32, 102), (115, 150)]),
  ((797, 2423, 9339), [(36, 3), (36, 4), (36, 5), (36, 8), (115, 151)]),
  ((889, 2424, 10054), [(39, 109), (39, 110), (39, 111), (39, 114), (115, 152)]),
  ((981, 2425, 10769), [(43, 15), (43, 16), (43, 17), (43, 20), (115, 153)]),
  ((1073, 2426, 11484), [(46, 121), (46, 122), (46, 123), (46, 126), (115, 154)]),
  ((1165, 2427, 12199), [(50, 27), (50, 28), (50, 29), (50, 32), (115, 155)]),
  ((1257, 2428, 12914), [(53, 133), (53, 134), (53, 135), (53, 138), (115, 156)]),
  ((1349, 2429, 13629), [(57, 39), (57, 40), (57, 41), (57, 44), (115, 157)]),
  ((1441, 2430, 14344), [(60, 145), (60, 146), (60, 147), (60, 150), (115, 158)]),
  ((1533, 2431, 15059), [(64, 51), (64, 52), (64, 53), (64, 56), (115, 159)]),
  ((1625, 2432, 15774), [(67, 157), (67, 158), (67, 159), (67, 162), (115, 160)]),
  ((1717, 2433, 16489), [(71, 63), (71, 64), (71, 65), (71, 68), (115, 161)]),
  ((1809, 2434, 17204), [(74, 169), (74, 170), (74, 171), (74, 174), (115, 162)])]

/-- Any individual padding slot with its prescribed zero return can populate its guard and output
on the lower side while preserving all ABI coordinates. Other slots and their compatibility are open. -/
theorem realize_padding_slot (σ : Assignment) :
    ∀ spec ∈ slotPaddingGates, (σ spec.1.1).val = 0 → (σ spec.1.2.1).val = 0 →
      ∃ τ : Assignment, (∀ i, i < 2435 → τ i = σ i) ∧ (τ spec.1.2.2).val = 0 ∧
        ∀ jk ∈ spec.2, GateAt Cert.parts τ jk.1 jk.2 := by
  intro slot mem
  simp only [slotPaddingGates, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 61 3617 3618 3620 2929 2415 [(7, 157), (7, 158), (7, 159)] [(7, 162)] [(115, 143)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 153 4331 4332 4334 3644 2416 [(11, 61), (11, 62), (11, 63)] [(11, 66)] [(115, 144)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 245 5046 5047 5049 4359 2417 [(14, 167), (14, 168), (14, 169)] [(14, 172)] [(115, 145)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 337 5761 5762 5764 5074 2418 [(18, 73), (18, 74), (18, 75)] [(18, 78)] [(115, 146)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 429 6476 6477 6479 5789 2419 [(21, 179), (21, 180), (21, 181)] [(21, 184)] [(115, 147)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 521 7191 7192 7194 6504 2420 [(25, 85), (25, 86), (25, 87)] [(25, 90)] [(115, 148)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 613 7906 7907 7909 7219 2421 [(28, 191), (28, 192), (28, 193)] [(28, 196)] [(115, 149)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 705 8621 8622 8624 7934 2422 [(32, 97), (32, 98), (32, 99)] [(32, 102)] [(115, 150)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 797 9336 9337 9339 8649 2423 [(36, 3), (36, 4), (36, 5)] [(36, 8)] [(115, 151)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 889 10051 10052 10054 9364 2424 [(39, 109), (39, 110), (39, 111)] [(39, 114)] [(115, 152)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 981 10766 10767 10769 10079 2425 [(43, 15), (43, 16), (43, 17)] [(43, 20)] [(115, 153)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 1073 11481 11482 11484 10794 2426 [(46, 121), (46, 122), (46, 123)] [(46, 126)] [(115, 154)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 1165 12196 12197 12199 11509 2427 [(50, 27), (50, 28), (50, 29)] [(50, 32)] [(115, 155)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 1257 12911 12912 12914 12224 2428 [(53, 133), (53, 134), (53, 135)] [(53, 138)] [(115, 156)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 1349 13626 13627 13629 12939 2429 [(57, 39), (57, 40), (57, 41)] [(57, 44)] [(115, 157)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 1441 14341 14342 14344 13654 2430 [(60, 145), (60, 146), (60, 147)] [(60, 150)] [(115, 158)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 1533 15056 15057 15059 14369 2431 [(64, 51), (64, 52), (64, 53)] [(64, 56)] [(115, 159)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 1625 15771 15772 15774 15084 2432 [(67, 157), (67, 158), (67, 159)] [(67, 162)] [(115, 160)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 1717 16486 16487 16489 15799 2433 [(71, 63), (71, 64), (71, 65)] [(71, 68)] [(115, 161)]
      (by decide) (by decide) (by decide) rfl rfl rfl
  · exact fillPadding (pp := Cert.parts) σ 2435 8 1809 17201 17202 17204 16514 2434 [(74, 169), (74, 170), (74, 171)] [(74, 174)] [(115, 162)]
      (by decide) (by decide) (by decide) rfl rfl rfl

end frozen_notes_refund.properties

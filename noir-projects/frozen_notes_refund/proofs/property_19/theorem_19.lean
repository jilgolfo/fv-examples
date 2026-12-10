import frozen_notes_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundPadding

namespace frozen_notes_refund.properties
open Acir AcirLib Oxide.RefundPadding Oxide.RefundSum frozen_notes_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- ABI amounts, internal item digests and ABI return positions, in slot order. -/
def outputSlots : List (Nat × Nat × Nat) := [(61, 2929, 2415), (153, 3644, 2416), (245, 4359, 2417), (337, 5074, 2418), (429, 5789, 2419), (521, 6504, 2420), (613, 7219, 2421), (705, 7934, 2422), (797, 8649, 2423), (889, 9364, 2424), (981, 10079, 2425), (1073, 10794, 2426), (1165, 11509, 2427), (1257, 12224, 2428), (1349, 12939, 2429), (1441, 13654, 2430), (1533, 14369, 2431), (1625, 15084, 2432), (1717, 15799, 2433), (1809, 16514, 2434)]

def outputGates : List (Nat × Nat) := [(115, 143), (115, 144), (115, 145), (115, 146), (115, 147), (115, 148), (115, 149), (115, 150), (115, 151), (115, 152), (115, 153), (115, 154), (115, 155), (115, 156), (115, 157), (115, 158), (115, 159), (115, 160), (115, 161), (115, 162)]

/-- Given each computed slot digest and its prescribed public result, one assignment to all masks
satisfies every selection gate, preserving the original ABI and the input digests at those gates. -/
theorem realize_return_selections (σ : Assignment)
    (returns : ∀ s ∈ outputSlots, (σ s.2.2).val = if (σ s.1).val = 0 then 0 else (σ s.2.1).val) :
    ∃ τ : Assignment, (∀ i, i < 2435 → τ i = σ i) ∧
      (∀ s ∈ outputSlots, τ s.2.1 = σ s.2.1) ∧
      ∀ jk ∈ outputGates, GateAt Cert.parts τ jk.1 jk.2 := by
  let τ : Assignment := fun w => if w < 2435 then σ w else match w with
    | 3620 => if (σ 61).val = 0 then 0 else 1
    | 4334 => if (σ 153).val = 0 then 0 else 1
    | 5049 => if (σ 245).val = 0 then 0 else 1
    | 5764 => if (σ 337).val = 0 then 0 else 1
    | 6479 => if (σ 429).val = 0 then 0 else 1
    | 7194 => if (σ 521).val = 0 then 0 else 1
    | 7909 => if (σ 613).val = 0 then 0 else 1
    | 8624 => if (σ 705).val = 0 then 0 else 1
    | 9339 => if (σ 797).val = 0 then 0 else 1
    | 10054 => if (σ 889).val = 0 then 0 else 1
    | 10769 => if (σ 981).val = 0 then 0 else 1
    | 11484 => if (σ 1073).val = 0 then 0 else 1
    | 12199 => if (σ 1165).val = 0 then 0 else 1
    | 12914 => if (σ 1257).val = 0 then 0 else 1
    | 13629 => if (σ 1349).val = 0 then 0 else 1
    | 14344 => if (σ 1441).val = 0 then 0 else 1
    | 15059 => if (σ 1533).val = 0 then 0 else 1
    | 15774 => if (σ 1625).val = 0 then 0 else 1
    | 16489 => if (σ 1717).val = 0 then 0 else 1
    | 17204 => if (σ 1809).val = 0 then 0 else 1
    | w => σ w
  refine ⟨τ, fun _ h => ite_eq_left h, ?_, ?_⟩
  · intro s hs
    simp only [outputSlots, List.mem_cons, List.not_mem_nil, or_false] at hs
    rcases hs with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl
  intro slot mem
  simp only [outputGates, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · apply fillReturn (pp := Cert.parts) τ 115 143 61 2929 3620 2415 rfl
    · by_cases zero : (σ 61).val = 0
      · change ((if (σ 61).val = 0 then (0 : Fin p) else 1).val) = if (σ 61).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 61).val = 0 then (0 : Fin p) else 1).val) = if (σ 61).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (61,2929,2415) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 144 153 3644 4334 2416 rfl
    · by_cases zero : (σ 153).val = 0
      · change ((if (σ 153).val = 0 then (0 : Fin p) else 1).val) = if (σ 153).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 153).val = 0 then (0 : Fin p) else 1).val) = if (σ 153).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (153,3644,2416) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 145 245 4359 5049 2417 rfl
    · by_cases zero : (σ 245).val = 0
      · change ((if (σ 245).val = 0 then (0 : Fin p) else 1).val) = if (σ 245).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 245).val = 0 then (0 : Fin p) else 1).val) = if (σ 245).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (245,4359,2417) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 146 337 5074 5764 2418 rfl
    · by_cases zero : (σ 337).val = 0
      · change ((if (σ 337).val = 0 then (0 : Fin p) else 1).val) = if (σ 337).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 337).val = 0 then (0 : Fin p) else 1).val) = if (σ 337).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (337,5074,2418) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 147 429 5789 6479 2419 rfl
    · by_cases zero : (σ 429).val = 0
      · change ((if (σ 429).val = 0 then (0 : Fin p) else 1).val) = if (σ 429).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 429).val = 0 then (0 : Fin p) else 1).val) = if (σ 429).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (429,5789,2419) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 148 521 6504 7194 2420 rfl
    · by_cases zero : (σ 521).val = 0
      · change ((if (σ 521).val = 0 then (0 : Fin p) else 1).val) = if (σ 521).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 521).val = 0 then (0 : Fin p) else 1).val) = if (σ 521).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (521,6504,2420) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 149 613 7219 7909 2421 rfl
    · by_cases zero : (σ 613).val = 0
      · change ((if (σ 613).val = 0 then (0 : Fin p) else 1).val) = if (σ 613).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 613).val = 0 then (0 : Fin p) else 1).val) = if (σ 613).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (613,7219,2421) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 150 705 7934 8624 2422 rfl
    · by_cases zero : (σ 705).val = 0
      · change ((if (σ 705).val = 0 then (0 : Fin p) else 1).val) = if (σ 705).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 705).val = 0 then (0 : Fin p) else 1).val) = if (σ 705).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (705,7934,2422) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 151 797 8649 9339 2423 rfl
    · by_cases zero : (σ 797).val = 0
      · change ((if (σ 797).val = 0 then (0 : Fin p) else 1).val) = if (σ 797).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 797).val = 0 then (0 : Fin p) else 1).val) = if (σ 797).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (797,8649,2423) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 152 889 9364 10054 2424 rfl
    · by_cases zero : (σ 889).val = 0
      · change ((if (σ 889).val = 0 then (0 : Fin p) else 1).val) = if (σ 889).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 889).val = 0 then (0 : Fin p) else 1).val) = if (σ 889).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (889,9364,2424) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 153 981 10079 10769 2425 rfl
    · by_cases zero : (σ 981).val = 0
      · change ((if (σ 981).val = 0 then (0 : Fin p) else 1).val) = if (σ 981).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 981).val = 0 then (0 : Fin p) else 1).val) = if (σ 981).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (981,10079,2425) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 154 1073 10794 11484 2426 rfl
    · by_cases zero : (σ 1073).val = 0
      · change ((if (σ 1073).val = 0 then (0 : Fin p) else 1).val) = if (σ 1073).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 1073).val = 0 then (0 : Fin p) else 1).val) = if (σ 1073).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (1073,10794,2426) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 155 1165 11509 12199 2427 rfl
    · by_cases zero : (σ 1165).val = 0
      · change ((if (σ 1165).val = 0 then (0 : Fin p) else 1).val) = if (σ 1165).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 1165).val = 0 then (0 : Fin p) else 1).val) = if (σ 1165).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (1165,11509,2427) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 156 1257 12224 12914 2428 rfl
    · by_cases zero : (σ 1257).val = 0
      · change ((if (σ 1257).val = 0 then (0 : Fin p) else 1).val) = if (σ 1257).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 1257).val = 0 then (0 : Fin p) else 1).val) = if (σ 1257).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (1257,12224,2428) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 157 1349 12939 13629 2429 rfl
    · by_cases zero : (σ 1349).val = 0
      · change ((if (σ 1349).val = 0 then (0 : Fin p) else 1).val) = if (σ 1349).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 1349).val = 0 then (0 : Fin p) else 1).val) = if (σ 1349).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (1349,12939,2429) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 158 1441 13654 14344 2430 rfl
    · by_cases zero : (σ 1441).val = 0
      · change ((if (σ 1441).val = 0 then (0 : Fin p) else 1).val) = if (σ 1441).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 1441).val = 0 then (0 : Fin p) else 1).val) = if (σ 1441).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (1441,13654,2430) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 159 1533 14369 15059 2431 rfl
    · by_cases zero : (σ 1533).val = 0
      · change ((if (σ 1533).val = 0 then (0 : Fin p) else 1).val) = if (σ 1533).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 1533).val = 0 then (0 : Fin p) else 1).val) = if (σ 1533).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (1533,14369,2431) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 160 1625 15084 15774 2432 rfl
    · by_cases zero : (σ 1625).val = 0
      · change ((if (σ 1625).val = 0 then (0 : Fin p) else 1).val) = if (σ 1625).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 1625).val = 0 then (0 : Fin p) else 1).val) = if (σ 1625).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (1625,15084,2432) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 161 1717 15799 16489 2433 rfl
    · by_cases zero : (σ 1717).val = 0
      · change ((if (σ 1717).val = 0 then (0 : Fin p) else 1).val) = if (σ 1717).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 1717).val = 0 then (0 : Fin p) else 1).val) = if (σ 1717).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (1717,15799,2433) (by decide)
  · apply fillReturn (pp := Cert.parts) τ 115 162 1809 16514 17204 2434 rfl
    · by_cases zero : (σ 1809).val = 0
      · change ((if (σ 1809).val = 0 then (0 : Fin p) else 1).val) = if (σ 1809).val = 0 then 0 else 1
        simp [zero]
      · change ((if (σ 1809).val = 0 then (0 : Fin p) else 1).val) = if (σ 1809).val = 0 then 0 else 1
        simp [zero]; rfl
    · exact returns (1809,16514,2434) (by decide)

end frozen_notes_refund.properties

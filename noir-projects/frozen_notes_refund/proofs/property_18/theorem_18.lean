import frozen_notes_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundSum

namespace frozen_notes_refund.properties
open Acir AcirLib Oxide.RefundArithmetic Oxide.RefundSum frozen_notes_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Amount coordinates of the original ABI batch. -/
def slotValues (σ : Assignment) : List Nat := [61, 153, 245, 337, 429, 521, 613, 705, 797, 889, 981, 1073, 1165, 1257, 1349, 1441, 1533, 1625, 1717, 1809].map (fun i => (σ i).val)

/-- Assign each internal sum wire its exact prefix sum and preserve all other wires. -/
def withSubtotals (σ : Assignment) (w : Nat) : Fin p :=
  if w < 2435 then σ w else match w with
  | 4336 => Fin.ofNat p ((slotValues σ).take 2).sum
  | 5051 => Fin.ofNat p ((slotValues σ).take 3).sum
  | 5766 => Fin.ofNat p ((slotValues σ).take 4).sum
  | 6481 => Fin.ofNat p ((slotValues σ).take 5).sum
  | 7196 => Fin.ofNat p ((slotValues σ).take 6).sum
  | 7911 => Fin.ofNat p ((slotValues σ).take 7).sum
  | 8626 => Fin.ofNat p ((slotValues σ).take 8).sum
  | 9341 => Fin.ofNat p ((slotValues σ).take 9).sum
  | 10056 => Fin.ofNat p ((slotValues σ).take 10).sum
  | 10771 => Fin.ofNat p ((slotValues σ).take 11).sum
  | 11486 => Fin.ofNat p ((slotValues σ).take 12).sum
  | 12201 => Fin.ofNat p ((slotValues σ).take 13).sum
  | 12916 => Fin.ofNat p ((slotValues σ).take 14).sum
  | 13631 => Fin.ofNat p ((slotValues σ).take 15).sum
  | 14346 => Fin.ofNat p ((slotValues σ).take 16).sum
  | 15061 => Fin.ofNat p ((slotValues σ).take 17).sum
  | 15776 => Fin.ofNat p ((slotValues σ).take 18).sum
  | 16491 => Fin.ofNat p ((slotValues σ).take 19).sum
  | 17206 => Fin.ofNat p ((slotValues σ).take 20).sum
  | i => σ i

/-- Coordinates of each certified addition, its range gate and the public total equality. -/
def sumGates : List (Nat × Nat) := [(11, 72), (11, 73), (14, 178), (14, 179), (18, 84), (18, 85), (21, 190), (21, 191), (25, 96), (25, 97), (29, 2), (29, 3), (32, 108), (32, 109), (36, 14), (36, 15), (39, 120), (39, 121), (43, 26), (43, 27), (46, 132), (46, 133), (50, 38), (50, 39), (53, 144), (53, 145), (57, 50), (57, 51), (60, 156), (60, 157), (64, 62), (64, 63), (67, 168), (67, 169), (71, 74), (71, 75), (74, 180), (74, 181), (74, 182)]

/-- Every batch whose integer sum fits and equals the proposed public amount admits one
assignment to all its accumulation gates. This assignment preserves every ABI input and return. -/
theorem realize_subtotals (σ : Assignment) (limit : (slotValues σ).sum < 2^128)
    (total : (σ ABI.amount.first).val = (slotValues σ).sum) :
    ∃ τ : Assignment,
      (∀ i, i < 2435 → τ i = σ i) ∧
      ∀ jk ∈ sumGates, GateAt Cert.parts τ jk.1 jk.2 := by
  change (σ 5).val = (slotValues σ).sum at total
  let τ := withSubtotals σ
  refine ⟨τ, ?_, ?_⟩
  · intro i hi
    exact ite_eq_left hi
  have add2 := addition (pp := Cert.parts) τ 11 72 11 73 61 153 4336 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 2).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 2).sum = (σ 61).val + (σ 153).val
    simp [slotValues]) (by
    change (Fin.ofNat p ((slotValues σ).take 2).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add3 := addition (pp := Cert.parts) τ 14 178 14 179 4336 245 5051 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 3).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 3).sum = (Fin.ofNat p ((slotValues σ).take 2).sum).val + (σ 245).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 2 (by change 2 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 3).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add4 := addition (pp := Cert.parts) τ 18 84 18 85 5051 337 5766 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 4).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 4).sum = (Fin.ofNat p ((slotValues σ).take 3).sum).val + (σ 337).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 3 (by change 3 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 4).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add5 := addition (pp := Cert.parts) τ 21 190 21 191 5766 429 6481 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 5).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 5).sum = (Fin.ofNat p ((slotValues σ).take 4).sum).val + (σ 429).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 4 (by change 4 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 5).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add6 := addition (pp := Cert.parts) τ 25 96 25 97 6481 521 7196 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 6).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 6).sum = (Fin.ofNat p ((slotValues σ).take 5).sum).val + (σ 521).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 5 (by change 5 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 6).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add7 := addition (pp := Cert.parts) τ 29 2 29 3 7196 613 7911 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 7).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 7).sum = (Fin.ofNat p ((slotValues σ).take 6).sum).val + (σ 613).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 6 (by change 6 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 7).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add8 := addition (pp := Cert.parts) τ 32 108 32 109 7911 705 8626 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 8).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 8).sum = (Fin.ofNat p ((slotValues σ).take 7).sum).val + (σ 705).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 7 (by change 7 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 8).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add9 := addition (pp := Cert.parts) τ 36 14 36 15 8626 797 9341 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 9).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 9).sum = (Fin.ofNat p ((slotValues σ).take 8).sum).val + (σ 797).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 8 (by change 8 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 9).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add10 := addition (pp := Cert.parts) τ 39 120 39 121 9341 889 10056 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 10).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 10).sum = (Fin.ofNat p ((slotValues σ).take 9).sum).val + (σ 889).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 9 (by change 9 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 10).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add11 := addition (pp := Cert.parts) τ 43 26 43 27 10056 981 10771 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 11).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 11).sum = (Fin.ofNat p ((slotValues σ).take 10).sum).val + (σ 981).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 10 (by change 10 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 11).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add12 := addition (pp := Cert.parts) τ 46 132 46 133 10771 1073 11486 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 12).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 12).sum = (Fin.ofNat p ((slotValues σ).take 11).sum).val + (σ 1073).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 11 (by change 11 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 12).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add13 := addition (pp := Cert.parts) τ 50 38 50 39 11486 1165 12201 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 13).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 13).sum = (Fin.ofNat p ((slotValues σ).take 12).sum).val + (σ 1165).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 12 (by change 12 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 13).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add14 := addition (pp := Cert.parts) τ 53 144 53 145 12201 1257 12916 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 14).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 14).sum = (Fin.ofNat p ((slotValues σ).take 13).sum).val + (σ 1257).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 13 (by change 13 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 14).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add15 := addition (pp := Cert.parts) τ 57 50 57 51 12916 1349 13631 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 15).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 15).sum = (Fin.ofNat p ((slotValues σ).take 14).sum).val + (σ 1349).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 14 (by change 14 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 15).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add16 := addition (pp := Cert.parts) τ 60 156 60 157 13631 1441 14346 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 16).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 16).sum = (Fin.ofNat p ((slotValues σ).take 15).sum).val + (σ 1441).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 15 (by change 15 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 16).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add17 := addition (pp := Cert.parts) τ 64 62 64 63 14346 1533 15061 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 17).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 17).sum = (Fin.ofNat p ((slotValues σ).take 16).sum).val + (σ 1533).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 16 (by change 16 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 17).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add18 := addition (pp := Cert.parts) τ 67 168 67 169 15061 1625 15776 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 18).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 18).sum = (Fin.ofNat p ((slotValues σ).take 17).sum).val + (σ 1625).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 17 (by change 17 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 18).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add19 := addition (pp := Cert.parts) τ 71 74 71 75 15776 1717 16491 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 19).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 19).sum = (Fin.ofNat p ((slotValues σ).take 18).sum).val + (σ 1717).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 18 (by change 18 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 19).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have add20 := addition (pp := Cert.parts) τ 74 180 74 181 16491 1809 17206 rfl rfl (by
    change (Fin.ofNat p ((slotValues σ).take 20).sum).val = _
    rw [canonPrefix _ _ limit]
    change ((slotValues σ).take 20).sum = (Fin.ofNat p ((slotValues σ).take 19).sum).val + (σ 1809).val
    rw [canonPrefix _ _ limit]
    exact nextPrefix (slotValues σ) 19 (by change 19 < 20; decide)) (by
    change (Fin.ofNat p ((slotValues σ).take 20).sum).val < 2^128
    rw [canonPrefix _ _ limit]
    exact Nat.lt_of_le_of_lt (prefix_le_total _ _) limit)
  have output := terminal (pp := Cert.parts) τ 74 182 5 17206 rfl (by
    change (Fin.ofNat p ((slotValues σ).take 20).sum).val = (σ 5).val
    rw [canonPrefix _ _ limit, total]
    rfl)
  intro jk mem
  simp only [sumGates, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact add2.1
  · exact add2.2
  · exact add3.1
  · exact add3.2
  · exact add4.1
  · exact add4.2
  · exact add5.1
  · exact add5.2
  · exact add6.1
  · exact add6.2
  · exact add7.1
  · exact add7.2
  · exact add8.1
  · exact add8.2
  · exact add9.1
  · exact add9.2
  · exact add10.1
  · exact add10.2
  · exact add11.1
  · exact add11.2
  · exact add12.1
  · exact add12.2
  · exact add13.1
  · exact add13.2
  · exact add14.1
  · exact add14.2
  · exact add15.1
  · exact add15.2
  · exact add16.1
  · exact add16.2
  · exact add17.1
  · exact add17.2
  · exact add18.1
  · exact add18.2
  · exact add19.1
  · exact add19.2
  · exact add20.1
  · exact add20.2
  · exact output

end frozen_notes_refund.properties

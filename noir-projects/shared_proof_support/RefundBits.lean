import shared_proof_support.RefundHashes

namespace Oxide.RefundBits
open Acir AcirLib AcirLib.Gadgets AcirLib.Shape Oxide.RefundHashes Oxide.RefundArithmetic

private theorem fromBits (bits : List Bool) :
    fromLimbs 1 (bits.map Bool.toNat) = binaryValue bits := by
  induction bits with
  | nil => rfl
  | cons b bs ih =>
    change b.toNat + 2 * fromLimbs 1 (bs.map Bool.toNat) = b.toNat + 2 * binaryValue bs
    rw [ih]

/-- A fixed original block number and its 30 binary limbs satisfy the whole modeled
radix fragment, including the reconstruction equality over the ACIR field. -/
theorem fillRadix {σ : Assignment} (id x : Nat) (ws : List Nat) (bits : List Bool)
    (len : ws.length = 30) (num : binaryValue bits = (σ x).val)
    (vals : lanes σ ws = bits.map Bool.toNat) : Holds .lower (toRadix id 1 x ws) σ := by
  simp only [toRadix, holds_cons, opHolds_brillig, true_and, holds_append, holds_nil,
    and_true, opHolds_az]
  constructor
  · apply holds_iff_forall.mpr
    intro op mem
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp mem
    apply opHolds_rng.mpr
    have memLane : (σ w).val ∈ lanes σ ws := List.mem_map_of_mem hw
    rw [vals] at memLane
    obtain ⟨b, _, eq⟩ := List.mem_map.mp memLane
    rw [← eq]
    cases b <;> decide
  · have limits : ∀ j < ws.length, 2^(1*(0+j)) ≤ p := by
      intro j hj
      simp only [Nat.zero_add, Nat.one_mul]
      exact Nat.le_trans (Nat.pow_le_pow_right (by decide) (Nat.le_of_lt (len ▸ hj))) (by decide : 2^30 ≤ p)
    have hs := sum_limbTerms σ 1 0 ws limits
    change (limbTerms 1 0 ws |>.map (fun t => t.1 * (σ t.2).val)).sum +
      2^(1*0) * fromLimbs 1 (lanes σ ws) = p * (lanes σ ws).sum at hs
    rw [vals, fromBits, num] at hs
    simp only [Nat.mul_zero, Nat.pow_zero, Nat.one_mul] at hs
    simp only [List.map_nil, List.sum_nil, List.map_cons, List.sum_cons, Nat.one_mul, Nat.zero_add, Nat.add_zero]
    rw [Nat.add_comm (σ x).val, hs, Nat.mul_mod_right]

/-- Install the little-endian bits on a contiguous range of fresh internal wires. -/
def install (σ : Assignment) (first : Nat) (bs : List Bool) (w : Nat) : Fin p :=
  if first ≤ w ∧ w < first + bs.length then
    ⟨(bs.getD (w-first) false).toNat, by cases bs.getD (w-first) false <;> decide⟩
  else σ w

theorem installed_lanes (σ : Assignment) (first : Nat) (bs : List Bool) :
    lanes (install σ first bs) ((List.range bs.length).map (fun i => first+i)) = bs.map Bool.toNat := by
  apply List.ext_getElem (by simp [lanes])
  intro i hi hj
  have within : i < bs.length := by simpa using hj
  simp [lanes, install, within, List.getD_eq_getElem?_getD]

end Oxide.RefundBits

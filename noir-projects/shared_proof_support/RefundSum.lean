import shared_proof_support.RefundArithmetic

namespace Oxide.RefundSum
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets Oxide.RefundArithmetic
local instance : NeZero p := ⟨by decide⟩

def GateAt (pp : Wire.ProgramParts) (σ : Assignment) (j k : Nat) : Prop :=
  ∃ op, mainOp pp j k = some op ∧ OpHolds .lower σ op

theorem addition {pp : Wire.ProgramParts} (σ : Assignment) (j k rj rk a b c : Nat)
    (op : mainOp pp j k = some (az [] [(1,a),(1,b),(p-1,c)] 0))
    (rangeOp : mainOp pp rj rk = some (rng c 128))
    (he : (σ c).val = (σ a).val + (σ b).val) (hb : (σ c).val < 2 ^ 128) :
    GateAt pp σ j k ∧ GateAt pp σ rj rk := by
  refine ⟨⟨_, op, ?_⟩, ⟨_, rangeOp, opHolds_rng.mpr hb⟩⟩
  simp only [opHolds_az, List.map_nil, List.sum_nil, List.map_cons, List.sum_cons,
    Nat.one_mul, Nat.add_zero, Nat.zero_add]
  have hs := sub_mul_add (σ c).val (Nat.le_of_lt one_lt_p)
  simp only [Nat.one_mul] at hs
  rw [show (σ a).val + ((σ b).val + (p-1) * (σ c).val) = p * (σ c).val by omega]
  exact Nat.mul_mod_right _ _

theorem terminal {pp : Wire.ProgramParts} (σ : Assignment) (j k a c : Nat)
    (op : mainOp pp j k = some (.assertZero ⟨[],[(p-1,a),(1,c)],0⟩))
    (eq : (σ c).val = (σ a).val) : GateAt pp σ j k := by
  refine ⟨_, op, ?_⟩
  change (0 + ((p-1) * (σ a).val + (1 * (σ c).val + 0)) + 0) % p = 0
  simp only [Nat.one_mul, Nat.add_zero, Nat.zero_add, eq]
  have hs := sub_mul_add (σ a).val (Nat.le_of_lt one_lt_p)
  simp only [Nat.one_mul] at hs
  rw [hs]
  exact Nat.mul_mod_right _ _

theorem canonPrefix (as : List Nat) (n : Nat) (bound : as.sum < 2^128) :
    (Fin.ofNat p (as.take n).sum).val = (as.take n).sum := by
  have hp : 2^128 < p := by decide
  exact Nat.mod_eq_of_lt (by have := prefix_le_total as n; omega)

theorem constantGate {pp : Wire.ProgramParts} (σ : Assignment) (j k w c : Nat)
    (op : mainOp pp j k = some (.assertZero ⟨[],[(p-1,w)],c⟩)) (value : (σ w).val = c) :
    GateAt pp σ j k := by
  refine ⟨_, op, ?_⟩
  change (0 + ((p - 1) * (σ w).val + 0) + c) % p = 0
  simp only [Nat.zero_add, Nat.add_zero, value]
  have hs := sub_mul_add c (Nat.le_of_lt one_lt_p)
  simp only [Nat.one_mul] at hs
  rw [hs]
  exact Nat.mul_mod_right _ _

theorem nextPrefix (as : List Nat) (i : Nat) (h : i < as.length) :
    (as.take (i+1)).sum = (as.take i).sum + as[i] := by
  rw [List.take_succ_eq_append_getElem h, List.sum_append]
  simp

end Oxide.RefundSum

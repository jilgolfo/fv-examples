import shared_proof_support.RefundSlots
import shared_proof_support.RefundSum

namespace Oxide.RefundPadding
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets Oxide.RefundSum
local instance : NeZero p := ⟨by decide⟩

/-- Set the is-zero inverse, zero flag and active mask for a padding slot, preserving its ABI
inputs and public return. The field laws used here follow by reduction at zero and one. -/
theorem fillPadding {pp : Wire.ProgramParts} (σ : Assignment)
    (endAbi id a z y mask dg out : Nat) (zeroChecks negChecks outChecks : List (Nat × Nat))
    (fresh : endAbi ≤ z ∧ endAbi ≤ y ∧ endAbi ≤ mask)
    (inside : a < endAbi ∧ out < endAbi) (distinct : z ≠ y ∧ z ≠ mask ∧ y ≠ mask)
    (shZero : zeroChecks.map (fun q => mainOp pp q.1 q.2) = (isZero id 1 a 0 z y).map some)
    (shNeg : negChecks.map (fun q => mainOp pp q.1 q.2) = (notB y mask).map some)
    (shOut : outChecks.map (fun q => mainOp pp q.1 q.2) =
      [some (.assertZero ⟨[(p-1,dg,mask)],[(1,out)],0⟩)])
    (amount : (σ a).val = 0) (ret : (σ out).val = 0) :
    ∃ τ : Assignment, (∀ i, i < endAbi → τ i = σ i) ∧ (τ mask).val = 0 ∧
      ∀ jk ∈ zeroChecks ++ negChecks ++ outChecks, GateAt pp τ jk.1 jk.2 := by
  let τ : Assignment := fun i => if i < endAbi then σ i else if i = y then 1 else 0
  have preserve : ∀ i, i < endAbi → τ i = σ i := fun _ h => ite_eq_left h
  have hz : (τ z).val = 0 := by simp [τ, Nat.not_lt.mpr fresh.1, distinct.1]
  have hy : (τ y).val = 1 := by simp [τ, Nat.not_lt.mpr fresh.2.1]; rfl
  have hm : (τ mask).val = 0 := by simp [τ, Nat.not_lt.mpr fresh.2.2, Ne.symm distinct.2.2]
  have ha := (congrArg Fin.val (preserve a inside.1)).trans amount
  have hr := (congrArg Fin.val (preserve out inside.2)).trans ret
  have hzero : Holds .lower (isZero id 1 a 0 z y) τ := by
    simp [AcirLib.Gadgets.isZero, holds_cons, opHolds_brillig, holds_nil, opHolds_az, nz, ha, hy, hz, p]
  have hneg : Holds .lower (notB y mask) τ := by
    simp [notB, holds_cons, holds_nil, opHolds_az, hy, hm, p]
  have hout : OpHolds .lower τ (.assertZero ⟨[(p-1,dg,mask)],[(1,out)],0⟩) := by
    simp [OpHolds, Expr.eval, hm, hr]
  have use {coords : List (Nat × Nat)} {ops : List Opcode}
      (sh : coords.map (fun q => mainOp pp q.1 q.2) = ops.map some)
      (hs : Holds .lower ops τ) {jk} (hj : jk ∈ coords) : GateAt pp τ jk.1 jk.2 := by
    have mem := List.mem_map_of_mem (f := fun q : Nat × Nat => mainOp pp q.1 q.2) hj
    rw [sh] at mem
    obtain ⟨op, ho, eq⟩ := List.mem_map.mp mem
    exact ⟨op, eq.symm, holds_iff_forall.mp hs _ ho⟩
  refine ⟨τ, preserve, hm, ?_⟩
  intro jk mem
  simp only [List.mem_append] at mem
  rcases mem with (hj | hj) | hj
  · exact use shZero hzero hj
  · exact use shNeg hneg hj
  · exact use (ops := [.assertZero ⟨[(p-1,dg,mask)],[(1,out)],0⟩]) shOut ⟨hout,trivial⟩ hj

/-- A fixed return can be connected to the specified slot value by its actual selection gate. -/
theorem fillReturn {pp : Wire.ProgramParts} (σ : Assignment) (j k a dg mask out : Nat)
    (op : mainOp pp j k = some (.assertZero ⟨[(p-1,dg,mask)],[(1,out)],0⟩))
    (active : (σ mask).val = if (σ a).val = 0 then 0 else 1)
    (value : (σ out).val = if (σ a).val = 0 then 0 else (σ dg).val) : GateAt pp σ j k := by
  refine ⟨_, op, ?_⟩
  change (((p-1) * (σ dg).val * (σ mask).val + 0) + (1 * (σ out).val + 0) + 0) % p = 0
  by_cases h : (σ a).val = 0
  · simp [value,active,h]
  · have eq := sub_mul_add (σ dg).val (Nat.le_of_lt one_lt_p)
    simp only [Nat.one_mul] at eq
    simp [value,active,h,eq]

end Oxide.RefundPadding

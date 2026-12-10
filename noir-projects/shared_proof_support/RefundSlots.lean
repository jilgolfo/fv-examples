import shared_proof_support.RefundHashes
import AcirLib.Gadgets.Bool
import AcirLib.Gadgets.IsZero

namespace Oxide.RefundSlots
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets Oxide.RefundHashes

/-- A zero amount selects zero for the public return of that slot. -/
theorem padding {σ : Assignment} {pp : Wire.ProgramParts} (h : pp.program.accepts .upper σ)
    (checks negate : List (Nat × Nat)) (id amount inv flag mask digest out j k : Nat)
    (zeroOps : checks.map (fun q => mainOp pp q.1 q.2) = (isZero id 1 amount 0 inv flag).map some)
    (negOp : negate.map (fun q => mainOp pp q.1 q.2) = (notB flag mask).map some)
    (output : mainOp pp j k = some (.assertZero ⟨[(p-1,digest,mask)],[(1,out)],0⟩))
    (ha : (σ amount).val = 0) : (σ out).val = 0 := by
  have hf := isZero_one (selected h checks _ zeroOps) (by simp [ha])
  have hm := notB_spec (by omega) (selected h negate _ negOp)
  have ho := val_eq_of_sub_mul (assertZero_at h j k output)
  simp [hf] at hm
  simp [ho,hm]

/-- At every amount the selector returns the proposed digest for active slots under the
BN254 no-zero-divisors law. The zero-amount direction above is unconditional. -/
theorem selectDigest (field : NoZeroDivisors) {σ : Assignment} {pp : Wire.ProgramParts}
    (h : pp.program.accepts .upper σ) (checks negate : List (Nat × Nat))
    (id amount inv flag mask digest out j k : Nat)
    (zeroOps : checks.map (fun q => mainOp pp q.1 q.2) = (isZero id 1 amount 0 inv flag).map some)
    (negOp : negate.map (fun q => mainOp pp q.1 q.2) = (notB flag mask).map some)
    (output : mainOp pp j k = some (.assertZero ⟨[(p-1,digest,mask)],[(1,out)],0⟩)) :
    (σ out).val = if (σ amount).val = 0 then 0 else (σ digest).val := by
  have hf := isZero_spec field (selected h checks _ zeroOps)
  simp only [Nat.one_mul, Nat.add_zero, Nat.mod_eq_of_lt (σ amount).isLt] at hf
  have ho := val_eq_of_sub_mul (assertZero_at h j k output)
  by_cases zero : (σ amount).val = 0
  · simpa [zero] using padding h checks negate id amount inv flag mask digest out j k zeroOps negOp output zero
  · simp [zero] at hf
    have hm := notB_spec (by omega) (selected h negate _ negOp)
    simp [hf] at hm
    simpa [zero,hm,Nat.mod_eq_of_lt (σ digest).isLt] using ho

theorem activeFlags (field : NoZeroDivisors) {σ : Assignment} {pp : Wire.ProgramParts}
    (h : pp.program.accepts .upper σ) (checks negate : List (Nat × Nat))
    (id amount inv flag mask : Nat)
    (zeroOps : checks.map (fun q => mainOp pp q.1 q.2) = (isZero id 1 amount 0 inv flag).map some)
    (negOp : negate.map (fun q => mainOp pp q.1 q.2) = (notB flag mask).map some)
    (active : (σ amount).val ≠ 0) : (σ flag).val = 0 ∧ (σ mask).val = 1 := by
  have hf := isZero_spec field (selected h checks _ zeroOps)
  simp [Nat.mod_eq_of_lt (σ amount).isLt,active] at hf
  have hm := notB_spec (by omega) (selected h negate _ negOp)
  exact ⟨hf, by simpa [hf] using hm⟩

theorem membershipRoot {σ : Assignment} {pp : Wire.ProgramParts} (h : pp.program.accepts .upper σ)
    (j k root last flag : Nat) (zero : (σ flag).val = 0)
    (op : mainOp pp j k = some (.assertZero
      ⟨[(1,root,flag),(p-1,last,flag)],[(p-1,root),(1,last)],0⟩)) : σ root = σ last := by
  have he := assertZero_at h j k op
  apply eq_of_neg_add
  simpa only [Expr.eval, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    zero, Nat.mul_zero, Nat.zero_add] using he

theorem predecessorRoot {σ : Assignment} {pp : Wire.ProgramParts} (h : pp.program.accepts .upper σ)
    (j k root last mask : Nat) (one : (σ mask).val = 1)
    (op : mainOp pp j k = some (.assertZero
      ⟨[(p-1,root,mask),(1,last,mask)],[],0⟩)) : σ root = σ last := by
  have he := assertZero_at h j k op
  apply eq_of_neg_add
  simpa only [Expr.eval, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    one, Nat.mul_one, Nat.add_zero, Nat.zero_add] using he

end Oxide.RefundSlots

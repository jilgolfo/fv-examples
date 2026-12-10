import shared_proof_support.RefundPermutation
import shared_proof_support.RefundSum

namespace Oxide.RefundRootConstruction
open Acir AcirLib Oxide.RefundHashes Oxide.RefundPermutation Oxide.RefundSum
local instance : NeZero p := ⟨by decide⟩

/-- Fill the last Poseidon2 compression in an opening with the originally prescribed root.
Both children and every ABI field survive; the other path levels have their own construction. -/
theorem fillRoot {pp : Wire.ProgramParts} (σ : Assignment)
    (endAbi domain root l r tag iv o₀ o₁ o₂ o₃ tj tk ij ik j k : Nat)
    (separate : [tag,iv,o₀,o₁,o₂,o₃,l,r].Nodup)
    (fresh : ∀ w ∈ [tag,iv,o₀,o₁,o₂,o₃], endAbi ≤ w)
    (bounded : domain < p)
    (tagOp : mainOp pp tj tk = some (.assertZero ⟨[],[(p-1,tag)],domain⟩))
    (ivOp : mainOp pp ij ik = some (.assertZero ⟨[],[(p-1,iv)],3*2^64⟩))
    (perm : mainOp pp j k = some (.blackBox (.poseidon2Permutation
      [.wit tag,.wit l,.wit r,.wit iv] [o₀,o₁,o₂,o₃])))
    (matchRoot : (σ root).val = hashPair domain (σ l).val (σ r).val) :
    ∃ τ : Assignment, (∀ w, w < endAbi → τ w = σ w) ∧ τ l = σ l ∧ τ r = σ r ∧
      τ o₀ = σ root ∧ GateAt pp τ tj tk ∧ GateAt pp τ ij ik ∧ GateAt pp τ j k := by
  obtain ⟨a,b,c,d,eq⟩ := permutation_available domain (σ l).val (σ r).val (3*2^64)
  let τ : Assignment := fun w =>
    if w = tag then ⟨domain,bounded⟩ else if w = iv then ⟨3*2^64,by decide⟩ else
    if w = o₀ then a else if w = o₁ then b else if w = o₂ then c else if w = o₃ then d else σ w
  have preserve : ∀ w, w < endAbi → τ w = σ w := by
    intro w hw
    have outside : w ∉ [tag,iv,o₀,o₁,o₂,o₃] := fun hm => (Nat.not_le.mpr hw) (fresh w hm)
    simp at outside
    simp [τ,outside]
  simp [List.nodup_cons] at separate
  have left : τ l = σ l := by simp only [τ]; grind
  have right : τ r = σ r := by simp only [τ]; grind
  have vtag : (τ tag).val = domain := by simp [τ]
  have viv : (τ iv).val = 3*2^64 := by simp only [τ]; grind
  have va : τ o₀ = a := by simp only [τ]; grind
  have vb : τ o₁ = b := by simp only [τ]; grind
  have vc : τ o₂ = c := by simp only [τ]; grind
  have vd : τ o₃ = d := by simp only [τ]; grind
  have head : a.val = hashPair domain (σ l).val (σ r).val :=
    congrArg (fun st : List Nat => st.headD 0) eq
  refine ⟨τ,preserve,left,right,va.trans (Fin.ext (head.trans matchRoot.symm)),
    constantGate τ _ _ _ _ tagOp vtag, constantGate τ _ _ _ _ ivOp viv, _,perm,rfl,?_⟩
  change [(τ o₀).val,(τ o₁).val,(τ o₂).val,(τ o₃).val] = BlackBox.Poseidon2.permute
    [(τ tag).val,(τ l).val,(τ r).val,(τ iv).val]
  rw [va,vb,vc,vd,vtag,left,right,viv]
  exact eq

end Oxide.RefundRootConstruction

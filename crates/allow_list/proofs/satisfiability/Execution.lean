import crates.shared_proof_support.satisfiability.Core
import «allow_list-0.0.0».Extracted

open Lampe
namespace Ledger.allow_list
set_option maxRecDepth 30000
set_option maxHeartbeats 6000000

def R (a : Words) (b : F) : Prop :=
  Accept «allow_list-0.0.0».env («allow_list-0.0.0::main».call h![] h![a,b]) ()

theorem run (a : Words) (b : F) : R a b ↔ ∃ i : Fin 4, a.get i = b := by
  unfold R
  have wp (Q : Post .unit) :
      Omni p «allow_list-0.0.0».env ∅ («allow_list-0.0.0::main».call h![] h![a,b]) Q ↔
      ∀ i : U 32, if h : i.toNat < 4 then
        (if a.get ⟨i.toNat,h⟩ = b then Q (some (∅,())) else Q none) else Q none := by
    apply Iff.trans (declStep «allow_list-0.0.0::main» h![] (by rfl))
    repeat' executeStep
    apply Iff.trans (declStep «allow_list-0.0.0::position» h![] (by rfl))
    repeat' executeStep
    apply Iff.trans freshStep
    apply forall_congr'
    intro i
    repeat' executeStep
    apply Iff.trans indexStep
    simp only [Builtin.CastTp.cast_self]
    split
    · repeat' executeStep
      all_goals simp_all <;> rfl
    · rfl
  constructor
  · rintro ⟨s,_,h⟩
    apply h (fun r => match r with
      | none => True
      | some _ => ∃ j : Fin 4, a.get j = b)
    apply (wp _).mpr
    intro i
    split
    · split
      · exact ⟨_,by assumption⟩
      · trivial
    · trivial
  · rintro ⟨i,hi⟩
    refine ⟨∅, (wp _).mpr ?_, ?_⟩
    · intro j; split <;> simp
    · intro Q h
      have hh := (wp Q).mp h (BitVec.ofNat 32 i.val)
      have ht : (BitVec.ofNat 32 i.val).toNat = i.val := by
        rw [BitVec.toNat_ofNat, Nat.mod_eq_of_lt (by omega)]
      simp [ht,i.isLt,hi] at hh
      exact hh
end Ledger.allow_list
